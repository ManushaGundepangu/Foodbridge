import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';

import '../generated/protocol.dart';
import 'foodbridge_location_geocoder.dart';
import 'foodbridge_organization_verification.dart';

class FoodBridgeProfileEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  Future<FoodBridgeUserRole?> getCurrentRole(Session session) async {
    final authentication = session.authenticated!;
    if (authentication.scopes.contains(Scope.admin)) {
      return FoodBridgeUserRole.admin;
    }

    final profile = await FoodBridgeProfile.db.findFirstRow(
      session,
      where: (profile) => profile.authUserId.equals(authentication.authUserId),
    );
    if (profile?.id case final profileId?) {
      final partner = await FoodRecoveryPartner.db.findFirstRow(
        session,
        where: (partner) =>
            partner.profileId.equals(profileId) &
            partner.isVerified.equals(true) &
            partner.isActive.equals(true),
      );
      if (partner != null) return FoodBridgeUserRole.partner;
    }

    return switch (profile?.accountRole) {
      FoodBridgeAccountRole.donor => FoodBridgeUserRole.donor,
      FoodBridgeAccountRole.recipient => FoodBridgeUserRole.recipient,
      FoodBridgeAccountRole.volunteer => FoodBridgeUserRole.volunteer,
      null => null,
    };
  }

  Future<FoodBridgeProfile?> getMine(Session session) async {
    final authUserId = session.authenticated!.authUserId;

    return FoodBridgeProfile.db.findFirstRow(
      session,
      where: (profile) => profile.authUserId.equals(authUserId),
    );
  }

  Future<FoodBridgeProfile> saveMine(
    Session session, {
    required String fullName,
    required String phoneNumber,
    required FoodBridgeAccountRole accountRole,
    required String organizationName,
    required FoodBridgeOrganizationType organizationType,
    required String address,
    required String city,
    required String state,
    required String postalCode,
    bool? shareLocationForMatching,
    double? manualLatitude,
    double? manualLongitude,
  }) async {
    final authUserId = session.authenticated!.authUserId;
    final normalizedFullName = _requiredText(fullName, 'Full name', 120);
    final normalizedPhoneNumber = _requiredText(
      phoneNumber,
      'Phone number',
      32,
    );
    final normalizedOrganizationName = _requiredText(
      organizationName,
      'Organization name',
      160,
    );
    final normalizedAddress = _requiredText(address, 'Address', 240);
    final normalizedCity = _requiredText(city, 'City', 100);
    final normalizedState = _requiredText(state, 'State', 100);
    final normalizedPostalCode = _requiredText(postalCode, 'Postal code', 24);

    if (!_organizationTypeMatchesRole(accountRole, organizationType)) {
      throw FoodBridgeProfileValidationException(
        message: 'Choose an organization type that matches your account type.',
      );
    }

    if (RegExp(r'\d').allMatches(normalizedPhoneNumber).length < 7) {
      throw FoodBridgeProfileValidationException(
        message: 'Enter a valid phone number.',
      );
    }

    final existingLocation = await FoodBridgeProfile.db.findFirstRow(
      session,
      where: (profile) => profile.authUserId.equals(authUserId),
    );
    final shareLocation = shareLocationForMatching ?? false;
    final location = await _resolveLocation(
      session,
      existing: existingLocation,
      shareLocationForMatching: shareLocation,
      manualLatitude: manualLatitude,
      manualLongitude: manualLongitude,
      address: normalizedAddress,
      city: normalizedCity,
      state: normalizedState,
      postalCode: normalizedPostalCode,
    );

    return session.db.transaction((transaction) async {
      final authProfile = await AuthServices.instance.userProfiles
          .maybeFindUserProfileByUserId(
            session,
            authUserId,
            transaction: transaction,
          );
      if (authProfile == null) {
        throw FoodBridgeProfileValidationException(
          message: 'Your authentication profile is not available yet.',
        );
      }

      final existing = await FoodBridgeProfile.db.findFirstRow(
        session,
        where: (profile) => profile.authUserId.equals(authUserId),
        transaction: transaction,
      );
      final requiresVerification = requiresOrganizationVerification(
        accountRole,
        organizationType,
      );
      final organizationChanged =
          existing == null ||
          existing.accountRole != accountRole ||
          existing.organizationType != organizationType ||
          existing.organizationName != normalizedOrganizationName;
      final verificationStatus = !requiresVerification
          ? NgoVerificationStatus.notApplicable
          : existing == null || organizationChanged
          ? NgoVerificationStatus.pending
          : existing.ngoVerificationStatus;

      await AuthServices.instance.userProfiles.changeFullName(
        session,
        authUserId,
        normalizedFullName,
        transaction: transaction,
      );

      final profile = existing == null
          ? FoodBridgeProfile(
              authUserId: authUserId,
              fullName: normalizedFullName,
              email: authProfile.email,
              phoneNumber: normalizedPhoneNumber,
              accountRole: accountRole,
              organizationName: normalizedOrganizationName,
              organizationType: organizationType,
              address: normalizedAddress,
              city: normalizedCity,
              state: normalizedState,
              postalCode: normalizedPostalCode,
              shareLocationForMatching: location.shareConsent,
              locationLatitude: location.point?.latitude,
              locationLongitude: location.point?.longitude,
              locationSource: location.source,
              locationPrecision: location.precision,
              locationUpdatedAt: location.updatedAt,
              ngoVerificationStatus: verificationStatus,
            )
          : existing.copyWith(
              fullName: normalizedFullName,
              email: authProfile.email,
              phoneNumber: normalizedPhoneNumber,
              accountRole: accountRole,
              organizationName: normalizedOrganizationName,
              organizationType: organizationType,
              address: normalizedAddress,
              city: normalizedCity,
              state: normalizedState,
              postalCode: normalizedPostalCode,
              shareLocationForMatching: location.shareConsent,
              locationLatitude: location.point?.latitude,
              locationLongitude: location.point?.longitude,
              locationSource: location.source,
              locationPrecision: location.precision,
              locationUpdatedAt: location.updatedAt,
              ngoVerificationStatus: verificationStatus,
            );

      return existing == null
          ? FoodBridgeProfile.db.insertRow(
              session,
              profile,
              transaction: transaction,
            )
          : FoodBridgeProfile.db.updateRow(
              session,
              profile,
              transaction: transaction,
            );
    });
  }

  Future<_ResolvedProfileLocation> _resolveLocation(
    Session session, {
    required FoodBridgeProfile? existing,
    required bool shareLocationForMatching,
    required double? manualLatitude,
    required double? manualLongitude,
    required String address,
    required String city,
    required String state,
    required String postalCode,
  }) async {
    if ((manualLatitude == null) != (manualLongitude == null)) {
      throw FoodBridgeProfileValidationException(
        message:
            'Enter both manual latitude and longitude, or leave both blank.',
      );
    }

    if (!shareLocationForMatching) {
      if (manualLatitude != null || manualLongitude != null) {
        throw FoodBridgeProfileValidationException(
          message:
              'Enable approximate location sharing before saving coordinates.',
        );
      }
      return const _ResolvedProfileLocation(shareConsent: false);
    }

    if (manualLatitude != null && manualLongitude != null) {
      FoodBridgeLocationGeocoder.validateCoordinates(
        manualLatitude,
        manualLongitude,
      );
      final now = DateTime.now().toUtc();
      return _ResolvedProfileLocation(
        shareConsent: true,
        point: FoodBridgeGeoPoint(
          latitude: manualLatitude,
          longitude: manualLongitude,
        ),
        source: FoodBridgeLocationSource.manual,
        precision: FoodBridgeLocationPrecision.userProvided,
        updatedAt: now,
      );
    }

    final sameArea =
        existing != null &&
        existing.shareLocationForMatching &&
        existing.locationLatitude != null &&
        existing.locationLongitude != null &&
        _normalizedLocationPart(existing.city) ==
            _normalizedLocationPart(city) &&
        _normalizedLocationPart(existing.state) ==
            _normalizedLocationPart(state) &&
        _normalizedLocationPart(existing.postalCode) ==
            _normalizedLocationPart(postalCode);
    if (sameArea &&
        existing.locationSource == FoodBridgeLocationSource.openCage) {
      return _ResolvedProfileLocation(
        shareConsent: true,
        point: FoodBridgeGeoPoint(
          latitude: existing.locationLatitude!,
          longitude: existing.locationLongitude!,
        ),
        source: existing.locationSource,
        precision: existing.locationPrecision,
        updatedAt: existing.locationUpdatedAt,
      );
    }

    if (sameArea &&
        existing.locationSource == FoodBridgeLocationSource.manual &&
        existing.address == address) {
      return _ResolvedProfileLocation(
        shareConsent: true,
        point: FoodBridgeGeoPoint(
          latitude: existing.locationLatitude!,
          longitude: existing.locationLongitude!,
        ),
        source: existing.locationSource,
        precision: existing.locationPrecision,
        updatedAt: existing.locationUpdatedAt,
      );
    }

    final point = await FoodBridgeLocationGeocoder.geocodeArea(
      session,
      postalCode: postalCode,
      city: city,
      state: state,
    );
    return _ResolvedProfileLocation(
      shareConsent: true,
      point: point,
      source: FoodBridgeLocationSource.openCage,
      precision: FoodBridgeLocationPrecision.area,
      updatedAt: DateTime.now().toUtc(),
    );
  }

  String _normalizedLocationPart(String value) =>
      value.trim().toLowerCase().replaceAll(RegExp(r'\s+'), ' ');

  String _requiredText(String value, String label, int maxLength) {
    final normalized = value.trim();
    if (normalized.isEmpty || normalized.length > maxLength) {
      throw FoodBridgeProfileValidationException(
        message:
            '$label is required and must be at most $maxLength characters.',
      );
    }
    return normalized;
  }

  bool _organizationTypeMatchesRole(
    FoodBridgeAccountRole role,
    FoodBridgeOrganizationType type,
  ) {
    return switch (role) {
      FoodBridgeAccountRole.donor =>
        type == FoodBridgeOrganizationType.restaurant ||
            type == FoodBridgeOrganizationType.hostel ||
            type == FoodBridgeOrganizationType.household ||
            type == FoodBridgeOrganizationType.weddingFunctionHall ||
            type == FoodBridgeOrganizationType.other,
      FoodBridgeAccountRole.recipient =>
        type == FoodBridgeOrganizationType.ngo ||
            type == FoodBridgeOrganizationType.orphanage ||
            type == FoodBridgeOrganizationType.oldAgeHome ||
            type == FoodBridgeOrganizationType.charityOrganization ||
            type == FoodBridgeOrganizationType.other,
      FoodBridgeAccountRole.volunteer =>
        type == FoodBridgeOrganizationType.other,
    };
  }
}

class _ResolvedProfileLocation {
  const _ResolvedProfileLocation({
    required this.shareConsent,
    this.point,
    this.source,
    this.precision,
    this.updatedAt,
  });

  final bool shareConsent;
  final FoodBridgeGeoPoint? point;
  final FoodBridgeLocationSource? source;
  final FoodBridgeLocationPrecision? precision;
  final DateTime? updatedAt;
}
