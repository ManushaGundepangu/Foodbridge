import 'package:foodbridge_client/foodbridge_client.dart';

abstract interface class RecipientFoodApi {
  Future<List<FoodDonationListing>> discoverAvailableDonations({
    String? search,
    FoodCategory? category,
    FoodType? foodType,
    FoodQuantityUnit? quantityUnit,
    required FoodDonationSortOrder sortOrder,
  });

  Future<FoodDonationListing> getDonationDetails(int donationId);

  Future<RecipientFoodRequest> submitRequest({
    required int donationId,
    required double requestedQuantity,
    required FoodQuantityUnit quantityUnit,
    required String? message,
  });

  Future<List<RecipientFoodRequestView>> getMyRequests();

  Future<RecipientFoodRequest> cancelRequest(int requestId);
}

class ServerpodRecipientFoodApi implements RecipientFoodApi {
  ServerpodRecipientFoodApi(this._client);

  final Client _client;

  @override
  Future<List<FoodDonationListing>> discoverAvailableDonations({
    String? search,
    FoodCategory? category,
    FoodType? foodType,
    FoodQuantityUnit? quantityUnit,
    FoodDonationSortOrder sortOrder = FoodDonationSortOrder.newest,
  }) {
    return _client.recipientFood.discoverAvailableDonations(
      search: search,
      category: category,
      foodType: foodType,
      quantityUnit: quantityUnit,
      sortOrder: sortOrder,
    );
  }

  @override
  Future<FoodDonationListing> getDonationDetails(int donationId) {
    return _client.recipientFood.getDonationDetails(donationId);
  }

  @override
  Future<RecipientFoodRequest> submitRequest({
    required int donationId,
    required double requestedQuantity,
    required FoodQuantityUnit quantityUnit,
    required String? message,
  }) {
    return _client.recipientFood.submitRequest(
      donationId: donationId,
      requestedQuantity: requestedQuantity,
      quantityUnit: quantityUnit,
      message: message,
    );
  }

  @override
  Future<List<RecipientFoodRequestView>> getMyRequests() {
    return _client.recipientFood.getMyRequests();
  }

  @override
  Future<RecipientFoodRequest> cancelRequest(int requestId) {
    return _client.recipientFood.cancelRequest(requestId);
  }
}
