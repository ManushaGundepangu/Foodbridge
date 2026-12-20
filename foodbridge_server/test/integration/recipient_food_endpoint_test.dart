import 'package:foodbridge_server/src/generated/protocol.dart';
import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given recipient food discovery and request endpoints', (
    sessionBuilder,
    endpoints,
  ) {
    setUpAll(() {
      AuthServices.set(tokenManagerBuilders: [JwtConfigFromPasswords()]);
    });

    test(
      'when a recipient discovers food then only available unexpired listings are returned',
      () async {
        final session = sessionBuilder.build();
        final donor = await _createTestAccount(
          sessionBuilder,
          session,
          FoodBridgeAccountRole.donor,
          'donor-discovery@example.test',
        );
        final recipient = await _createTestAccount(
          sessionBuilder,
          session,
          FoodBridgeAccountRole.recipient,
          'recipient-discovery@example.test',
        );
        await _createDonation(session, donor);
        await _createDonation(
          session,
          donor,
          foodName: 'Cancelled soup',
          status: FoodDonationStatus.cancelled,
        );
        await _createDonation(
          session,
          donor,
          foodName: 'Expired soup',
          expiresAt: DateTime.now().toUtc().subtract(
            const Duration(minutes: 5),
          ),
        );

        final listings = await endpoints.recipientFood
            .discoverAvailableDonations(
              recipient.session,
              search: 'rice',
              category: FoodCategory.meals,
              foodType: FoodType.vegetarian,
              quantityUnit: FoodQuantityUnit.meals,
              sortOrder: FoodDonationSortOrder.earliestExpiry,
            );

        expect(listings, hasLength(1));
        expect(listings.single.foodName, 'Rice and lentils');
        expect(listings.single.donorOrganizationName, 'Test Restaurant');
        expect(
          listings.single.donorOrganizationType,
          FoodBridgeOrganizationType.restaurant,
        );
        expect(
          listings.single.expiresAt.isAfter(DateTime.now().toUtc()),
          isTrue,
        );
      },
    );

    test(
      'when a donor submits a recipient request then the role is rejected',
      () async {
        final session = sessionBuilder.build();
        final donor = await _createTestAccount(
          sessionBuilder,
          session,
          FoodBridgeAccountRole.donor,
          'donor-request-denied@example.test',
        );
        final donation = await _createDonation(session, donor);

        await expectLater(
          endpoints.recipientFood.submitRequest(
            donor.session,
            donationId: donation.id!,
            requestedQuantity: 1,
            quantityUnit: FoodQuantityUnit.meals,
            message: null,
          ),
          throwsA(isA<RecipientFoodValidationException>()),
        );
      },
    );

    test(
      'when an unauthenticated account submits a recipient request then login is required',
      () async {
        final unauthenticated = sessionBuilder.copyWith(
          authentication: AuthenticationOverride.unauthenticated(),
        );

        await expectLater(
          endpoints.recipientFood.submitRequest(
            unauthenticated,
            donationId: 1,
            requestedQuantity: 1,
            quantityUnit: FoodQuantityUnit.meals,
            message: null,
          ),
          throwsA(isA<ServerpodUnauthenticatedException>()),
        );
      },
    );

    test(
      'when a recipient submits a request then it is owner-bound and non-reserving',
      () async {
        final session = sessionBuilder.build();
        final donor = await _createTestAccount(
          sessionBuilder,
          session,
          FoodBridgeAccountRole.donor,
          'donor-valid-request@example.test',
        );
        final recipient = await _createTestAccount(
          sessionBuilder,
          session,
          FoodBridgeAccountRole.recipient,
          'recipient-valid-request@example.test',
        );
        final donation = await _createDonation(session, donor);

        final request = await endpoints.recipientFood.submitRequest(
          recipient.session,
          donationId: donation.id!,
          requestedQuantity: 2,
          quantityUnit: FoodQuantityUnit.meals,
          message: 'We can pick up today.',
        );

        expect(request.id, isNotNull);
        expect(request.status, RecipientFoodRequestStatus.pending);
        expect(request.requestedQuantity, 2);
        expect(request.message, 'We can pick up today.');
        final storedRequest = await RecipientFoodRequest.db.findById(
          session,
          request.id!,
        );
        expect(storedRequest?.recipientProfileId, recipient.profile.id);
        expect(storedRequest?.pendingRequestKey, isNotNull);
        expect(
          (await FoodDonation.db.findById(session, donation.id!))?.quantity,
          donation.quantity,
        );
        expect(
          (await FoodDonation.db.findById(
            session,
            donation.id!,
          ))?.remainingQuantity,
          donation.quantity,
        );

        final ownRequests = await endpoints.recipientFood.getMyRequests(
          recipient.session,
        );
        expect(ownRequests, hasLength(1));
        expect(ownRequests.single.donationName, 'Rice and lentils');
        expect(
          ownRequests.single.status,
          RecipientFoodRequestStatus.pending,
        );

        final cancelled = await endpoints.recipientFood.cancelRequest(
          recipient.session,
          request.id!,
        );
        expect(cancelled.status, RecipientFoodRequestStatus.cancelled);
        expect(cancelled.pendingRequestKey, isNull);
        await expectLater(
          endpoints.recipientFood.cancelRequest(
            recipient.session,
            request.id!,
          ),
          throwsA(isA<RecipientFoodValidationException>()),
        );

        final renewedRequest = await endpoints.recipientFood.submitRequest(
          recipient.session,
          donationId: donation.id!,
          requestedQuantity: 1,
          quantityUnit: FoodQuantityUnit.meals,
          message: null,
        );
        expect(renewedRequest.status, RecipientFoodRequestStatus.pending);
      },
    );

    test(
      'when a recipient requests expired or unavailable food then the request is rejected',
      () async {
        final session = sessionBuilder.build();
        final donor = await _createTestAccount(
          sessionBuilder,
          session,
          FoodBridgeAccountRole.donor,
          'donor-unavailable@example.test',
        );
        final recipient = await _createTestAccount(
          sessionBuilder,
          session,
          FoodBridgeAccountRole.recipient,
          'recipient-unavailable@example.test',
        );
        final expired = await _createDonation(
          session,
          donor,
          foodName: 'Past-date food',
          expiresAt: DateTime.now().toUtc().subtract(
            const Duration(minutes: 2),
          ),
        );
        final cancelled = await _createDonation(
          session,
          donor,
          foodName: 'Cancelled food',
          status: FoodDonationStatus.cancelled,
        );

        for (final donation in [expired, cancelled]) {
          await expectLater(
            endpoints.recipientFood.submitRequest(
              recipient.session,
              donationId: donation.id!,
              requestedQuantity: 1,
              quantityUnit: FoodQuantityUnit.meals,
              message: null,
            ),
            throwsA(isA<RecipientFoodValidationException>()),
          );
          await expectLater(
            endpoints.recipientFood.getDonationDetails(
              recipient.session,
              donation.id!,
            ),
            throwsA(isA<RecipientFoodValidationException>()),
          );
        }
      },
    );

    test(
      'when requested quantity or units do not match then the request is rejected',
      () async {
        final session = sessionBuilder.build();
        final donor = await _createTestAccount(
          sessionBuilder,
          session,
          FoodBridgeAccountRole.donor,
          'donor-invalid-quantity@example.test',
        );
        final recipient = await _createTestAccount(
          sessionBuilder,
          session,
          FoodBridgeAccountRole.recipient,
          'recipient-invalid-quantity@example.test',
        );
        final donation = await _createDonation(session, donor);

        for (final quantity in [0.0, -1.0, 6.0, 1.5]) {
          await expectLater(
            endpoints.recipientFood.submitRequest(
              recipient.session,
              donationId: donation.id!,
              requestedQuantity: quantity,
              quantityUnit: FoodQuantityUnit.meals,
              message: null,
            ),
            throwsA(isA<RecipientFoodValidationException>()),
          );
        }
        await expectLater(
          endpoints.recipientFood.submitRequest(
            recipient.session,
            donationId: donation.id!,
            requestedQuantity: 1,
            quantityUnit: FoodQuantityUnit.packets,
            message: null,
          ),
          throwsA(isA<RecipientFoodValidationException>()),
        );
      },
    );

    test(
      'when a recipient sends a duplicate pending request then it is rejected',
      () async {
        final session = sessionBuilder.build();
        final donor = await _createTestAccount(
          sessionBuilder,
          session,
          FoodBridgeAccountRole.donor,
          'donor-duplicate@example.test',
        );
        final recipient = await _createTestAccount(
          sessionBuilder,
          session,
          FoodBridgeAccountRole.recipient,
          'recipient-duplicate@example.test',
        );
        final donation = await _createDonation(session, donor);

        await endpoints.recipientFood.submitRequest(
          recipient.session,
          donationId: donation.id!,
          requestedQuantity: 1,
          quantityUnit: FoodQuantityUnit.meals,
          message: null,
        );
        await expectLater(
          endpoints.recipientFood.submitRequest(
            recipient.session,
            donationId: donation.id!,
            requestedQuantity: 2,
            quantityUnit: FoodQuantityUnit.meals,
            message: null,
          ),
          throwsA(isA<RecipientFoodValidationException>()),
        );
      },
    );

    test(
      'when another recipient accesses a request then ownership is enforced',
      () async {
        final session = sessionBuilder.build();
        final donor = await _createTestAccount(
          sessionBuilder,
          session,
          FoodBridgeAccountRole.donor,
          'donor-private-request@example.test',
        );
        final owner = await _createTestAccount(
          sessionBuilder,
          session,
          FoodBridgeAccountRole.recipient,
          'request-owner@example.test',
        );
        final other = await _createTestAccount(
          sessionBuilder,
          session,
          FoodBridgeAccountRole.recipient,
          'other-recipient@example.test',
        );
        final donation = await _createDonation(session, donor);
        final request = await endpoints.recipientFood.submitRequest(
          owner.session,
          donationId: donation.id!,
          requestedQuantity: 1,
          quantityUnit: FoodQuantityUnit.meals,
          message: null,
        );

        expect(
          await endpoints.recipientFood.getMyRequests(other.session),
          isEmpty,
        );
        await expectLater(
          endpoints.recipientFood.cancelRequest(
            other.session,
            request.id!,
          ),
          throwsA(isA<RecipientFoodValidationException>()),
        );
        expect(
          (await RecipientFoodRequest.db.findById(
            session,
            request.id!,
          ))?.status,
          RecipientFoodRequestStatus.pending,
        );
      },
    );
  });
}

