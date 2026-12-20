import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import 'foodbridge_organization_verification.dart';

class NgoVerificationEndpoint extends Endpoint {
  @override
  Set<Scope> get requiredScopes => {Scope.admin};

  Future<List<FoodBridgeNgoReviewItem>> pendingReviews(
    Session session,
  ) async {
    final pendingNgos = await FoodBridgeProfile.db.find(
      session,
      where: (profile) =>
          profile.accountRole.equals(FoodBridgeAccountRole.recipient) &
          profile.organizationType.equals(FoodBridgeOrganizationType.ngo) &
          profile.ngoVerificationStatus.equals(NgoVerificationStatus.pending),
    );
    final pendingWeddingDonors = await FoodBridgeProfile.db.find(
      session,
      where: (profile) =>
          profile.accountRole.equals(FoodBridgeAccountRole.donor) &
          profile.organizationType.equals(
            FoodBridgeOrganizationType.weddingFunctionHall,
          ) &
          profile.ngoVerificationStatus.equals(NgoVerificationStatus.pending),
    );
    final profiles = [...pendingNgos, ...pendingWeddingDonors]
      ..sort((first, second) => first.createdAt.compareTo(second.createdAt));

    return profiles
        .where((profile) => profile.id != null)
        .map(
          (profile) => FoodBridgeNgoReviewItem(
            profileId: profile.id!,
            applicantName: profile.fullName,
            email: profile.email,
            accountRole: profile.accountRole,
            organizationType: profile.organizationType,
            organizationName: profile.organizationName,
            city: profile.city,
            state: profile.state,
            createdAt: profile.createdAt,
          ),
        )
        .toList();
  }

  Future<FoodBridgeProfile> setStatus(
    Session session, {
    required UuidValue authUserId,
    required NgoVerificationStatus status,
  }) async {
    final profile = await FoodBridgeProfile.db.findFirstRow(
      session,
      where: (profile) => profile.authUserId.equals(authUserId),
    );
    return _setProfileStatus(session, profile, status);
  }

  Future<FoodBridgeProfile> setProfileStatus(
    Session session, {
    required int profileId,
    required NgoVerificationStatus status,
  }) async {
    final profile = await FoodBridgeProfile.db.findById(
      session,
      profileId,
    );
    return _setProfileStatus(session, profile, status);
  }

  Future<FoodBridgeProfile> _setProfileStatus(
    Session session,
    FoodBridgeProfile? profile,
    NgoVerificationStatus status,
  ) async {
    if (status != NgoVerificationStatus.approved &&
        status != NgoVerificationStatus.rejected) {
      throw FoodBridgeProfileValidationException(
        message: 'An administrator can only approve or reject an NGO.',
      );
    }

    if (profile == null ||
        !requiresOrganizationVerification(
          profile.accountRole,
          profile.organizationType,
        )) {
      throw FoodBridgeProfileValidationException(
        message: 'No organization verification request was found.',
      );
    }

    return FoodBridgeProfile.db.updateRow(
      session,
      profile.copyWith(ngoVerificationStatus: status),
    );
  }
}
