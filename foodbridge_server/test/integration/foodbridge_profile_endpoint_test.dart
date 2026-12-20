import 'package:foodbridge_server/src/generated/protocol.dart';
import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given FoodBridge profile endpoints', (
    sessionBuilder,
    endpoints,
  ) {
    setUpAll(() {
      AuthServices.set(
        tokenManagerBuilders: [JwtConfigFromPasswords()],
      );
    });

    test(
      'when an NGO profile is saved then it is owner-bound and pending',
      () async {
        final session = sessionBuilder.build();
        final ownerId = await _createAuthUser(session, 'owner@example.test');
        final owner = sessionBuilder.copyWith(
          authentication: AuthenticationOverride.authenticationInfo(
            ownerId.toString(),
            {Scope('user')},
          ),
        );

        final profile = await endpoints.foodBridgeProfile.saveMine(
          owner,
          fullName: 'Food Donor',
          phoneNumber: '+1 555 123 4567',
          accountRole: FoodBridgeAccountRole.recipient,
          organizationName: 'Neighbourhood NGO',
          organizationType: FoodBridgeOrganizationType.ngo,
          address: '12 Market Street',
          city: 'Springfield',
          state: 'CA',
          postalCode: '90210',
        );

        expect(profile.authUserId, ownerId);
        expect(profile.email, 'owner@example.test');
        expect(profile.ngoVerificationStatus, NgoVerificationStatus.pending);
        expect(profile.createdAt, isNotNull);

        final otherId = await _createAuthUser(session, 'other@example.test');
        final other = sessionBuilder.copyWith(
          authentication: AuthenticationOverride.authenticationInfo(
            otherId.toString(),
            {Scope('user')},
          ),
        );
        expect(await endpoints.foodBridgeProfile.getMine(other), isNull);

        await expectLater(
          endpoints.ngoVerification.setStatus(
            owner,
            authUserId: ownerId,
            status: NgoVerificationStatus.approved,
          ),
          throwsA(isA<ServerpodInsufficientAccessException>()),
        );

        final administrator = sessionBuilder.copyWith(
          authentication: AuthenticationOverride.authenticationInfo(
            otherId.toString(),
            {Scope.admin},
          ),
        );
        final pendingReviews = await endpoints.ngoVerification.pendingReviews(
          administrator,
        );
        expect(pendingReviews, hasLength(1));
        expect(pendingReviews.single.profileId, profile.id);
        final approved = await endpoints.ngoVerification.setStatus(
          administrator,
          authUserId: ownerId,
          status: NgoVerificationStatus.approved,
        );
        expect(approved.ngoVerificationStatus, NgoVerificationStatus.approved);

        final renamed = await endpoints.foodBridgeProfile.saveMine(
          owner,
          fullName: 'Food Donor',
          phoneNumber: '+1 555 123 4567',
          accountRole: FoodBridgeAccountRole.recipient,
          organizationName: 'Neighbourhood NGO 2',
          organizationType: FoodBridgeOrganizationType.ngo,
          address: '12 Market Street',
          city: 'Springfield',
          state: 'CA',
          postalCode: '90210',
        );
        expect(renamed.id, profile.id);
        expect(renamed.createdAt, profile.createdAt);
        expect(renamed.ngoVerificationStatus, NgoVerificationStatus.pending);
        final rejected = await endpoints.ngoVerification.setProfileStatus(
          administrator,
          profileId: profile.id!,
          status: NgoVerificationStatus.rejected,
        );
        expect(rejected.ngoVerificationStatus, NgoVerificationStatus.rejected);
      },
    );

    test(
      'when an account is unauthenticated then its profile is inaccessible',
      () async {
        final unauthenticated = sessionBuilder.copyWith(
          authentication: AuthenticationOverride.unauthenticated(),
        );

        await expectLater(
          endpoints.foodBridgeProfile.getMine(unauthenticated),
          throwsA(isA<ServerpodUnauthenticatedException>()),
        );
        await expectLater(
          endpoints.foodBridgeProfile.getCurrentRole(unauthenticated),
          throwsA(isA<ServerpodUnauthenticatedException>()),
        );
      },
    );

    test(
      'when a volunteer saves a profile then delivery access is selected',
      () async {
        final session = sessionBuilder.build();
        final volunteerId = await _createAuthUser(
          session,
          'volunteer-profile@example.test',
        );
        final volunteer = sessionBuilder.copyWith(
          authentication: AuthenticationOverride.authenticationInfo(
            volunteerId.toString(),
            {Scope('user')},
          ),
        );

        final profile = await endpoints.foodBridgeProfile.saveMine(
          volunteer,
          fullName: 'Delivery Volunteer',
          phoneNumber: '+1 555 123 4567',
          accountRole: FoodBridgeAccountRole.volunteer,
          organizationName: 'Independent volunteer',
          organizationType: FoodBridgeOrganizationType.other,
          address: '12 Market Street',
          city: 'Springfield',
          state: 'CA',
          postalCode: '90210',
        );

        expect(profile.accountRole, FoodBridgeAccountRole.volunteer);
        expect(
          await endpoints.foodBridgeProfile.getCurrentRole(volunteer),
          FoodBridgeUserRole.volunteer,
        );
      },
    );

    test(
      'when a user opts into location matching then private manual coordinates are stored and removable',
      () async {
        final session = sessionBuilder.build();
        final userId = await _createAuthUser(session, 'location@example.test');
        final authenticated = sessionBuilder.copyWith(
          authentication: AuthenticationOverride.authenticationInfo(
            userId.toString(),
            {Scope('user')},
          ),
        );

        final profile = await endpoints.foodBridgeProfile.saveMine(
          authenticated,
          fullName: 'Community Member',
          phoneNumber: '+1 555 123 4567',
          accountRole: FoodBridgeAccountRole.donor,
          organizationName: 'Community Household',
          organizationType: FoodBridgeOrganizationType.household,
          address: '12 Market Street',
          city: 'Springfield',
          state: 'CA',
          postalCode: '90210',
          shareLocationForMatching: true,
          manualLatitude: 37.73,
          manualLongitude: -122.42,
        );

        expect(profile.shareLocationForMatching, isTrue);
        final stored = await FoodBridgeProfile.db.findById(
          session,
          profile.id!,
        );
        expect(stored?.locationLatitude, 37.73);
        expect(stored?.locationLongitude, -122.42);
        expect(stored?.locationSource, FoodBridgeLocationSource.manual);
        expect(
          stored?.locationPrecision,
          FoodBridgeLocationPrecision.userProvided,
        );

        await endpoints.foodBridgeProfile.saveMine(
          authenticated,
          fullName: 'Community Member',
          phoneNumber: '+1 555 123 4567',
          accountRole: FoodBridgeAccountRole.donor,
          organizationName: 'Community Household',
          organizationType: FoodBridgeOrganizationType.household,
          address: '12 Market Street',
          city: 'Springfield',
          state: 'CA',
          postalCode: '90210',
          shareLocationForMatching: false,
        );

        final optedOut = await FoodBridgeProfile.db.findById(
          session,
          profile.id!,
        );
        expect(optedOut?.shareLocationForMatching, isFalse);
        expect(optedOut?.locationLatitude, isNull);
        expect(optedOut?.locationLongitude, isNull);
        expect(optedOut?.locationSource, isNull);
        expect(optedOut?.locationPrecision, isNull);
        expect(optedOut?.locationUpdatedAt, isNull);
      },
    );

    test(
      'when a user submits invalid manual coordinates then profile saving is rejected',
      () async {
        final session = sessionBuilder.build();
        final userId = await _createAuthUser(
          session,
          'invalid-location@example.test',
        );
        final authenticated = sessionBuilder.copyWith(
          authentication: AuthenticationOverride.authenticationInfo(
            userId.toString(),
            {Scope('user')},
          ),
        );

        await expectLater(
          endpoints.foodBridgeProfile.saveMine(
            authenticated,
            fullName: 'Community Member',
            phoneNumber: '+1 555 123 4567',
            accountRole: FoodBridgeAccountRole.donor,
            organizationName: 'Community Household',
            organizationType: FoodBridgeOrganizationType.household,
            address: '12 Market Street',
            city: 'Springfield',
            state: 'CA',
            postalCode: '90210',
            shareLocationForMatching: true,
            manualLatitude: 91,
            manualLongitude: -122.42,
          ),
          throwsA(isA<FoodBridgeProfileValidationException>()),
        );
      },
    );

    test(
      'when a household does not consent then its address is saved without geocoding',
      () async {
        final session = sessionBuilder.build();
        final userId = await _createAuthUser(
          session,
          'no-location-consent@example.test',
        );
        final authenticated = sessionBuilder.copyWith(
          authentication: AuthenticationOverride.authenticationInfo(
            userId.toString(),
            {Scope('user')},
          ),
        );

        final profile = await endpoints.foodBridgeProfile.saveMine(
          authenticated,
          fullName: 'Community Member',
          phoneNumber: '+1 555 123 4567',
          accountRole: FoodBridgeAccountRole.donor,
          organizationName: 'Community Household',
          organizationType: FoodBridgeOrganizationType.household,
          address: '12 Market Street',
          city: 'Springfield',
          state: 'CA',
          postalCode: '90210',
        );

        final stored = await FoodBridgeProfile.db.findById(
          session,
          profile.id!,
        );
        expect(stored?.shareLocationForMatching, isFalse);
        expect(stored?.locationLatitude, isNull);
        expect(stored?.locationLongitude, isNull);
      },
    );

    test(
      'when a profile role changes then the server returns the saved role',
      () async {
        final session = sessionBuilder.build();
        final userId = await _createAuthUser(session, 'role@example.test');
        final authenticated = sessionBuilder.copyWith(
          authentication: AuthenticationOverride.authenticationInfo(
            userId.toString(),
            {Scope('user')},
          ),
        );

        expect(
          await endpoints.foodBridgeProfile.getCurrentRole(authenticated),
          isNull,
        );

        await endpoints.foodBridgeProfile.saveMine(
          authenticated,
          fullName: 'Community Member',
          phoneNumber: '+1 555 123 4567',
          accountRole: FoodBridgeAccountRole.donor,
          organizationName: 'Community Kitchen',
          organizationType: FoodBridgeOrganizationType.restaurant,
          address: '12 Market Street',
          city: 'Springfield',
          state: 'CA',
          postalCode: '90210',
        );
        expect(
          await endpoints.foodBridgeProfile.getCurrentRole(authenticated),
          FoodBridgeUserRole.donor,
        );

        await endpoints.foodBridgeProfile.saveMine(
          authenticated,
          fullName: 'Community Member',
          phoneNumber: '+1 555 123 4567',
          accountRole: FoodBridgeAccountRole.recipient,
          organizationName: 'Community Shelter',
          organizationType: FoodBridgeOrganizationType.orphanage,
          address: '12 Market Street',
          city: 'Springfield',
          state: 'CA',
          postalCode: '90210',
        );
        expect(
          await endpoints.foodBridgeProfile.getCurrentRole(authenticated),
          FoodBridgeUserRole.recipient,
        );
      },
    );

    test(
      'when another account saves a profile then it cannot change the owner role',
      () async {
        final session = sessionBuilder.build();
        final ownerId = await _createAuthUser(
          session,
          'role-owner@example.test',
        );
        final otherId = await _createAuthUser(
          session,
          'role-other@example.test',
        );
        final owner = sessionBuilder.copyWith(
          authentication: AuthenticationOverride.authenticationInfo(
            ownerId.toString(),
            {Scope('user')},
          ),
        );
        final other = sessionBuilder.copyWith(
          authentication: AuthenticationOverride.authenticationInfo(
            otherId.toString(),
            {Scope('user')},
          ),
        );

        final ownerProfile = await endpoints.foodBridgeProfile.saveMine(
          owner,
          fullName: 'Original Donor',
          phoneNumber: '+1 555 123 4567',
          accountRole: FoodBridgeAccountRole.donor,
          organizationName: 'Original Kitchen',
          organizationType: FoodBridgeOrganizationType.restaurant,
          address: '12 Market Street',
          city: 'Springfield',
          state: 'CA',
          postalCode: '90210',
        );
        await endpoints.foodBridgeProfile.saveMine(
          other,
          fullName: 'Other Recipient',
          phoneNumber: '+1 555 765 4321',
          accountRole: FoodBridgeAccountRole.recipient,
          organizationName: 'Other Shelter',
          organizationType: FoodBridgeOrganizationType.orphanage,
          address: '24 Market Street',
          city: 'Springfield',
          state: 'CA',
          postalCode: '90210',
        );

        final storedOwner = await endpoints.foodBridgeProfile.getMine(owner);
        expect(storedOwner?.id, ownerProfile.id);
        expect(storedOwner?.accountRole, FoodBridgeAccountRole.donor);
        expect(
          await endpoints.foodBridgeProfile.getCurrentRole(owner),
          FoodBridgeUserRole.donor,
        );
      },
    );

    test(
      'when a signed-in non-admin requests NGO review then access is denied',
      () async {
        final session = sessionBuilder.build();
        final userId = await _createAuthUser(session, 'reviewer@example.test');
        final reviewer = sessionBuilder.copyWith(
          authentication: AuthenticationOverride.authenticationInfo(
            userId.toString(),
            {Scope('user')},
          ),
        );

        await expectLater(
          endpoints.ngoVerification.pendingReviews(reviewer),
          throwsA(isA<ServerpodInsufficientAccessException>()),
        );
        await expectLater(
          endpoints.ngoVerification.setProfileStatus(
            reviewer,
            profileId: 1,
            status: NgoVerificationStatus.approved,
          ),
          throwsA(isA<ServerpodInsufficientAccessException>()),
        );
      },
    );

    test(
      'when an administrator checks roles then scope grants admin without a profile',
      () async {
        final session = sessionBuilder.build();
        final userId = await _createAuthUser(session, 'admin@example.test');
        final administrator = sessionBuilder.copyWith(
          authentication: AuthenticationOverride.authenticationInfo(
            userId.toString(),
            {Scope.admin},
          ),
        );

        expect(
          await endpoints.foodBridgeProfile.getCurrentRole(administrator),
          FoodBridgeUserRole.admin,
        );
        expect(
          await endpoints.ngoVerification.pendingReviews(administrator),
          isEmpty,
        );
      },
    );

    test(
      'when donor and recipient types do not match then saving is rejected',
      () async {
        final session = sessionBuilder.build();
        final userId = await _createAuthUser(session, 'donor@example.test');
        final authenticated = sessionBuilder.copyWith(
          authentication: AuthenticationOverride.authenticationInfo(
            userId.toString(),
            {Scope('user')},
          ),
        );

        await expectLater(
          endpoints.foodBridgeProfile.saveMine(
            authenticated,
            fullName: 'Food Donor',
            phoneNumber: '+1 555 123 4567',
            accountRole: FoodBridgeAccountRole.donor,
            organizationName: 'Neighbourhood NGO',
            organizationType: FoodBridgeOrganizationType.ngo,
            address: '12 Market Street',
            city: 'Springfield',
            state: 'CA',
            postalCode: '90210',
          ),
          throwsA(isA<FoodBridgeProfileValidationException>()),
        );
      },
    );
  });
}

Future<UuidValue> _createAuthUser(Session session, String email) async {
  final authUser = await AuthServices.instance.authUsers.create(session);
  final authUserId = authUser.id;
  await AuthServices.instance.userProfiles.createUserProfile(
    session,
    authUserId,
    UserProfileData(email: email),
  );
  return authUserId;
}
