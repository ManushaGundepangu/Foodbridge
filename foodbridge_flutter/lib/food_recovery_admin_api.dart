import 'package:foodbridge_client/foodbridge_client.dart';

abstract interface class FoodRecoveryAdminApi {
  Future<List<FoodRecoveryAdminReportView>> getReports();

  Future<List<FoodRecoveryPartnerView>> getPartners();

  Future<List<FoodRecoveryCaseView>> getRecoveryCases();

  Future<FoodRecoveryPartnerView> registerPartner({
    required String email,
    required FoodRecoveryPartnerCategory category,
  });

  Future<FoodRecoveryPartnerView> setPartnerStatus({
    required int partnerId,
    required bool isVerified,
    required bool isActive,
  });

  Future<FoodRecoveryCaseView> reviewReport({
    required int reportId,
    required FoodRecoverySafetyAssessment safetyAssessment,
    required String suitabilityNotes,
    required String collectionAddress,
    required String? collectionInstructions,
  });

  Future<FoodRecoveryAdminReportView> dismissReport({
    required int reportId,
    required String notes,
  });

  Future<FoodRecoveryCaseView> sendOffers({
    required int caseId,
    required FoodRecoveryPartnerCategory category,
    required List<int> partnerIds,
  });

  Future<FoodRecoveryCaseView> recordFinalOutcome({
    required int caseId,
    required FoodRecoveryOutcome outcome,
    required String notes,
  });
}

class ServerpodFoodRecoveryAdminApi implements FoodRecoveryAdminApi {
  ServerpodFoodRecoveryAdminApi(this._client);

  final Client _client;

  @override
  Future<List<FoodRecoveryAdminReportView>> getReports() =>
      _client.foodRecoveryAdmin.getReports();

  @override
  Future<List<FoodRecoveryPartnerView>> getPartners() =>
      _client.foodRecoveryAdmin.getPartners();

  @override
  Future<List<FoodRecoveryCaseView>> getRecoveryCases() =>
      _client.foodRecoveryAdmin.getRecoveryCases();

  @override
  Future<FoodRecoveryPartnerView> registerPartner({
    required String email,
    required FoodRecoveryPartnerCategory category,
  }) => _client.foodRecoveryAdmin.registerPartner(
    email: email,
    category: category,
  );

  @override
  Future<FoodRecoveryPartnerView> setPartnerStatus({
    required int partnerId,
    required bool isVerified,
    required bool isActive,
  }) => _client.foodRecoveryAdmin.setPartnerStatus(
    partnerId: partnerId,
    isVerified: isVerified,
    isActive: isActive,
  );

  @override
  Future<FoodRecoveryCaseView> reviewReport({
    required int reportId,
    required FoodRecoverySafetyAssessment safetyAssessment,
    required String suitabilityNotes,
    required String collectionAddress,
    required String? collectionInstructions,
  }) => _client.foodRecoveryAdmin.reviewReport(
    reportId: reportId,
    safetyAssessment: safetyAssessment,
    suitabilityNotes: suitabilityNotes,
    collectionAddress: collectionAddress,
    collectionInstructions: collectionInstructions,
  );

  @override
  Future<FoodRecoveryAdminReportView> dismissReport({
    required int reportId,
    required String notes,
  }) => _client.foodRecoveryAdmin.dismissReport(
    reportId: reportId,
    notes: notes,
  );

  @override
  Future<FoodRecoveryCaseView> sendOffers({
    required int caseId,
    required FoodRecoveryPartnerCategory category,
    required List<int> partnerIds,
  }) => _client.foodRecoveryAdmin.sendOffers(
    caseId: caseId,
    category: category,
    partnerIds: partnerIds,
  );

  @override
  Future<FoodRecoveryCaseView> recordFinalOutcome({
    required int caseId,
    required FoodRecoveryOutcome outcome,
    required String notes,
  }) => _client.foodRecoveryAdmin.recordFinalOutcome(
    caseId: caseId,
    outcome: outcome,
    notes: notes,
  );
}
