import 'package:foodbridge_client/foodbridge_client.dart';

abstract interface class VolunteerDeliveryApi {
  Future<List<VolunteerDeliveryRequestView>> getMyAssignedDeliveryRequests();

  Future<bool> confirmRequestDelivery({
    required int requestId,
    required String otp,
  });
}

class ServerpodVolunteerDeliveryApi implements VolunteerDeliveryApi {
  ServerpodVolunteerDeliveryApi(this._client);

  final Client _client;

  @override
  Future<List<VolunteerDeliveryRequestView>> getMyAssignedDeliveryRequests() {
    return _client.foodDonation.getMyAssignedDeliveryRequests();
  }

  @override
  Future<bool> confirmRequestDelivery({
    required int requestId,
    required String otp,
  }) {
    return _client.foodDonation.confirmRequestDelivery(
      requestId: requestId,
      otp: otp,
    );
  }
}
