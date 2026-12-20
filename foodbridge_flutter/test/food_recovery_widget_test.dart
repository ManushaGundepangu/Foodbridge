// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foodbridge/food_recovery_admin_api.dart';
import 'package:foodbridge/food_recovery_api.dart';
import 'package:foodbridge/screens/food_recovery_admin_section.dart';
import 'package:foodbridge/screens/food_recovery_screens.dart';
import 'package:foodbridge_client/foodbridge_client.dart';

void main() {
  testWidgets('rejection report validates feedback before submission', (
    tester,
  ) async {
    final api = _FakeFoodRecoveryApi();
    await tester.pumpWidget(_reportLauncher(api));
    await tester.tap(find.byKey(const ValueKey('open-report-form')));
    await tester.pumpAndSettle();

    await tester.tap(
      find.byKey(const ValueKey('submit-rejection-report-button')),
    );
    await tester.pumpAndSettle();
    expect(find.text('Describe the problem.'), findsOneWidget);
    expect(api.submitCalls, 0);

    await tester.enterText(
      find.byKey(const ValueKey('rejection-description-field')),
      'The packaging was damaged.',
    );
    await tester.tap(
      find.byKey(const ValueKey('submit-rejection-report-button')),
    );
    await tester.pumpAndSettle();

    expect(api.submitCalls, 1);
    expect(find.text('Open report'), findsOneWidget);
  });

  testWidgets(
    'admin recovery section displays reports and safety review action',
    (
      tester,
    ) async {
      tester.view.physicalSize = const Size(1100, 1300);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      final api = _FakeFoodRecoveryAdminApi();
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: SingleChildScrollView(
              child: FoodRecoveryAdminSection(api: api),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Rejected-food recovery'), findsOneWidget);
      expect(find.text('Rice and lentils'), findsOneWidget);
      expect(find.textContaining('The packaging was damaged.'), findsOneWidget);

      await tester.tap(
        find.byKey(const ValueKey('review-rejection-report-71')),
      );
      await tester.pumpAndSettle();
      expect(find.text('Assess the reported food'), findsOneWidget);
      expect(
        find.textContaining(
          'Do not assume reported food is safe for animal feed',
        ),
        findsOneWidget,
      );
    },
  );
}

Widget _reportLauncher(FoodRecoveryApi api) {
  return MaterialApp(
    home: Builder(
      builder: (context) => Scaffold(
        body: Center(
          child: TextButton(
            key: const ValueKey('open-report-form'),
            onPressed: () {
              Navigator.of(context).push<void>(
                MaterialPageRoute(
                  builder: (_) => FoodRejectionReportScreen(
                    api: api,
                    request: _requestView(),
                  ),
                ),
              );
            },
            child: const Text('Open report'),
          ),
        ),
      ),
    ),
  );
}

RecipientFoodRequestView _requestView() {
  final now = DateTime.now().toUtc();
  return RecipientFoodRequestView(
    requestId: 51,
    donationId: 41,
    donationName: 'Rice and lentils',
    donationExpiresAt: now.add(const Duration(hours: 2)),
    requestedQuantity: 2,
    quantityUnit: FoodQuantityUnit.meals,
    message: null,
    status: RecipientFoodRequestStatus.approved,
    createdAt: now,
    updatedAt: now,
  );
}

class _FakeFoodRecoveryApi implements FoodRecoveryApi {
  int submitCalls = 0;

  @override
  Future<FoodRejectionReport> submitRejectionReport({
    required int recipientFoodRequestId,
    required FoodRejectionReason reason,
    required String description,
    required String? photoReference,
  }) async {
    submitCalls++;
    return FoodRejectionReport(
      id: 71,
      recipientFoodRequestId: recipientFoodRequestId,
      donationId: 41,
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
  }) async => throw UnimplementedError();

  @override
  Future<List<FoodRecoveryUserReportView>> getMyRejectionReports() async => [];

  @override
  Future<List<FoodRecoveryUserReportView>>
  getMyDonationRejectionReports() async => [];

  @override
  Future<List<FoodRecoveryPartnerOfferView>> getMyRecoveryOffers() async => [];

  @override
  Future<FoodRecoveryOffer> respondToRecoveryOffer({
    required int offerId,
    required bool accept,
    required String response,
  }) async => throw UnimplementedError();

  @override
  Future<FoodRecoveryOffer> markOfferCollected({
    required int offerId,
    required String collectionNotes,
  }) async => throw UnimplementedError();
}

class _FakeFoodRecoveryAdminApi implements FoodRecoveryAdminApi {
  final _report = FoodRecoveryAdminReportView(
    reportId: 71,
    recipientFoodRequestId: 51,
    donationId: 41,
    donationName: 'Rice and lentils',
    foodCategory: FoodCategory.meals,
    foodType: FoodType.vegetarian,
    quantity: 2,
    quantityUnit: FoodQuantityUnit.meals,
    donorOrganizationName: 'Community Kitchen',
    recipientName: 'Community Center',
    recipientOrganizationName: 'Community Center',
    reason: FoodRejectionReason.damagedPackaging,
    description: 'The packaging was damaged.',
    status: FoodRejectionReportStatus.pending,
    preparationAt: DateTime.utc(2025),
    expiresAt: DateTime.utc(2025, 1, 1, 12),
    pickupAddress: '12 Market Street',
    decisions: [],
    createdAt: DateTime.utc(2025),
    updatedAt: DateTime.utc(2025),
  );

  @override
  Future<List<FoodRecoveryAdminReportView>> getReports() async => [_report];

  @override
  Future<List<FoodRecoveryPartnerView>> getPartners() async => [];

  @override
  Future<List<FoodRecoveryCaseView>> getRecoveryCases() async => [];

  @override
  Future<FoodRecoveryPartnerView> registerPartner({
    required String email,
    required FoodRecoveryPartnerCategory category,
  }) async => throw UnimplementedError();

  @override
  Future<FoodRecoveryPartnerView> setPartnerStatus({
    required int partnerId,
    required bool isVerified,
    required bool isActive,
  }) async => throw UnimplementedError();

  @override
  Future<FoodRecoveryCaseView> reviewReport({
    required int reportId,
    required FoodRecoverySafetyAssessment safetyAssessment,
    required String suitabilityNotes,
    required String collectionAddress,
    required String? collectionInstructions,
  }) async => throw UnimplementedError();

  @override
  Future<FoodRecoveryAdminReportView> dismissReport({
    required int reportId,
    required String notes,
  }) async => throw UnimplementedError();

  @override
  Future<FoodRecoveryCaseView> sendOffers({
    required int caseId,
    required FoodRecoveryPartnerCategory category,
    required List<int> partnerIds,
  }) async => throw UnimplementedError();

  @override
  Future<FoodRecoveryCaseView> recordFinalOutcome({
    required int caseId,
    required FoodRecoveryOutcome outcome,
    required String notes,
  }) async => throw UnimplementedError();
}
