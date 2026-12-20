import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';

import '../generated/protocol.dart';
import 'foodbridge_quantity.dart';

class RecipientFoodEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  Future<List<FoodDonationListing>> discoverAvailableDonations(
    Session session, {
    String? search,
    FoodCategory? category,
    FoodType? foodType,
    FoodQuantityUnit? quantityUnit,
    FoodDonationSortOrder sortOrder = FoodDonationSortOrder.newest,
  }) async {
    return session.db.transaction((transaction) async {
      await _requireRecipient(session, transaction);
      final normalizedSearch = search?.trim();
      if (normalizedSearch != null && normalizedSearch.length > 100) {
        throw RecipientFoodValidationException(
          message: 'Search text must be 100 characters or fewer.',
        );
      }

      final now = DateTime.now().toUtc();
      final donations = await FoodDonation.db.find(
        session,
        where: (donation) {
          var condition =
              donation.status.equals(FoodDonationStatus.available) &
              (donation.expiresAt > now);
          if (normalizedSearch != null && normalizedSearch.isNotEmpty) {
            condition =
                condition & donation.foodName.ilike('%$normalizedSearch%');
          }
          if (category != null) {
            condition = condition & donation.category.equals(category);
          }
          if (foodType != null) {
            condition = condition & donation.foodType.equals(foodType);
          }
          if (quantityUnit != null) {
            condition = condition & donation.quantityUnit.equals(quantityUnit);
          }
          return condition;
        },
        orderBy: (donation) => sortOrder == FoodDonationSortOrder.newest
            ? donation.createdAt.desc()
            : donation.expiresAt,
        limit: 100,
        transaction: transaction,
      );

      final listings = <FoodDonationListing>[];
      for (final donation in donations) {
        listings.add(await _toListing(session, donation, transaction));
      }
      return listings;
    });
  }

  Future<FoodDonationListing> getDonationDetails(
    Session session,
    int donationId,
  ) async {
    return session.db.transaction((transaction) async {
      await _requireRecipient(session, transaction);
      final donation = await _findAvailableDonation(
        session,
        donationId,
        transaction,
      );
      return _toListing(session, donation, transaction);
    });
  }

  Future<RecipientFoodRequest> submitRequest(
    Session session, {
    required int donationId,
    required double requestedQuantity,
    required FoodQuantityUnit quantityUnit,
    required String? message,
  }) async {
    return session.db.transaction((transaction) async {
      final recipient = await _requireRecipient(session, transaction);
      final recipientId = recipient.id;
      if (recipientId == null) {
        throw RecipientFoodValidationException(
          message: 'Your recipient profile is not ready to submit requests.',
        );
      }

      final donation = await FoodDonation.db.findById(
        session,
        donationId,
        lockMode: LockMode.forUpdate,
        transaction: transaction,
      );
      if (donation == null) {
        throw RecipientFoodValidationException(
          message: 'This donation could not be found.',
        );
      }
      _requireAvailable(donation);
      if (!requestedQuantity.isFinite || requestedQuantity <= 0) {
        throw RecipientFoodValidationException(
          message: 'Requested quantity must be greater than zero.',
        );
      }
      final normalizedRequestedQuantity = normalizeFoodQuantity(
        requestedQuantity,
      );
      if (normalizedRequestedQuantity <= 0 ||
          normalizedRequestedQuantity > donation.remainingQuantity) {
        throw RecipientFoodValidationException(
          message:
              'Requested quantity must be greater than zero and no more than ${donation.remainingQuantity}.',
        );
      }
      if (quantityUnit != donation.quantityUnit) {
        throw RecipientFoodValidationException(
          message: 'Choose the same quantity unit as the donation.',
        );
      }
      if (quantityUnit != FoodQuantityUnit.kilograms &&
          requestedQuantity != requestedQuantity.truncateToDouble()) {
        throw RecipientFoodValidationException(
          message: 'Meals and packets must be requested as whole numbers.',
        );
      }
      final normalizedMessage = _normalizeMessage(message);

      final existingPendingRequest = await RecipientFoodRequest.db.findFirstRow(
        session,
        where: (request) =>
            request.recipientProfileId.equals(recipientId) &
            request.donationId.equals(donationId) &
            request.status.equals(RecipientFoodRequestStatus.pending),
        transaction: transaction,
      );
      if (existingPendingRequest != null) {
        throw RecipientFoodValidationException(
          message: 'You already have a pending request for this donation.',
        );
      }

      final now = DateTime.now().toUtc();
      return RecipientFoodRequest.db.insertRow(
        session,
        RecipientFoodRequest(
          donationId: donationId,
          recipientProfileId: recipientId,
          requestedQuantity: normalizedRequestedQuantity,
          quantityUnit: quantityUnit,
          message: normalizedMessage,
          status: RecipientFoodRequestStatus.pending,
          pendingRequestKey: '$recipientId:$donationId',
          createdAt: now,
          updatedAt: now,
        ),
        transaction: transaction,
      );
    });
  }

  Future<List<RecipientFoodRequestView>> getMyRequests(
    Session session,
  ) async {
    return session.db.transaction((transaction) async {
      final recipient = await _requireRecipient(session, transaction);
      final recipientId = recipient.id;
      if (recipientId == null) {
        throw RecipientFoodValidationException(
          message: 'Your recipient profile is not ready to view requests.',
        );
      }

      final requests = await RecipientFoodRequest.db.find(
        session,
        where: (request) => request.recipientProfileId.equals(recipientId),
        orderBy: (request) => request.createdAt.desc(),
        transaction: transaction,
      );
      final requestViews = <RecipientFoodRequestView>[];
      for (final request in requests) {
        final donation = await FoodDonation.db.findById(
          session,
          request.donationId,
          transaction: transaction,
        );
        if (donation == null) {
          throw RecipientFoodValidationException(
            message: 'A donation linked to one of your requests is missing.',
          );
        }
        requestViews.add(_toRequestView(request, donation));
      }
      return requestViews;
    });
  }

  Future<RecipientFoodRequest> cancelRequest(
    Session session,
    int requestId,
  ) async {
    return session.db.transaction((transaction) async {
      final recipient = await _requireRecipient(session, transaction);
      final recipientId = recipient.id;
      if (recipientId == null) {
        throw RecipientFoodValidationException(
          message: 'Your recipient profile is not ready to cancel requests.',
        );
      }
      final request = await RecipientFoodRequest.db.findFirstRow(
        session,
        where: (request) =>
            request.id.equals(requestId) &
            request.recipientProfileId.equals(recipientId),
        lockMode: LockMode.forUpdate,
        transaction: transaction,
      );
      if (request == null) {
        throw RecipientFoodValidationException(
          message: 'That request was not found in your account.',
        );
      }
      if (request.status != RecipientFoodRequestStatus.pending) {
        throw RecipientFoodValidationException(
          message: 'Only pending requests can be cancelled.',
        );
      }

      return RecipientFoodRequest.db.updateRow(
        session,
        request.copyWith(
          status: RecipientFoodRequestStatus.cancelled,
          pendingRequestKey: null,
          updatedAt: DateTime.now().toUtc(),
        ),
        transaction: transaction,
      );
    });
  }

  Future<FoodBridgeProfile> _requireRecipient(
    Session session,
    Transaction transaction,
  ) async {
    final authUserId = session.authenticated!.authUserId;
    final profile = await FoodBridgeProfile.db.findFirstRow(
      session,
      where: (profile) => profile.authUserId.equals(authUserId),
      transaction: transaction,
    );
    if (profile == null ||
        profile.accountRole != FoodBridgeAccountRole.recipient) {
      throw RecipientFoodValidationException(
        message:
            'Only recipient accounts with a FoodBridge profile can do this.',
      );
    }
    return profile;
  }

  Future<FoodDonation> _findAvailableDonation(
    Session session,
    int donationId,
    Transaction transaction,
  ) async {
    final donation = await FoodDonation.db.findById(
      session,
      donationId,
      transaction: transaction,
    );
    if (donation == null) {
      throw RecipientFoodValidationException(
        message: 'This donation could not be found.',
      );
    }
    _requireAvailable(donation);
    return donation;
  }

  void _requireAvailable(FoodDonation donation) {
    if (donation.status != FoodDonationStatus.available) {
      throw RecipientFoodValidationException(
        message: 'This donation is no longer available.',
      );
    }
    if (!donation.expiresAt.isAfter(DateTime.now().toUtc())) {
      throw RecipientFoodValidationException(
        message: 'This donation has expired and cannot be requested.',
      );
    }
  }

  Future<FoodDonationListing> _toListing(
    Session session,
    FoodDonation donation,
    Transaction transaction,
  ) async {
    final donorProfileId = donation.donorProfileId;
    if (donorProfileId == null) {
      throw RecipientFoodValidationException(
        message: 'Donor details for this listing are unavailable.',
      );
    }
    final donorProfile = await FoodBridgeProfile.db.findById(
      session,
      donorProfileId,
      transaction: transaction,
    );
    if (donorProfile == null) {
      throw RecipientFoodValidationException(
        message: 'Donor details for this listing are unavailable.',
      );
    }
    return FoodDonationListing(
      donationId: donation.id!,
      foodName: donation.foodName,
      description: donation.description,
      category: donation.category,
      foodType: donation.foodType,
      quantity: donation.remainingQuantity,
      quantityUnit: donation.quantityUnit,
      peopleServed: donation.peopleServed,
      preparationAt: donation.preparationAt,
      expiresAt: donation.expiresAt,
      pickupAddress: donation.pickupAddress,
      pickupInstructions: donation.pickupInstructions,
      donorOrganizationName: donorProfile.organizationName,
      donorOrganizationType: donorProfile.organizationType,
      createdAt: donation.createdAt,
    );
  }

  RecipientFoodRequestView _toRequestView(
    RecipientFoodRequest request,
    FoodDonation donation,
  ) {
    return RecipientFoodRequestView(
      requestId: request.id!,
      donationId: request.donationId,
      donationName: donation.foodName,
      donationExpiresAt: donation.expiresAt,
      requestedQuantity: request.requestedQuantity,
      quantityUnit: request.quantityUnit,
      message: request.message,
      status: request.status,
      createdAt: request.createdAt,
      updatedAt: request.updatedAt,
      donationStatus: donation.status,
      deliveryOtp: request.deliveryOtp,
    );
  }

  String? _normalizeMessage(String? message) {
    final normalized = message?.trim();
    if (normalized == null || normalized.isEmpty) return null;
    if (normalized.length > 1000) {
      throw RecipientFoodValidationException(
        message: 'Your message must be 1000 characters or fewer.',
      );
    }
    return normalized;
  }
}
