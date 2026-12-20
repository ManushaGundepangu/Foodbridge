import 'package:foodbridge_server/src/generated/protocol.dart';
import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given FoodBridge statistics', (sessionBuilder, endpoints) {
    setUpAll(() {
      AuthServices.set(tokenManagerBuilders: [JwtConfigFromPasswords()]);
    });

    test(
      'when real donation records exist then admin statistics are protected and impact statistics reflect them',
      () async {
        final session = sessionBuilder.build();
        final donor = await _createAccount(
          sessionBuilder,
          session,
          FoodBridgeAccountRole.donor,
          'stats-donor@example.test',
        );
        final recipient = await _createAccount(
          sessionBuilder,
          session,
          FoodBridgeAccountRole.recipient,
          'stats-recipient@example.test',
        );
        final now = DateTime.now().toUtc();
        final deliveredDonation = await endpoints.foodDonation.createDonation(
          donor.session,
          foodName: 'Delivered meals',
          description: null,
          category: FoodCategory.meals,
          foodType: FoodType.vegetarian,
          quantity: 4,
          quantityUnit: FoodQuantityUnit.meals,
          peopleServed: 4,
          preparationAt: now.subtract(const Duration(minutes: 20)),
          expiresAt: now.add(const Duration(hours: 3)),
          pickupAddress: '12 Market Street',
          pickupInstructions: null,
          safetyDeclarationAccepted: true,
        );
        await FoodDonation.db.updateRow(
          session,
          deliveredDonation.copyWith(
            remainingQuantity: 0,
            status: FoodDonationStatus.delivered,
          ),
        );
        final availableDonation = await endpoints.foodDonation.createDonation(
          donor.session,
          foodName: 'Available fruit',
          description: null,
          category: FoodCategory.fruits,
          foodType: FoodType.vegan,
          quantity: 3,
          quantityUnit: FoodQuantityUnit.meals,
          peopleServed: 3,
          preparationAt: now.subtract(const Duration(minutes: 20)),
          expiresAt: now.add(const Duration(hours: 3)),
          pickupAddress: '12 Market Street',
          pickupInstructions: null,
          safetyDeclarationAccepted: true,
        );
        await endpoints.recipientFood.submitRequest(
          recipient.session,
          donationId: availableDonation.id!,
          requestedQuantity: 1,
          quantityUnit: FoodQuantityUnit.meals,
          message: null,
        );

        await expectLater(
          endpoints.foodBridgeStatistics.getAdminStatistics(
            recipient.session,
          ),
          throwsA(isA<FoodBridgeStatisticsException>()),
        );

        final adminId = await _createAuthUser(
          session,
          'stats-admin@example.test',
        );
        final admin = sessionBuilder.copyWith(
          authentication: AuthenticationOverride.authenticationInfo(
            adminId.toString(),
            {Scope.admin},
          ),
        );
        final adminStatistics = await endpoints.foodBridgeStatistics
            .getAdminStatistics(admin);
        expect(adminStatistics.totalAccounts, 2);
        expect(adminStatistics.donorAccounts, 1);
        expect(adminStatistics.recipientAccounts, 1);
        expect(adminStatistics.totalDonations, 2);
        expect(adminStatistics.availableDonations, 1);
        expect(adminStatistics.pendingRequests, 1);
        expect(adminStatistics.deliveredDonations, 1);

        final impact = await endpoints.foodBridgeStatistics.getImpactStatistics(
          recipient.session,
        );
        expect(impact.totalDonations, 2);
        expect(impact.availableDonations, 1);
        expect(impact.deliveredDonations, 1);
      },
    );
  });
}

Future<_StatisticsAccount> _createAccount(
  TestSessionBuilder sessionBuilder,
  Session session,
  FoodBridgeAccountRole role,
  String email,
) async {
  final authUserId = await _createAuthUser(session, email);
  final organizationType = role == FoodBridgeAccountRole.donor
      ? FoodBridgeOrganizationType.restaurant
      : FoodBridgeOrganizationType.orphanage;
  await FoodBridgeProfile.db.insertRow(
    session,
    FoodBridgeProfile(
      authUserId: authUserId,
      fullName: 'Statistics Test User',
      email: email,
      phoneNumber: '+1 555 123 4567',
      accountRole: role,
      organizationName: 'Statistics Test Organization',
      organizationType: organizationType,
      address: '12 Market Street',
      city: 'Springfield',
      state: 'CA',
      postalCode: '90210',
      ngoVerificationStatus: NgoVerificationStatus.notApplicable,
    ),
  );
  return _StatisticsAccount(
    session: sessionBuilder.copyWith(
      authentication: AuthenticationOverride.authenticationInfo(
        authUserId.toString(),
        {Scope('user')},
      ),
    ),
  );
}

Future<UuidValue> _createAuthUser(Session session, String email) async {
  final authUser = await AuthServices.instance.authUsers.create(session);
  await AuthServices.instance.userProfiles.createUserProfile(
    session,
    authUser.id,
    UserProfileData(email: email),
  );
  return authUser.id;
}

class _StatisticsAccount {
  const _StatisticsAccount({required this.session});

  final TestSessionBuilder session;
}
