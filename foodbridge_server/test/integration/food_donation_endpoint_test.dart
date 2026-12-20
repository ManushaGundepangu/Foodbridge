import 'package:foodbridge_server/src/generated/protocol.dart';
import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given FoodBridge donation endpoint', (
    sessionBuilder,
    endpoints,
  ) {
    setUpAll(() {
      AuthServices.set(tokenManagerBuilders: [JwtConfigFromPasswords()]);
    });

    test(
      'when a donor creates and manages a donation then it is owner-bound',
      () async {
        final session = sessionBuilder.build();
        final donorId = await _createAuthUser(session, 'donor@example.test');
        final donorProfile = await _createFoodBridgeProfile(
          session,
          donorId,
          FoodBridgeAccountRole.donor,
          FoodBridgeOrganizationType.restaurant,
        );
        final donor = sessionBuilder.copyWith(
          authentication: AuthenticationOverride.authenticationInfo(
            donorId.toString(),
            {Scope('user')},
          ),
        );
        final now = DateTime.now().toUtc();
        final donation = await endpoints.foodDonation.createDonation(
          donor,
          foodName: 'Vegetable curry',
          description: 'Prepared this afternoon',
          category: FoodCategory.meals,
          foodType: FoodType.vegan,
          quantity: 24,
          quantityUnit: FoodQuantityUnit.meals,
          peopleServed: 24,
          preparationAt: now.subtract(const Duration(minutes: 30)),
          expiresAt: now.add(const Duration(hours: 4)),
          pickupAddress: '12 Market Street',
          pickupInstructions: 'Use the side entrance',
          safetyDeclarationAccepted: true,
        );

        expect(donation.id, isNotNull);
        expect(donation.status, FoodDonationStatus.available);
        expect(donation.safetyDeclarationAccepted, isTrue);
        expect(donation.createdAt, isNotNull);
        expect(donation.updatedAt, isNotNull);

        final stored = await FoodDonation.db.findById(
          session,
          donation.id!,
        );
        expect(stored?.donorProfileId, donorProfile.id);

        final myDonations = await endpoints.foodDonation.getMyDonations(donor);
        expect(myDonations.map((item) => item.id), [donation.id]);

        final details = await endpoints.foodDonation.getMyDonation(
          donor,
          donation.id!,
        );
        expect(details.foodName, 'Vegetable curry');

        final updated = await endpoints.foodDonation.updateDonation(
          donor,
          donationId: donation.id!,
          foodName: 'Seasonal vegetable curry',
          description: 'Prepared this afternoon',
          category: FoodCategory.meals,
          foodType: FoodType.vegan,
          quantity: 20,
          quantityUnit: FoodQuantityUnit.meals,
          peopleServed: 20,
          preparationAt: now.subtract(const Duration(minutes: 30)),
          expiresAt: now.add(const Duration(hours: 4)),
          pickupAddress: '12 Market Street',
          pickupInstructions: 'Use the side entrance',
          safetyDeclarationAccepted: true,
        );
        expect(updated.foodName, 'Seasonal vegetable curry');
        expect(updated.quantity, 20);
        expect(updated.updatedAt.isAfter(donation.updatedAt), isTrue);

        final cancelled = await endpoints.foodDonation.cancelDonation(
          donor,
          donation.id!,
        );
        expect(cancelled.status, FoodDonationStatus.cancelled);

        await expectLater(
          endpoints.foodDonation.cancelDonation(donor, donation.id!),
          throwsA(isA<FoodDonationValidationException>()),
        );
      },
    );

    test(
      'when a recipient tries to create a donation then access is denied',
      () async {
        final session = sessionBuilder.build();
        final recipientId = await _createAuthUser(
          session,
          'recipient@example.test',
        );
        await _createFoodBridgeProfile(
          session,
          recipientId,
          FoodBridgeAccountRole.recipient,
          FoodBridgeOrganizationType.orphanage,
        );
        final recipient = sessionBuilder.copyWith(
          authentication: AuthenticationOverride.authenticationInfo(
            recipientId.toString(),
            {Scope('user')},
          ),
        );

        await expectLater(
          endpoints.foodDonation.createDonation(
            recipient,
            foodName: 'Rice',
            description: null,
            category: FoodCategory.rice,
            foodType: FoodType.vegetarian,
            quantity: 4,
            quantityUnit: FoodQuantityUnit.meals,
            peopleServed: null,
            preparationAt: DateTime.now().toUtc(),
            expiresAt: DateTime.now().toUtc().add(const Duration(hours: 2)),
            pickupAddress: '12 Market Street',
            pickupInstructions: null,
            safetyDeclarationAccepted: true,
          ),
          throwsA(isA<FoodDonationValidationException>()),
        );
      },
    );

    test(
      'when an unauthenticated account tries to create a donation then login is required',
      () async {
        final unauthenticated = sessionBuilder.copyWith(
          authentication: AuthenticationOverride.unauthenticated(),
        );
        final now = DateTime.now().toUtc();

        await expectLater(
          endpoints.foodDonation.createDonation(
            unauthenticated,
            foodName: 'Rice',
            description: null,
            category: FoodCategory.rice,
            foodType: FoodType.vegetarian,
            quantity: 4,
            quantityUnit: FoodQuantityUnit.meals,
            peopleServed: null,
            preparationAt: now,
            expiresAt: now.add(const Duration(hours: 2)),
            pickupAddress: '12 Market Street',
            pickupInstructions: null,
            safetyDeclarationAccepted: true,
          ),
          throwsA(isA<ServerpodUnauthenticatedException>()),
        );
      },
    );

    test(
      'when a different donor requests a donation then they cannot view or change it',
      () async {
        final session = sessionBuilder.build();
        final ownerId = await _createAuthUser(session, 'owner@example.test');
        final otherId = await _createAuthUser(session, 'other@example.test');
        await _createFoodBridgeProfile(
          session,
          ownerId,
          FoodBridgeAccountRole.donor,
          FoodBridgeOrganizationType.restaurant,
        );
        await _createFoodBridgeProfile(
          session,
          otherId,
          FoodBridgeAccountRole.donor,
          FoodBridgeOrganizationType.hostel,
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
        final now = DateTime.now().toUtc();
        final donation = await endpoints.foodDonation.createDonation(
          owner,
          foodName: 'Fresh apples',
          description: null,
          category: FoodCategory.fruits,
          foodType: FoodType.vegan,
          quantity: 5,
          quantityUnit: FoodQuantityUnit.kilograms,
          peopleServed: null,
          preparationAt: now.subtract(const Duration(minutes: 30)),
          expiresAt: now.add(const Duration(hours: 4)),
          pickupAddress: '12 Market Street',
          pickupInstructions: null,
          safetyDeclarationAccepted: true,
        );

        expect(await endpoints.foodDonation.getMyDonations(other), isEmpty);
        await expectLater(
          endpoints.foodDonation.getMyDonation(other, donation.id!),
          throwsA(isA<FoodDonationValidationException>()),
        );
        await expectLater(
          endpoints.foodDonation.updateDonation(
            other,
            donationId: donation.id!,
            foodName: 'Changed by another donor',
            description: null,
            category: FoodCategory.fruits,
            foodType: FoodType.vegan,
            quantity: 5,
            quantityUnit: FoodQuantityUnit.kilograms,
            peopleServed: null,
            preparationAt: now.subtract(const Duration(minutes: 30)),
            expiresAt: now.add(const Duration(hours: 4)),
            pickupAddress: '12 Market Street',
            pickupInstructions: null,
            safetyDeclarationAccepted: true,
          ),
          throwsA(isA<FoodDonationValidationException>()),
        );
        await expectLater(
          endpoints.foodDonation.cancelDonation(other, donation.id!),
          throwsA(isA<FoodDonationValidationException>()),
        );
        expect(
          (await endpoints.foodDonation.getMyDonation(
            owner,
            donation.id!,
          )).status,
          FoodDonationStatus.available,
        );
      },
    );

    test(
      'when a donor reviews requests then approved quantities are allocated once and fulfilment is recorded',
      () async {
        final session = sessionBuilder.build();
        final donorId = await _createAuthUser(session, 'reviewer@example.test');
        final otherDonorId = await _createAuthUser(
          session,
          'other-reviewer@example.test',
        );
        final recipientOneId = await _createAuthUser(
          session,
          'recipient-one@example.test',
        );
        final recipientTwoId = await _createAuthUser(
          session,
          'recipient-two@example.test',
        );
        final volunteerId = await _createAuthUser(
          session,
          'delivery-volunteer@example.test',
        );
        final unassignedVolunteerId = await _createAuthUser(
          session,
          'unassigned-volunteer@example.test',
        );
        await _createFoodBridgeProfile(
          session,
          donorId,
          FoodBridgeAccountRole.donor,
          FoodBridgeOrganizationType.restaurant,
        );
        await _createFoodBridgeProfile(
          session,
          otherDonorId,
          FoodBridgeAccountRole.donor,
          FoodBridgeOrganizationType.hostel,
        );
        await _createFoodBridgeProfile(
          session,
          recipientOneId,
          FoodBridgeAccountRole.recipient,
          FoodBridgeOrganizationType.orphanage,
        );
        await _createFoodBridgeProfile(
          session,
          recipientTwoId,
          FoodBridgeAccountRole.recipient,
          FoodBridgeOrganizationType.charityOrganization,
        );
        final volunteerProfile = await _createFoodBridgeProfile(
          session,
          volunteerId,
          FoodBridgeAccountRole.volunteer,
          FoodBridgeOrganizationType.other,
        );
        await _createFoodBridgeProfile(
          session,
          unassignedVolunteerId,
          FoodBridgeAccountRole.volunteer,
          FoodBridgeOrganizationType.other,
        );
        TestSessionBuilder authenticated(UuidValue userId) =>
            sessionBuilder.copyWith(
              authentication: AuthenticationOverride.authenticationInfo(
                userId.toString(),
                {Scope('user')},
              ),
            );
        final donor = authenticated(donorId);
        final otherDonor = authenticated(otherDonorId);
        final recipientOne = authenticated(recipientOneId);
        final recipientTwo = authenticated(recipientTwoId);
        final volunteer = authenticated(volunteerId);
        final unassignedVolunteer = authenticated(unassignedVolunteerId);
        final now = DateTime.now().toUtc();
        final donation = await endpoints.foodDonation.createDonation(
          donor,
          foodName: 'Community meal boxes',
          description: null,
          category: FoodCategory.meals,
          foodType: FoodType.vegetarian,
          quantity: 5,
          quantityUnit: FoodQuantityUnit.meals,
          peopleServed: 5,
          preparationAt: now.subtract(const Duration(minutes: 20)),
          expiresAt: now.add(const Duration(hours: 3)),
          pickupAddress: '12 Market Street',
          pickupInstructions: null,
          safetyDeclarationAccepted: true,
        );
        final firstRequest = await endpoints.recipientFood.submitRequest(
          recipientOne,
          donationId: donation.id!,
          requestedQuantity: 4,
          quantityUnit: FoodQuantityUnit.meals,
          message: null,
        );
        final competingRequest = await endpoints.recipientFood.submitRequest(
          recipientTwo,
          donationId: donation.id!,
          requestedQuantity: 2,
          quantityUnit: FoodQuantityUnit.meals,
          message: null,
        );

        expect(
          (await endpoints.foodDonation.getIncomingRequests(donor)).length,
          2,
        );
        expect(
          await endpoints.foodDonation.getIncomingRequests(otherDonor),
          isEmpty,
        );
        await expectLater(
          endpoints.foodDonation.approveRequest(
            otherDonor,
            firstRequest.id!,
          ),
          throwsA(isA<FoodDonationValidationException>()),
        );

        final approvalNotification = endpoints.foodDonation
            .listenForMyDeliveryNotifications(recipientOne)
            .first;
        await flushEventQueue();
        final approved = await endpoints.foodDonation.approveRequest(
          donor,
          firstRequest.id!,
        );
        expect((await approvalNotification).title, 'Request approved');
        expect(approved.status, RecipientFoodRequestStatus.approved);
        final afterFirstApproval = await endpoints.foodDonation.getMyDonation(
          donor,
          donation.id!,
        );
        expect(afterFirstApproval.remainingQuantity, 1);
        expect(afterFirstApproval.status, FoodDonationStatus.available);
        await expectLater(
          endpoints.foodDonation.approveRequest(
            donor,
            competingRequest.id!,
          ),
          throwsA(isA<FoodDonationValidationException>()),
        );
        expect(
          (await endpoints.recipientFood.getMyRequests(
            recipientTwo,
          )).single.status,
          RecipientFoodRequestStatus.pending,
        );

        await endpoints.foodDonation.rejectRequest(
          donor,
          competingRequest.id!,
        );
        final finalRequest = await endpoints.recipientFood.submitRequest(
          recipientTwo,
          donationId: donation.id!,
          requestedQuantity: 1,
          quantityUnit: FoodQuantityUnit.meals,
          message: null,
        );
        await endpoints.foodDonation.approveRequest(
          donor,
          finalRequest.id!,
        );
        final reserved = await endpoints.foodDonation.getMyDonation(
          donor,
          donation.id!,
        );
        expect(reserved.remainingQuantity, 0);
        expect(reserved.status, FoodDonationStatus.reserved);

        final firstOtp =
            (await endpoints.recipientFood.getMyRequests(
                  recipientOne,
                ))
                .singleWhere((request) => request.requestId == firstRequest.id)
                .deliveryOtp!;
        final secondOtp =
            (await endpoints.recipientFood.getMyRequests(
                  recipientTwo,
                ))
                .singleWhere((request) => request.requestId == finalRequest.id)
                .deliveryOtp!;
        expect(firstOtp, matches(RegExp(r'^\d{6}$')));
        expect(secondOtp, matches(RegExp(r'^\d{6}$')));
        expect(firstOtp, isNot(secondOtp));

        final volunteers = await endpoints.foodDonation.getAvailableVolunteers(
          donor,
        );
        expect(volunteers.map((item) => item.profileId), hasLength(2));
        await endpoints.foodDonation.assignVolunteer(
          donor,
          requestId: firstRequest.id!,
          volunteerProfileId: volunteerProfile.id!,
        );
        await endpoints.foodDonation.assignVolunteer(
          donor,
          requestId: finalRequest.id!,
          volunteerProfileId: volunteerProfile.id!,
        );

        final assignedDeliveries = await endpoints.foodDonation
            .getMyAssignedDeliveryRequests(volunteer);
        expect(assignedDeliveries, hasLength(2));
        final firstAssignedDelivery = assignedDeliveries.singleWhere(
          (delivery) => delivery.requestId == firstRequest.id,
        );
        expect(
          firstAssignedDelivery.status,
          RecipientFoodRequestStatus.approved,
        );
        expect(firstAssignedDelivery.donationName, 'Community meal boxes');
        expect(firstAssignedDelivery.category, FoodCategory.meals);
        expect(firstAssignedDelivery.foodType, FoodType.vegetarian);
        expect(firstAssignedDelivery.requestedQuantity, 4);
        expect(firstAssignedDelivery.quantityUnit, FoodQuantityUnit.meals);
        expect(firstAssignedDelivery.pickupAddress, '12 Market Street');
        expect(firstAssignedDelivery.recipientName, 'Community Member');
        expect(firstAssignedDelivery.recipientPhoneNumber, '+1 555 123 4567');
        expect(
          firstAssignedDelivery.deliveryAddress,
          '12 Market Street, Springfield, CA 90210',
        );

        await endpoints.foodDonation.markRequestPickedUp(
          donor,
          firstRequest.id!,
        );
        final pickedUp = await endpoints.foodDonation.markRequestPickedUp(
          donor,
          finalRequest.id!,
        );
        expect(pickedUp.status, RecipientFoodRequestStatus.pickedUp);
        expect(
          (await endpoints.foodDonation.getMyDonation(
            donor,
            donation.id!,
          )).status,
          FoodDonationStatus.pickedUp,
        );
        expect(
          await endpoints.foodDonation.getMyAssignedDeliveryRequests(
            unassignedVolunteer,
          ),
          isEmpty,
        );
        await expectLater(
          endpoints.foodDonation.confirmRequestDelivery(
            unassignedVolunteer,
            requestId: firstRequest.id!,
            otp: firstOtp,
          ),
          throwsA(isA<FoodDonationValidationException>()),
        );
        await expectLater(
          endpoints.foodDonation.markRequestDelivered(donor, firstRequest.id!),
          throwsA(isA<FoodDonationValidationException>()),
        );
        expect(
          await endpoints.foodDonation.confirmRequestDelivery(
            volunteer,
            requestId: firstRequest.id!,
            otp: firstOtp == '000000' ? '000001' : '000000',
          ),
          isFalse,
        );
        final donorNotification = endpoints.foodDonation
            .listenForMyDeliveryNotifications(donor)
            .first;
        final recipientNotification = endpoints.foodDonation
            .listenForMyDeliveryNotifications(recipientOne)
            .first;
        await flushEventQueue();
        expect(
          await endpoints.foodDonation.confirmRequestDelivery(
            volunteer,
            requestId: firstRequest.id!,
            otp: firstOtp,
          ),
          isTrue,
        );
        expect((await donorNotification).title, 'Food delivered');
        expect((await recipientNotification).title, 'Delivery confirmed');
        final donorNotificationForSecond = endpoints.foodDonation
            .listenForMyDeliveryNotifications(donor)
            .first;
        final recipientNotificationForSecond = endpoints.foodDonation
            .listenForMyDeliveryNotifications(recipientTwo)
            .first;
        await flushEventQueue();
        final delivered = await endpoints.foodDonation.confirmRequestDelivery(
          volunteer,
          requestId: finalRequest.id!,
          otp: secondOtp,
        );
        expect(delivered, isTrue);
        expect((await donorNotificationForSecond).requestId, finalRequest.id);
        expect(
          (await recipientNotificationForSecond).requestId,
          finalRequest.id,
        );
        expect(
          (await endpoints.foodDonation.getMyDonation(
            donor,
            donation.id!,
          )).status,
          FoodDonationStatus.delivered,
        );
        expect(
          (await endpoints.recipientFood.getMyRequests(
            recipientOne,
          )).single.donationStatus,
          FoodDonationStatus.delivered,
        );
        expect(
          (await endpoints.recipientFood.getMyRequests(
            recipientOne,
          )).single.deliveryOtp,
          isNull,
        );
        final completedAssignments = await endpoints.foodDonation
            .getMyAssignedDeliveryRequests(volunteer);
        expect(completedAssignments, hasLength(2));
        expect(
          completedAssignments
              .singleWhere((delivery) => delivery.requestId == firstRequest.id)
              .status,
          RecipientFoodRequestStatus.delivered,
        );
      },
    );

    test(
      'when fractional kilogram requests are approved then floating point noise does not block allocation',
      () async {
        final session = sessionBuilder.build();
        final donorId = await _createAuthUser(
          session,
          'fractional-donor@example.test',
        );
        final firstRecipientId = await _createAuthUser(
          session,
          'fractional-recipient-one@example.test',
        );
        final secondRecipientId = await _createAuthUser(
          session,
          'fractional-recipient-two@example.test',
        );
        await _createFoodBridgeProfile(
          session,
          donorId,
          FoodBridgeAccountRole.donor,
          FoodBridgeOrganizationType.restaurant,
        );
        await _createFoodBridgeProfile(
          session,
          firstRecipientId,
          FoodBridgeAccountRole.recipient,
          FoodBridgeOrganizationType.orphanage,
        );
        await _createFoodBridgeProfile(
          session,
          secondRecipientId,
          FoodBridgeAccountRole.recipient,
          FoodBridgeOrganizationType.charityOrganization,
        );
        TestSessionBuilder authenticated(UuidValue userId) =>
            sessionBuilder.copyWith(
              authentication: AuthenticationOverride.authenticationInfo(
                userId.toString(),
                {Scope('user')},
              ),
            );
        final donor = authenticated(donorId);
        final firstRecipient = authenticated(firstRecipientId);
        final secondRecipient = authenticated(secondRecipientId);
        final now = DateTime.now().toUtc();
        final donation = await endpoints.foodDonation.createDonation(
          donor,
          foodName: 'Fresh produce',
          description: null,
          category: FoodCategory.vegetables,
          foodType: FoodType.vegan,
          quantity: 0.3,
          quantityUnit: FoodQuantityUnit.kilograms,
          peopleServed: null,
          preparationAt: now.subtract(const Duration(minutes: 10)),
          expiresAt: now.add(const Duration(hours: 3)),
          pickupAddress: '12 Market Street',
          pickupInstructions: null,
          safetyDeclarationAccepted: true,
        );
        final firstRequest = await endpoints.recipientFood.submitRequest(
          firstRecipient,
          donationId: donation.id!,
          requestedQuantity: 0.1,
          quantityUnit: FoodQuantityUnit.kilograms,
          message: null,
        );
        final secondRequest = await endpoints.recipientFood.submitRequest(
          secondRecipient,
          donationId: donation.id!,
          requestedQuantity: 0.2,
          quantityUnit: FoodQuantityUnit.kilograms,
          message: null,
        );

        await endpoints.foodDonation.approveRequest(donor, firstRequest.id!);
        expect(
          (await endpoints.foodDonation.getMyDonation(
            donor,
            donation.id!,
          )).remainingQuantity,
          0.2,
        );
        await endpoints.foodDonation.approveRequest(donor, secondRequest.id!);
        final fullyAllocated = await endpoints.foodDonation.getMyDonation(
          donor,
          donation.id!,
        );
        expect(fullyAllocated.remainingQuantity, 0);
        expect(fullyAllocated.status, FoodDonationStatus.reserved);
      },
    );

    test(
      'when donation quantity or dates are invalid then creation is rejected',
      () async {
        final session = sessionBuilder.build();
        final donorId = await _createAuthUser(session, 'invalid@example.test');
        await _createFoodBridgeProfile(
          session,
          donorId,
          FoodBridgeAccountRole.donor,
          FoodBridgeOrganizationType.restaurant,
        );
        final donor = sessionBuilder.copyWith(
          authentication: AuthenticationOverride.authenticationInfo(
            donorId.toString(),
            {Scope('user')},
          ),
        );
        final now = DateTime.now().toUtc();

        Future<void> create({
          required double quantity,
          required DateTime preparationAt,
          required DateTime expiresAt,
        }) async {
          await endpoints.foodDonation.createDonation(
            donor,
            foodName: 'Rice',
            description: null,
            category: FoodCategory.rice,
            foodType: FoodType.vegetarian,
            quantity: quantity,
            quantityUnit: FoodQuantityUnit.meals,
            peopleServed: null,
            preparationAt: preparationAt,
            expiresAt: expiresAt,
            pickupAddress: '12 Market Street',
            pickupInstructions: null,
            safetyDeclarationAccepted: true,
          );
        }

        await expectLater(
          create(
            quantity: 0,
            preparationAt: now,
            expiresAt: now.add(const Duration(hours: 2)),
          ),
          throwsA(isA<FoodDonationValidationException>()),
        );
        await expectLater(
          create(
            quantity: 2.5,
            preparationAt: now,
            expiresAt: now.add(const Duration(hours: 2)),
          ),
          throwsA(isA<FoodDonationValidationException>()),
        );
        await expectLater(
          create(
            quantity: 2,
            preparationAt: now,
            expiresAt: now,
          ),
          throwsA(isA<FoodDonationValidationException>()),
        );
        await expectLater(
          create(
            quantity: 2,
            preparationAt: now.subtract(const Duration(hours: 3)),
            expiresAt: now.subtract(const Duration(hours: 1)),
          ),
          throwsA(isA<FoodDonationValidationException>()),
        );
        expect(await endpoints.foodDonation.getMyDonations(donor), isEmpty);
      },
    );

    test(
      'when an expired donation is retrieved then it is marked expired',
      () async {
        final session = sessionBuilder.build();
        final donorId = await _createAuthUser(session, 'expired@example.test');
        await _createFoodBridgeProfile(
          session,
          donorId,
          FoodBridgeAccountRole.donor,
          FoodBridgeOrganizationType.restaurant,
        );
        final donor = sessionBuilder.copyWith(
          authentication: AuthenticationOverride.authenticationInfo(
            donorId.toString(),
            {Scope('user')},
          ),
        );
        final now = DateTime.now().toUtc();
        final donation = await endpoints.foodDonation.createDonation(
          donor,
          foodName: 'Expired soup',
          description: null,
          category: FoodCategory.meals,
          foodType: FoodType.vegetarian,
          quantity: 4,
          quantityUnit: FoodQuantityUnit.meals,
          peopleServed: null,
          preparationAt: now.subtract(const Duration(hours: 4)),
          expiresAt: now.add(const Duration(hours: 2)),
          pickupAddress: '12 Market Street',
          pickupInstructions: null,
          safetyDeclarationAccepted: true,
        );
        await FoodDonation.db.updateRow(
          session,
          donation.copyWith(
            expiresAt: DateTime.now().toUtc().subtract(
              const Duration(minutes: 1),
            ),
          ),
        );

        final retrieved = await endpoints.foodDonation.getMyDonations(donor);
        expect(retrieved.single.status, FoodDonationStatus.expired);
        expect(
          (await endpoints.foodDonation.getMyDonation(
            donor,
            donation.id!,
          )).status,
          FoodDonationStatus.expired,
        );
      },
    );

    test(
      'when a wedding donor is pending approval then donation publishing is blocked',
      () async {
        final session = sessionBuilder.build();
        final donorId = await _createAuthUser(session, 'hall@example.test');
        final profile = await _createFoodBridgeProfile(
          session,
          donorId,
          FoodBridgeAccountRole.donor,
          FoodBridgeOrganizationType.weddingFunctionHall,
        );
        final donor = sessionBuilder.copyWith(
          authentication: AuthenticationOverride.authenticationInfo(
            donorId.toString(),
            {Scope('user')},
          ),
        );
        final now = DateTime.now().toUtc();

        await expectLater(
          endpoints.foodDonation.createDonation(
            donor,
            foodName: 'Wedding dinner',
            description: null,
            category: FoodCategory.meals,
            foodType: FoodType.vegetarian,
            quantity: 80,
            quantityUnit: FoodQuantityUnit.meals,
            peopleServed: 80,
            preparationAt: now,
            expiresAt: now.add(const Duration(hours: 4)),
            pickupAddress: '12 Market Street',
            pickupInstructions: null,
            safetyDeclarationAccepted: true,
          ),
          throwsA(isA<FoodDonationValidationException>()),
        );

        final adminId = await _createAuthUser(session, 'admin@example.test');
        final admin = sessionBuilder.copyWith(
          authentication: AuthenticationOverride.authenticationInfo(
            adminId.toString(),
            {Scope.admin},
          ),
        );
        final reviewQueue = await endpoints.ngoVerification.pendingReviews(
          admin,
        );
        expect(reviewQueue, hasLength(1));
        expect(
          reviewQueue.single.organizationType,
          FoodBridgeOrganizationType.weddingFunctionHall,
        );
        await endpoints.ngoVerification.setProfileStatus(
          admin,
          profileId: profile.id!,
          status: NgoVerificationStatus.approved,
        );

        final published = await endpoints.foodDonation.createDonation(
          donor,
          foodName: 'Wedding dinner',
          description: null,
          category: FoodCategory.meals,
          foodType: FoodType.vegetarian,
          quantity: 80,
          quantityUnit: FoodQuantityUnit.meals,
          peopleServed: 80,
          preparationAt: now,
          expiresAt: now.add(const Duration(hours: 4)),
          pickupAddress: '12 Market Street',
          pickupInstructions: null,
          safetyDeclarationAccepted: true,
        );
        expect(published.status, FoodDonationStatus.available);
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

Future<FoodBridgeProfile> _createFoodBridgeProfile(
  Session session,
  UuidValue authUserId,
  FoodBridgeAccountRole accountRole,
  FoodBridgeOrganizationType organizationType,
) async {
  final requiresApproval =
      (accountRole == FoodBridgeAccountRole.recipient &&
          organizationType == FoodBridgeOrganizationType.ngo) ||
      (accountRole == FoodBridgeAccountRole.donor &&
          organizationType == FoodBridgeOrganizationType.weddingFunctionHall);
  return FoodBridgeProfile.db.insertRow(
    session,
    FoodBridgeProfile(
      authUserId: authUserId,
      fullName: 'Community Member',
      email: 'member-${authUserId.toString()}.example.test',
      phoneNumber: '+1 555 123 4567',
      accountRole: accountRole,
      organizationName: 'Community Organization',
      organizationType: organizationType,
      address: '12 Market Street',
      city: 'Springfield',
      state: 'CA',
      postalCode: '90210',
      ngoVerificationStatus: requiresApproval
          ? NgoVerificationStatus.pending
          : NgoVerificationStatus.notApplicable,
    ),
  );
}