Future<_TestAccount> _createTestAccount(
  TestSessionBuilder sessionBuilder,
  Session session,
  FoodBridgeAccountRole role,
  String email,
) async {
  final authUser = await AuthServices.instance.authUsers.create(session);
  await AuthServices.instance.userProfiles.createUserProfile(
    session,
    authUser.id,
    UserProfileData(email: email),
  );
  final profile = await FoodBridgeProfile.db.insertRow(
    session,
    FoodBridgeProfile(
      authUserId: authUser.id,
      fullName: 'Test Organization',
      email: email,
      phoneNumber: '+1 555 123 4567',
      accountRole: role,
      organizationName: 'Test Restaurant',
      organizationType: role == FoodBridgeAccountRole.donor
          ? FoodBridgeOrganizationType.restaurant
          : FoodBridgeOrganizationType.orphanage,
      address: '12 Market Street',
      city: 'Springfield',
      state: 'CA',
      postalCode: '90210',
      ngoVerificationStatus: NgoVerificationStatus.notApplicable,
    ),
  );
  final authenticated = sessionBuilder.copyWith(
    authentication: AuthenticationOverride.authenticationInfo(
      authUser.id.toString(),
      {Scope('user')},
    ),
  );
  return _TestAccount(profile: profile, session: authenticated);
}

Future<FoodDonation> _createDonation(
  Session session,
  _TestAccount donor, {
  String foodName = 'Rice and lentils',
  double quantity = 5,
  FoodDonationStatus status = FoodDonationStatus.available,
  DateTime? expiresAt,
}) {
  final now = DateTime.now().toUtc();
  return FoodDonation.db.insertRow(
    session,
    FoodDonation(
      donorProfileId: donor.profile.id!,
      foodName: foodName,
      description: 'Prepared today',
      category: FoodCategory.meals,
      foodType: FoodType.vegetarian,
      quantity: quantity,
      remainingQuantity: quantity,
      quantityUnit: FoodQuantityUnit.meals,
      peopleServed: quantity.toInt(),
      preparationAt: now.subtract(const Duration(minutes: 30)),
      expiresAt: expiresAt ?? now.add(const Duration(hours: 4)),
      pickupAddress: '12 Market Street',
      pickupInstructions: 'Use the side entrance',
      safetyDeclarationAccepted: true,
      status: status,
      createdAt: now,
      updatedAt: now,
    ),
  );
}

class _TestAccount {
  const _TestAccount({required this.profile, required this.session});

  final FoodBridgeProfile profile;
  final TestSessionBuilder session;
}
