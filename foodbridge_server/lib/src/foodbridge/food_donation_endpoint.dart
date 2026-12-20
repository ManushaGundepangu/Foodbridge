import 'dart:math';

import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';

import '../generated/protocol.dart';
import 'foodbridge_organization_verification.dart';
import 'foodbridge_quantity.dart';

class FoodDonationEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  Future<FoodDonation> createDonation(
    Session session, {
    required String foodName,
    required String? description,
    required FoodCategory category,
    required FoodType foodType,
    required double quantity,
    required FoodQuantityUnit quantityUnit,
    required int? peopleServed,
    required DateTime preparationAt,
    required DateTime expiresAt,
    required String pickupAddress,
    required String? pickupInstructions,
    required bool safetyDeclarationAccepted,
  }) async {
    return session.db.transaction((transaction) async {
      final donor = await _requireDonor(
        session,
        transaction,
        requireOrganizationApproval: true,
      );
      final values = _validateDonation(
        foodName: foodName,
        description: description,
        category: category,
        foodType: foodType,
        quantity: quantity,
        quantityUnit: quantityUnit,
        peopleServed: peopleServed,
        preparationAt: preparationAt,
        expiresAt: expiresAt,
        pickupAddress: pickupAddress,
        pickupInstructions: pickupInstructions,
        safetyDeclarationAccepted: safetyDeclarationAccepted,
      );
      final now = DateTime.now().toUtc();

      return FoodDonation.db.insertRow(
        session,
        FoodDonation(
          donorProfileId: donor.id!,
          foodName: values.foodName,
          description: values.description,
          category: values.category,
          foodType: values.foodType,
          quantity: values.quantity,
          remainingQuantity: values.quantity,
          quantityUnit: values.quantityUnit,
          peopleServed: values.peopleServed,
          preparationAt: values.preparationAt,
          expiresAt: values.expiresAt,
          pickupAddress: values.pickupAddress,
          pickupInstructions: values.pickupInstructions,
          safetyDeclarationAccepted: true,
          status: FoodDonationStatus.available,
          createdAt: now,
          updatedAt: now,
        ),
        transaction: transaction,
      );
    });
  }

  Future<List<FoodDonation>> getMyDonations(Session session) async {
    return session.db.transaction((transaction) async {
      final donor = await _requireDonor(
        session,
        transaction,
        requireOrganizationApproval: false,
      );
      final donations = await FoodDonation.db.find(
        session,
        where: (donation) => donation.donorProfileId.equals(donor.id!),
        transaction: transaction,
      );
      final now = DateTime.now().toUtc();
      final currentDonations = <FoodDonation>[];

      for (final donation in donations) {
        currentDonations.add(
          await _refreshExpiry(session, donation, transaction, now),
        );
      }
      currentDonations.sort(
        (first, second) => second.createdAt.compareTo(first.createdAt),
      );
      return currentDonations;
    });
  }

  Future<FoodDonation> getMyDonation(
    Session session,
    int donationId,
  ) async {
    return session.db.transaction((transaction) async {
      final donor = await _requireDonor(
        session,
        transaction,
        requireOrganizationApproval: false,
      );
      final donation = await _findOwnedDonation(
        session,
        donationId,
        donor.id!,
        transaction,
      );
      return _refreshExpiry(
        session,
        donation,
        transaction,
        DateTime.now().toUtc(),
      );
    });
  }

  Future<FoodDonation> updateDonation(
    Session session, {
    required int donationId,
    required String foodName,
    required String? description,
    required FoodCategory category,
    required FoodType foodType,
    required double quantity,
    required FoodQuantityUnit quantityUnit,
    required int? peopleServed,
    required DateTime preparationAt,
    required DateTime expiresAt,
    required String pickupAddress,
    required String? pickupInstructions,
    required bool safetyDeclarationAccepted,
  }) async {
    return session.db.transaction((transaction) async {
      final donor = await _requireDonor(
        session,
        transaction,
        requireOrganizationApproval: true,
      );
      final existing = await _findOwnedDonation(
        session,
        donationId,
        donor.id!,
        transaction,
        lockMode: LockMode.forUpdate,
      );
      _requireAvailable(existing);
      if (existing.remainingQuantity < existing.quantity) {
        throw FoodDonationValidationException(
          message:
              'A donation cannot be edited after a request has been approved.',
        );
      }
      final values = _validateDonation(
        foodName: foodName,
        description: description,
        category: category,
        foodType: foodType,
        quantity: quantity,
        quantityUnit: quantityUnit,
        peopleServed: peopleServed,
        preparationAt: preparationAt,
        expiresAt: expiresAt,
        pickupAddress: pickupAddress,
        pickupInstructions: pickupInstructions,
        safetyDeclarationAccepted: safetyDeclarationAccepted,
      );

      return FoodDonation.db.updateRow(
        session,
        existing.copyWith(
          foodName: values.foodName,
          description: values.description,
          category: values.category,
          foodType: values.foodType,
          quantity: values.quantity,
          remainingQuantity: values.quantity,
          quantityUnit: values.quantityUnit,
          peopleServed: values.peopleServed,
          preparationAt: values.preparationAt,
          expiresAt: values.expiresAt,
          pickupAddress: values.pickupAddress,
          pickupInstructions: values.pickupInstructions,
          safetyDeclarationAccepted: true,
          updatedAt: DateTime.now().toUtc(),
        ),
        transaction: transaction,
      );
    });
  }

  Future<FoodDonation> cancelDonation(
    Session session,
    int donationId,
  ) async {
    return session.db.transaction((transaction) async {
      final donor = await _requireDonor(
        session,
        transaction,
        requireOrganizationApproval: false,
      );
      final donation = await _findOwnedDonation(
        session,
        donationId,
        donor.id!,
        transaction,
        lockMode: LockMode.forUpdate,
      );
      final now = DateTime.now().toUtc();
      if (donation.status == FoodDonationStatus.available &&
          !donation.expiresAt.isAfter(now)) {
        return FoodDonation.db.updateRow(
          session,
          donation.copyWith(
            status: FoodDonationStatus.expired,
            updatedAt: now,
          ),
          transaction: transaction,
        );
      }
      _requireAvailable(donation);
      if (donation.remainingQuantity < donation.quantity) {
        throw FoodDonationValidationException(
          message:
              'A donation cannot be cancelled after a request has been approved.',
        );
      }

      return FoodDonation.db.updateRow(
        session,
        donation.copyWith(
          status: FoodDonationStatus.cancelled,
          updatedAt: now,
        ),
        transaction: transaction,
      );
    });
  }

  Future<List<FoodDonationRequestView>> getIncomingRequests(
    Session session,
  ) async {
    return session.db.transaction((transaction) async {
      final donor = await _requireDonor(
        session,
        transaction,
        requireOrganizationApproval: false,
      );
      final donations = await FoodDonation.db.find(
        session,
        where: (donation) => donation.donorProfileId.equals(donor.id!),
        transaction: transaction,
      );
      final donationIds = donations
          .map((donation) => donation.id)
          .whereType<int>()
          .toSet();
      if (donationIds.isEmpty) return <FoodDonationRequestView>[];

      final requests = await RecipientFoodRequest.db.find(
        session,
        where: (request) => request.donationId.inSet(donationIds),
        orderBy: (request) => request.createdAt.desc(),
        limit: 100,
        transaction: transaction,
      );
      final views = <FoodDonationRequestView>[];
      for (final request in requests) {
        final donation = await FoodDonation.db.findById(
          session,
          request.donationId,
          transaction: transaction,
        );
        final recipientId = request.recipientProfileId;
        final recipient = recipientId == null
            ? null
            : await FoodBridgeProfile.db.findById(
                session,
                recipientId,
                transaction: transaction,
              );
        if (donation == null || recipient == null || request.id == null) {
          throw FoodDonationValidationException(
            message: 'A food request is missing its donation or recipient.',
          );
        }
        views.add(
          FoodDonationRequestView(
            requestId: request.id!,
            donationId: donation.id!,
            donationName: donation.foodName,
            recipientName: recipient.fullName,
            recipientOrganizationName: recipient.organizationName,
            recipientOrganizationType: recipient.organizationType,
            requestedQuantity: request.requestedQuantity,
            quantityUnit: request.quantityUnit,
            message: request.message,
            status: request.status,
            createdAt: request.createdAt,
            updatedAt: request.updatedAt,
            assignedVolunteerProfileId: request.assignedVolunteerProfileId,
            assignedVolunteerName: await _assignedVolunteerName(
              session,
              request,
              transaction,
            ),
          ),
        );
      }
      return views;
    });
  }

  Future<List<FoodBridgeVolunteerView>> getAvailableVolunteers(
    Session session,
  ) async {
    return session.db.transaction((transaction) async {
      await _requireDonor(
        session,
        transaction,
        requireOrganizationApproval: false,
      );
      final volunteers = await FoodBridgeProfile.db.find(
        session,
        where: (profile) =>
            profile.accountRole.equals(FoodBridgeAccountRole.volunteer),
        orderBy: (profile) => profile.fullName,
        limit: 100,
        transaction: transaction,
      );
      return volunteers
          .where((profile) => profile.id != null)
          .map(
            (profile) => FoodBridgeVolunteerView(
              profileId: profile.id!,
              fullName: profile.fullName,
            ),
          )
          .toList();
    });
  }

  Future<RecipientFoodRequest> assignVolunteer(
    Session session, {
    required int requestId,
    required int volunteerProfileId,
  }) async {
    return session.db.transaction((transaction) async {
      final donor = await _requireDonor(
        session,
        transaction,
        requireOrganizationApproval: false,
      );
      final request = await _findOwnedRequest(
        session,
        requestId,
        donor.id!,
        transaction,
      );
      if (request.status != RecipientFoodRequestStatus.approved &&
          request.status != RecipientFoodRequestStatus.pickedUp) {
        throw FoodDonationValidationException(
          message: 'A volunteer can only be assigned to an approved request.',
        );
      }

      final volunteer = await FoodBridgeProfile.db.findFirstRow(
        session,
        where: (profile) =>
            profile.id.equals(volunteerProfileId) &
            profile.accountRole.equals(FoodBridgeAccountRole.volunteer),
        transaction: transaction,
      );
      if (volunteer == null) {
        throw FoodDonationValidationException(
          message: 'That volunteer could not be found.',
        );
      }

      return RecipientFoodRequest.db.updateRow(
        session,
        request.copyWith(
          assignedVolunteerProfileId: volunteerProfileId,
          deliveryOtpAttempts: 0,
          updatedAt: DateTime.now().toUtc(),
        ),
        transaction: transaction,
      );
    });
  }

  Future<RecipientFoodRequest> approveRequest(
    Session session,
    int requestId,
  ) async {
    final approval = await session.db.transaction((transaction) async {
      final donor = await _requireDonor(
        session,
        transaction,
        requireOrganizationApproval: false,
      );
      final request = await _findOwnedRequest(
        session,
        requestId,
        donor.id!,
        transaction,
      );
      if (request.status != RecipientFoodRequestStatus.pending) {
        throw FoodDonationValidationException(
          message: 'Only pending requests can be approved.',
        );
      }
      final donation = await _findOwnedDonation(
        session,
        request.donationId,
        donor.id!,
        transaction,
        lockMode: LockMode.forUpdate,
      );
      _requireAvailable(donation);
      if (request.quantityUnit != donation.quantityUnit ||
          request.requestedQuantity > donation.remainingQuantity) {
        throw FoodDonationValidationException(
          message:
              'There is not enough available food left to approve this request.',
        );
      }
      final recipientProfileId = request.recipientProfileId;
      final recipient = recipientProfileId == null
          ? null
          : await FoodBridgeProfile.db.findById(
              session,
              recipientProfileId,
              transaction: transaction,
            );
      if (recipient?.authUserId == null || request.id == null) {
        throw FoodDonationValidationException(
          message: 'The recipient for this request could not be found.',
        );
      }

      final remainingQuantity = remainingFoodQuantity(
        donation.remainingQuantity,
        request.requestedQuantity,
      );
      final now = DateTime.now().toUtc();
      final deliveryOtp = await _generateUniqueDeliveryOtp(
        session,
        transaction,
      );
      await FoodDonation.db.updateRow(
        session,
        donation.copyWith(
          remainingQuantity: remainingQuantity,
          status: remainingQuantity == 0
              ? FoodDonationStatus.reserved
              : FoodDonationStatus.available,
          updatedAt: now,
        ),
        transaction: transaction,
      );
      final approvedRequest = await RecipientFoodRequest.db.updateRow(
        session,
        request.copyWith(
          status: RecipientFoodRequestStatus.approved,
          pendingRequestKey: null,
          deliveryOtp: deliveryOtp,
          deliveryOtpAttempts: 0,
          updatedAt: now,
        ),
        transaction: transaction,
      );
      return (
        request: approvedRequest,
        recipientAuthUserId: recipient!.authUserId!.toString(),
        donationName: donation.foodName,
      );
    });
    await session.messages.postMessage(
      _deliveryNotificationChannel(approval.recipientAuthUserId),
      FoodBridgeDeliveryNotification(
        title: 'Request approved',
        message:
            '${approval.donationName} was approved. Open My requests to see your delivery code.',
        requestId: approval.request.id!,
      ),
    );
    return approval.request;
  }

  Future<RecipientFoodRequest> rejectRequest(
    Session session,
    int requestId,
  ) async {
    return session.db.transaction((transaction) async {
      final donor = await _requireDonor(
        session,
        transaction,
        requireOrganizationApproval: false,
      );
      final request = await _findOwnedRequest(
        session,
        requestId,
        donor.id!,
        transaction,
      );
      if (request.status != RecipientFoodRequestStatus.pending) {
        throw FoodDonationValidationException(
          message: 'Only pending requests can be rejected.',
        );
      }
      return RecipientFoodRequest.db.updateRow(
        session,
        request.copyWith(
          status: RecipientFoodRequestStatus.rejected,
          pendingRequestKey: null,
          updatedAt: DateTime.now().toUtc(),
        ),
        transaction: transaction,
      );
    });
  }

  Future<RecipientFoodRequest> markRequestPickedUp(
    Session session,
    int requestId,
  ) {
    return _setRequestFulfilmentStatus(
      session,
      requestId,
      expectedStatus: RecipientFoodRequestStatus.approved,
      nextStatus: RecipientFoodRequestStatus.pickedUp,
      errorMessage: 'Only approved requests can be marked picked up.',
      requireUnexpired: true,
    );
  }

  Future<RecipientFoodRequest> markRequestDelivered(
    Session session,
    int requestId,
  ) async {
    throw FoodDonationValidationException(
      message:
          'Delivery must be confirmed by the assigned volunteer using OTP.',
    );
  }

  Future<List<VolunteerDeliveryRequestView>> getMyAssignedDeliveryRequests(
    Session session,
  ) async {
    return session.db.transaction((transaction) async {
      final volunteer = await _requireVolunteer(session, transaction);
      final requests = await RecipientFoodRequest.db.find(
        session,
        where: (request) =>
            request.assignedVolunteerProfileId.equals(volunteer.id!) &
            (request.status.equals(RecipientFoodRequestStatus.approved) |
                request.status.equals(RecipientFoodRequestStatus.pickedUp) |
                request.status.equals(RecipientFoodRequestStatus.delivered)),
        orderBy: (request) => request.updatedAt.desc(),
        transaction: transaction,
      );
      final views = <VolunteerDeliveryRequestView>[];
      for (final request in requests) {
        final donation = await FoodDonation.db.findById(
          session,
          request.donationId,
          transaction: transaction,
        );
        final recipientId = request.recipientProfileId;
        final recipient = recipientId == null
            ? null
            : await FoodBridgeProfile.db.findById(
                session,
                recipientId,
                transaction: transaction,
              );
        if (donation == null || recipient == null || request.id == null) {
          throw FoodDonationValidationException(
            message:
                'An assigned delivery is missing its donation or recipient.',
          );
        }
        views.add(
          VolunteerDeliveryRequestView(
            requestId: request.id!,
            donationName: donation.foodName,
            description: donation.description,
            category: donation.category,
            foodType: donation.foodType,
            requestedQuantity: request.requestedQuantity,
            quantityUnit: request.quantityUnit,
            pickupAddress: donation.pickupAddress,
            pickupInstructions: donation.pickupInstructions,
            recipientName: recipient.fullName,
            recipientPhoneNumber: recipient.phoneNumber,
            deliveryAddress:
                '${recipient.address}, ${recipient.city}, ${recipient.state} ${recipient.postalCode}',
            status: request.status,
          ),
        );
      }
      return views;
    });
  }

  Future<bool> confirmRequestDelivery(
    Session session, {
    required int requestId,
    required String otp,
  }) async {
    final result = await session.db.transaction((transaction) async {
      final volunteer = await _requireVolunteer(session, transaction);
      final request = await RecipientFoodRequest.db.findById(
        session,
        requestId,
        lockMode: LockMode.forUpdate,
        transaction: transaction,
      );
      if (request == null ||
          request.assignedVolunteerProfileId != volunteer.id) {
        throw FoodDonationValidationException(
          message: 'This delivery is not assigned to your volunteer account.',
        );
      }
      if (request.status != RecipientFoodRequestStatus.pickedUp ||
          request.deliveryOtp == null) {
        throw FoodDonationValidationException(
          message: 'This delivery is not awaiting OTP confirmation.',
        );
      }
      final otpAttempts = request.deliveryOtpAttempts ?? 0;
      if (otpAttempts >= 5) {
        return const _DeliveryConfirmation(confirmed: false);
      }
      if (otp.trim() != request.deliveryOtp) {
        await RecipientFoodRequest.db.updateRow(
          session,
          request.copyWith(
            deliveryOtpAttempts: otpAttempts + 1,
            updatedAt: DateTime.now().toUtc(),
          ),
          transaction: transaction,
        );
        return const _DeliveryConfirmation(confirmed: false);
      }

      final donation = await FoodDonation.db.findById(
        session,
        request.donationId,
        lockMode: LockMode.forUpdate,
        transaction: transaction,
      );
      if (donation == null) {
        throw FoodDonationValidationException(
          message: 'The donation for this delivery could not be found.',
        );
      }
      final donorProfileId = donation.donorProfileId;
      final recipientProfileId = request.recipientProfileId;
      if (donorProfileId == null || recipientProfileId == null) {
        throw FoodDonationValidationException(
          message: 'Delivery notification recipients could not be found.',
        );
      }
      final donorProfile = await FoodBridgeProfile.db.findById(
        session,
        donorProfileId,
        transaction: transaction,
      );
      final recipientProfile = await FoodBridgeProfile.db.findById(
        session,
        recipientProfileId,
        transaction: transaction,
      );
      if (donorProfile?.authUserId == null ||
          recipientProfile?.authUserId == null) {
        throw FoodDonationValidationException(
          message: 'Delivery notification recipients could not be found.',
        );
      }
      final now = DateTime.now().toUtc();
      await RecipientFoodRequest.db.updateRow(
        session,
        request.copyWith(
          status: RecipientFoodRequestStatus.delivered,
          deliveryOtp: null,
          deliveryOtpAttempts: 0,
          updatedAt: now,
        ),
        transaction: transaction,
      );
      final requests = await RecipientFoodRequest.db.find(
        session,
        where: (item) => item.donationId.equals(donation.id!),
        transaction: transaction,
      );
      final allocatedRequests = requests
          .where(
            (item) =>
                item.status == RecipientFoodRequestStatus.approved ||
                item.status == RecipientFoodRequestStatus.pickedUp ||
                item.status == RecipientFoodRequestStatus.delivered,
          )
          .toList();
      final donationStatus = _aggregateDonationStatus(
        donation.remainingQuantity,
        allocatedRequests,
      );
      if (donation.status != donationStatus) {
        await FoodDonation.db.updateRow(
          session,
          donation.copyWith(status: donationStatus, updatedAt: now),
          transaction: transaction,
        );
      }
      return _DeliveryConfirmation(
        confirmed: true,
        donorAuthUserId: donorProfile!.authUserId!.toString(),
        recipientAuthUserId: recipientProfile!.authUserId!.toString(),
        donationName: donation.foodName,
      );
    });
    if (!result.confirmed) return false;

    await session.messages.postMessage(
      _deliveryNotificationChannel(result.donorAuthUserId!),
      FoodBridgeDeliveryNotification(
        title: 'Food delivered',
        message: '${result.donationName} was delivered successfully.',
        requestId: requestId,
      ),
    );
    await session.messages.postMessage(
      _deliveryNotificationChannel(result.recipientAuthUserId!),
      FoodBridgeDeliveryNotification(
        title: 'Delivery confirmed',
        message: 'Your delivery of ${result.donationName} is confirmed.',
        requestId: requestId,
      ),
    );
    return true;
  }

  Stream<FoodBridgeDeliveryNotification> listenForMyDeliveryNotifications(
    Session session,
  ) async* {
    yield* session.messages.createStream<FoodBridgeDeliveryNotification>(
      _deliveryNotificationChannel(
        session.authenticated!.authUserId.toString(),
      ),
    );
  }

  Future<RecipientFoodRequest> _setRequestFulfilmentStatus(
    Session session,
    int requestId, {
    required RecipientFoodRequestStatus expectedStatus,
    required RecipientFoodRequestStatus nextStatus,
    required String errorMessage,
    bool requireUnexpired = false,
  }) async {
    return session.db.transaction((transaction) async {
      final donor = await _requireDonor(
        session,
        transaction,
        requireOrganizationApproval: false,
      );
      final request = await _findOwnedRequest(
        session,
        requestId,
        donor.id!,
        transaction,
      );
      if (request.status != expectedStatus) {
        throw FoodDonationValidationException(message: errorMessage);
      }
      final donation = await _findOwnedDonation(
        session,
        request.donationId,
        donor.id!,
        transaction,
        lockMode: LockMode.forUpdate,
      );
      if (requireUnexpired &&
          !donation.expiresAt.isAfter(DateTime.now().toUtc())) {
        throw FoodDonationValidationException(
          message: 'Expired food cannot be marked picked up.',
        );
      }

      final now = DateTime.now().toUtc();
      final updatedRequest = await RecipientFoodRequest.db.updateRow(
        session,
        request.copyWith(
          status: nextStatus,
          updatedAt: now,
        ),
        transaction: transaction,
      );
      final requests = await RecipientFoodRequest.db.find(
        session,
        where: (request) => request.donationId.equals(donation.id!),
        transaction: transaction,
      );
      final allocatedRequests = requests
          .where(
            (request) =>
                request.status == RecipientFoodRequestStatus.approved ||
                request.status == RecipientFoodRequestStatus.pickedUp ||
                request.status == RecipientFoodRequestStatus.delivered,
          )
          .toList();
      final donationStatus = _aggregateDonationStatus(
        donation.remainingQuantity,
        allocatedRequests,
      );
      if (donation.status != donationStatus) {
        await FoodDonation.db.updateRow(
          session,
          donation.copyWith(status: donationStatus, updatedAt: now),
          transaction: transaction,
        );
      }
      return updatedRequest;
    });
  }

  FoodDonationStatus _aggregateDonationStatus(
    double remainingQuantity,
    List<RecipientFoodRequest> allocatedRequests,
  ) {
    if (remainingQuantity > 0) return FoodDonationStatus.available;
    if (allocatedRequests.isNotEmpty &&
        allocatedRequests.every(
          (request) => request.status == RecipientFoodRequestStatus.delivered,
        )) {
      return FoodDonationStatus.delivered;
    }
    if (allocatedRequests.isNotEmpty &&
        allocatedRequests.every(
          (request) =>
              request.status == RecipientFoodRequestStatus.pickedUp ||
              request.status == RecipientFoodRequestStatus.delivered,
        )) {
      return FoodDonationStatus.pickedUp;
    }
    return FoodDonationStatus.reserved;
  }

  Future<FoodBridgeProfile> _requireDonor(
    Session session,
    Transaction transaction, {
    required bool requireOrganizationApproval,
  }) async {
    final authUserId = session.authenticated!.authUserId;
    final profile = await FoodBridgeProfile.db.findFirstRow(
      session,
      where: (profile) => profile.authUserId.equals(authUserId),
      transaction: transaction,
    );
    if (profile == null || profile.accountRole != FoodBridgeAccountRole.donor) {
      throw FoodDonationValidationException(
        message:
            'Only donor accounts with a FoodBridge profile can manage donations.',
      );
    }

    if (profile.id == null) {
      throw FoodDonationValidationException(
        message: 'Your donor profile is not ready to manage donations.',
      );
    }

    if (requireOrganizationApproval &&
        requiresOrganizationVerification(
          profile.accountRole,
          profile.organizationType,
        ) &&
        profile.ngoVerificationStatus != NgoVerificationStatus.approved) {
      throw FoodDonationValidationException(
        message:
            'Your wedding or function-hall organization must be approved before publishing donations.',
      );
    }

    return profile;
  }

  Future<FoodBridgeProfile> _requireVolunteer(
    Session session,
    Transaction transaction,
  ) async {
    final profile = await FoodBridgeProfile.db.findFirstRow(
      session,
      where: (profile) =>
          profile.authUserId.equals(session.authenticated!.authUserId),
      transaction: transaction,
    );
    if (profile == null ||
        profile.id == null ||
        profile.accountRole != FoodBridgeAccountRole.volunteer) {
      throw FoodDonationValidationException(
        message: 'Only volunteer accounts can manage assigned deliveries.',
      );
    }
    return profile;
  }

  Future<String?> _assignedVolunteerName(
    Session session,
    RecipientFoodRequest request,
    Transaction transaction,
  ) async {
    final volunteerId = request.assignedVolunteerProfileId;
    if (volunteerId == null) return null;
    final volunteer = await FoodBridgeProfile.db.findById(
      session,
      volunteerId,
      transaction: transaction,
    );
    return volunteer?.fullName;
  }

  Future<String> _generateUniqueDeliveryOtp(
    Session session,
    Transaction transaction,
  ) async {
    final random = Random.secure();
    for (var attempt = 0; attempt < 20; attempt++) {
      final code = random.nextInt(1000000).toString().padLeft(6, '0');
      final existing = await RecipientFoodRequest.db.findFirstRow(
        session,
        where: (request) => request.deliveryOtp.equals(code),
        transaction: transaction,
      );
      if (existing == null) return code;
    }
    throw FoodDonationValidationException(
      message: 'A unique delivery code could not be generated. Try again.',
    );
  }

  String _deliveryNotificationChannel(String authUserId) =>
      'foodbridge_delivery_updates_$authUserId';

  Future<FoodDonation> _findOwnedDonation(
    Session session,
    int donationId,
    int donorProfileId,
    Transaction transaction, {
    LockMode? lockMode,
  }) async {
    final donation = await FoodDonation.db.findFirstRow(
      session,
      where: (donation) =>
          donation.id.equals(donationId) &
          donation.donorProfileId.equals(donorProfileId),
      lockMode: lockMode,
      transaction: transaction,
    );
    if (donation == null) {
      throw FoodDonationValidationException(
        message: 'That donation was not found in your account.',
      );
    }
    return donation;
  }

  Future<RecipientFoodRequest> _findOwnedRequest(
    Session session,
    int requestId,
    int donorProfileId,
    Transaction transaction,
  ) async {
    final request = await RecipientFoodRequest.db.findById(
      session,
      requestId,
      lockMode: LockMode.forUpdate,
      transaction: transaction,
    );
    if (request == null) {
      throw FoodDonationValidationException(
        message: 'That request could not be found.',
      );
    }

    final donation = await FoodDonation.db.findFirstRow(
      session,
      where: (donation) =>
          donation.id.equals(request.donationId) &
          donation.donorProfileId.equals(donorProfileId),
      transaction: transaction,
    );
    if (donation == null) {
      throw FoodDonationValidationException(
        message: 'That request does not belong to one of your donations.',
      );
    }
    return request;
  }

  Future<FoodDonation> _refreshExpiry(
    Session session,
    FoodDonation donation,
    Transaction transaction,
    DateTime now,
  ) {
    if (donation.status == FoodDonationStatus.available &&
        !donation.expiresAt.isAfter(now)) {
      return FoodDonation.db.updateRow(
        session,
        donation.copyWith(
          status: FoodDonationStatus.expired,
          updatedAt: now,
        ),
        transaction: transaction,
      );
    }
    return Future.value(donation);
  }

  void _requireAvailable(FoodDonation donation) {
    if (donation.status != FoodDonationStatus.available) {
      throw FoodDonationValidationException(
        message: 'Only available donations can be edited or cancelled.',
      );
    }
    if (!donation.expiresAt.isAfter(DateTime.now().toUtc())) {
      throw FoodDonationValidationException(
        message: 'This donation has expired and cannot be changed.',
      );
    }
  }

  _ValidatedDonation _validateDonation({
    required String foodName,
    required String? description,
    required FoodCategory category,
    required FoodType foodType,
    required double quantity,
    required FoodQuantityUnit quantityUnit,
    required int? peopleServed,
    required DateTime preparationAt,
    required DateTime expiresAt,
    required String pickupAddress,
    required String? pickupInstructions,
    required bool safetyDeclarationAccepted,
  }) {
    final normalizedFoodName = _requiredText(foodName, 'Food name', 120);
    final normalizedDescription = _optionalText(
      description,
      'Food description',
      2000,
    );
    final normalizedPickupAddress = _requiredText(
      pickupAddress,
      'Pickup address',
      300,
    );
    final normalizedPickupInstructions = _optionalText(
      pickupInstructions,
      'Pickup instructions',
      1000,
    );
    if (!quantity.isFinite || quantity <= 0) {
      throw FoodDonationValidationException(
        message: 'Quantity must be a positive number.',
      );
    }
    if (quantityUnit != FoodQuantityUnit.kilograms &&
        quantity != quantity.truncateToDouble()) {
      throw FoodDonationValidationException(
        message: 'Meals and packets must be entered as whole numbers.',
      );
    }
    final normalizedQuantity = normalizeFoodQuantity(quantity);
    if (normalizedQuantity <= 0) {
      throw FoodDonationValidationException(
        message: 'Quantity must be at least 0.000001.',
      );
    }
    if (peopleServed != null && peopleServed <= 0) {
      throw FoodDonationValidationException(
        message: 'People served must be a positive whole number.',
      );
    }
    if (!safetyDeclarationAccepted) {
      throw FoodDonationValidationException(
        message: 'Confirm the food safety declaration before publishing.',
      );
    }

    final normalizedPreparationAt = preparationAt.toUtc();
    final normalizedExpiresAt = expiresAt.toUtc();
    if (!normalizedExpiresAt.isAfter(normalizedPreparationAt)) {
      throw FoodDonationValidationException(
        message: 'The safe-to-consume time must be after preparation.',
      );
    }
    if (!normalizedExpiresAt.isAfter(DateTime.now().toUtc())) {
      throw FoodDonationValidationException(
        message: 'Expired donations cannot be published.',
      );
    }

    return _ValidatedDonation(
      foodName: normalizedFoodName,
      description: normalizedDescription,
      category: category,
      foodType: foodType,
      quantity: normalizedQuantity,
      quantityUnit: quantityUnit,
      peopleServed: peopleServed,
      preparationAt: normalizedPreparationAt,
      expiresAt: normalizedExpiresAt,
      pickupAddress: normalizedPickupAddress,
      pickupInstructions: normalizedPickupInstructions,
    );
  }

  String _requiredText(String value, String label, int maxLength) {
    final normalized = value.trim();
    if (normalized.isEmpty || normalized.length > maxLength) {
      throw FoodDonationValidationException(
        message:
            '$label is required and must be at most $maxLength characters.',
      );
    }
    return normalized;
  }

  String? _optionalText(String? value, String label, int maxLength) {
    final normalized = value?.trim();
    if (normalized == null || normalized.isEmpty) return null;
    if (normalized.length > maxLength) {
      throw FoodDonationValidationException(
        message: '$label must be at most $maxLength characters.',
      );
    }
    return normalized;
  }
}

class _ValidatedDonation {
  const _ValidatedDonation({
    required this.foodName,
    required this.description,
    required this.category,
    required this.foodType,
    required this.quantity,
    required this.quantityUnit,
    required this.peopleServed,
    required this.preparationAt,
    required this.expiresAt,
    required this.pickupAddress,
    required this.pickupInstructions,
  });

  final String foodName;
  final String? description;
  final FoodCategory category;
  final FoodType foodType;
  final double quantity;
  final FoodQuantityUnit quantityUnit;
  final int? peopleServed;
  final DateTime preparationAt;
  final DateTime expiresAt;
  final String pickupAddress;
  final String? pickupInstructions;
}

class _DeliveryConfirmation {
  const _DeliveryConfirmation({
    required this.confirmed,
    this.donorAuthUserId,
    this.recipientAuthUserId,
    this.donationName,
  });

  final bool confirmed;
  final String? donorAuthUserId;
  final String? recipientAuthUserId;
  final String? donationName;
}
