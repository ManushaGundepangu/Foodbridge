import 'package:foodbridge_client/foodbridge_client.dart';

abstract interface class FoodRecoveryApi {
  Future<FoodRejectionReport> submitRejectionReport({
    required int recipientFoodRequestId,
    required FoodRejectionReason reason,
    required String description,
    required String? photoReference,
  });

  Future<FoodRejectionReport> updateMyRejectionReport({
    required int reportId,
    required FoodRejectionReason reason,
    required String description,
    required String? photoReference,
  });

  Future<List<FoodRecoveryUserReportView>> getMyRejectionReports();

  Future<List<FoodRecoveryUserReportView>> getMyDonationRejectionReports();

  Future<List<FoodRecoveryPartnerOfferView>> getMyRecoveryOffers();

  Future<FoodRecoveryOffer> respondToRecoveryOffer({
    required int offerId,
    required bool accept,
    required String response,
  });

  Future<FoodRecoveryOffer> markOfferCollected({
    required int offerId,
    required String collectionNotes,
  });
}

class ServerpodFoodRecoveryApi implements FoodRecoveryApi {
  ServerpodFoodRecoveryApi(this._client);

  final Client _client;

  @override
  Future<FoodRejectionReport> submitRejectionReport({
    required int recipientFoodRequestId,
    required FoodRejectionReason reason,
    required String description,
    required String? photoReference,
  }) {
    return _client.foodRecovery.submitRejectionReport(
      recipientFoodRequestId: recipientFoodRequestId,
      reason: reason,
      description: description,
      photoReference: photoReference,
    );
  }

  @override
  Future<FoodRejectionReport> updateMyRejectionReport({
    required int reportId,
    required FoodRejectionReason reason,
    required String description,
    required String? photoReference,
  }) {
    return _client.foodRecovery.updateMyRejectionReport(
      reportId: reportId,
      reason: reason,
      description: description,
      photoReference: photoReference,
    );
  }

  @override
  Future<List<FoodRecoveryUserReportView>> getMyRejectionReports() {
    return _client.foodRecovery.getMyRejectionReports();
  }

  @override
  Future<List<FoodRecoveryUserReportView>> getMyDonationRejectionReports() {
    return _client.foodRecovery.getMyDonationRejectionReports();
  }

  @override
  Future<List<FoodRecoveryPartnerOfferView>> getMyRecoveryOffers() {
    return _client.foodRecovery.getMyRecoveryOffers();
  }

  @override
  Future<FoodRecoveryOffer> respondToRecoveryOffer({
    required int offerId,
    required bool accept,
    required String response,
  }) {
    return _client.foodRecovery.respondToRecoveryOffer(
      offerId: offerId,
      accept: accept,
      response: response,
    );
  }

  @override
  Future<FoodRecoveryOffer> markOfferCollected({
    required int offerId,
    required String collectionNotes,
  }) {
    return _client.foodRecovery.markOfferCollected(
      offerId: offerId,
      collectionNotes: collectionNotes,
    );
  }
}
