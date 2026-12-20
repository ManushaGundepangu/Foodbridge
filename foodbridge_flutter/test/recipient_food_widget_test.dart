// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foodbridge_client/foodbridge_client.dart';
import 'package:foodbridge/food_recovery_api.dart';
import 'package:foodbridge/recipient_food_api.dart';
import 'package:foodbridge/screens/recipient_food_screen.dart';

void main() {
  testWidgets('discovery shows available food and the safety disclaimer', (
    tester,
  ) async {
    _setLargeView(tester);
    final api = _FakeRecipientFoodApi();

    await tester.pumpWidget(_discoveryApp(api));
    await tester.pumpAndSettle();

    expect(find.text('Find food'), findsOneWidget);
    expect(find.text('Rice and lentils'), findsOneWidget);
    expect(find.text('Neighbourhood Kitchen · Restaurant'), findsOneWidget);
    expect(find.textContaining('Safe to consume until'), findsOneWidget);
    expect(
      find.textContaining(
        'does not independently guarantee food quality or safety',
      ),
      findsOneWidget,
    );
    expect(api.discoveryCalls, 1);
  });

  testWidgets('search and category filters are sent to the backend', (
    tester,
  ) async {
    _setLargeView(tester);
    final api = _FakeRecipientFoodApi();

    await tester.pumpWidget(_discoveryApp(api));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.byKey(const ValueKey('food-search-field')),
      'lentils',
    );
    await tester.testTextInput.receiveAction(TextInputAction.search);
    await tester.pumpAndSettle();

    expect(api.lastSearch, 'lentils');

    await tester.tap(find.byKey(const ValueKey('food-category-filter')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Fruits').last);
    await tester.pumpAndSettle();

    expect(api.lastCategory, FoodCategory.fruits);

    await tester.tap(find.byKey(const ValueKey('food-type-filter')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Vegan').last);
    await tester.pumpAndSettle();
    expect(api.lastFoodType, FoodType.vegan);

    await tester.tap(find.byKey(const ValueKey('food-unit-filter')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Packets').last);
    await tester.pumpAndSettle();
    expect(api.lastQuantityUnit, FoodQuantityUnit.packets);

    await tester.tap(find.byKey(const ValueKey('food-sort-filter')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Earliest expiry'));
    await tester.pumpAndSettle();
    expect(api.lastSortOrder, FoodDonationSortOrder.earliestExpiry);
  });

  testWidgets('donation details open a quantity-validated request form', (
    tester,
  ) async {
    _setLargeView(tester);
    final api = _FakeRecipientFoodApi();

    await tester.pumpWidget(_discoveryApp(api));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Rice and lentils'));
    await tester.pumpAndSettle();

    expect(find.text('Food details'), findsOneWidget);
    expect(find.text('Prepared'), findsOneWidget);
    expect(find.textContaining('Expiring soon'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('request-food-button')));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.byKey(const ValueKey('request-quantity-field')),
      '0',
    );
    await tester.ensureVisible(
      find.byKey(const ValueKey('send-food-request-button')),
    );
    await tester.tap(find.byKey(const ValueKey('send-food-request-button')));
    await tester.pumpAndSettle();

    expect(find.text('Enter a quantity greater than zero.'), findsOneWidget);
    expect(api.submitCalls, 0);
  });

  testWidgets('confirmed request shows the pending donor-review state', (
    tester,
  ) async {
    _setLargeView(tester);
    final api = _FakeRecipientFoodApi();

    await tester.pumpWidget(_discoveryApp(api));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Rice and lentils'));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('request-food-button')));
    await tester.pumpAndSettle();

    await tester.enterText(
      find.byKey(const ValueKey('request-quantity-field')),
      '2',
    );
    await tester.ensureVisible(
      find.byKey(const ValueKey('send-food-request-button')),
    );
    await tester.tap(find.byKey(const ValueKey('send-food-request-button')));
    await tester.pumpAndSettle();
    expect(find.text('Send this food request?'), findsOneWidget);

    await tester.tap(
      find.byKey(const ValueKey('confirm-food-request-button')),
    );
    await tester.pumpAndSettle();

    expect(api.submitCalls, 1);
    expect(find.text('Request sent'), findsOneWidget);
    expect(find.textContaining('awaiting donor review'), findsOneWidget);
  });

  testWidgets(
    'my requests shows status and allows cancelling pending request',
    (
      tester,
    ) async {
      _setLargeView(tester);
      final api = _FakeRecipientFoodApi()..requests = [_sampleRequestView()];

      await tester.pumpWidget(_discoveryApp(api));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('my-requests-button')));
      await tester.pumpAndSettle();

      expect(find.text('My requests'), findsOneWidget);
      expect(find.text('Rice and lentils'), findsOneWidget);
      expect(find.text('Pending donor review'), findsOneWidget);
      await tester.tap(find.text('Cancel request').first);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Cancel request').last);
      await tester.pumpAndSettle();

      expect(api.cancelCalls, 1);
      expect(find.text('Cancelled'), findsOneWidget);
    },
  );

  testWidgets('approved request shows the delivery code to its recipient', (
    tester,
  ) async {
    _setLargeView(tester);
    final api = _FakeRecipientFoodApi()
      ..requests = [
        _sampleRequestView(
          status: RecipientFoodRequestStatus.approved,
          deliveryOtp: '483921',
        ),
      ];

    await tester.pumpWidget(_discoveryApp(api));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('my-requests-button')));
    await tester.pumpAndSettle();

    expect(find.text('Your delivery code'), findsOneWidget);
    expect(
      find.byKey(const ValueKey('delivery-otp-44')),
      findsOneWidget,
    );
    expect(
      find.text(
        'Tell this code to your assigned volunteer when the food arrives.',
      ),
      findsOneWidget,
    );
  });
}

Widget _discoveryApp(_FakeRecipientFoodApi api) {
  return MaterialApp(
    home: Scaffold(
      body: RecipientFoodDiscoveryScreen(
        api: api,
        recoveryApi: _FakeFoodRecoveryApi(),
      ),
    ),
  );
}

void _setLargeView(WidgetTester tester) {
  tester.view.physicalSize = const Size(1000, 1300);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
}

FoodDonationListing _sampleListing() {
  final now = DateTime.now().toUtc();
  return FoodDonationListing(
    donationId: 31,
    foodName: 'Rice and lentils',
    description: 'Freshly prepared meal boxes',
    category: FoodCategory.meals,
    foodType: FoodType.vegetarian,
    quantity: 4,
    quantityUnit: FoodQuantityUnit.meals,
    peopleServed: 4,
    preparationAt: now.subtract(const Duration(minutes: 30)),
    expiresAt: now.add(const Duration(minutes: 90)),
    pickupAddress: '12 Market Street',
    pickupInstructions: 'Use the side entrance',
    donorOrganizationName: 'Neighbourhood Kitchen',
    donorOrganizationType: FoodBridgeOrganizationType.restaurant,
    createdAt: now,
  );
}

RecipientFoodRequestView _sampleRequestView({
  RecipientFoodRequestStatus status = RecipientFoodRequestStatus.pending,
  String? deliveryOtp,
}) {
  final now = DateTime.now().toUtc();
  return RecipientFoodRequestView(
    requestId: 44,
    donationId: 31,
    donationName: 'Rice and lentils',
    donationExpiresAt: now.add(const Duration(hours: 2)),
    requestedQuantity: 2,
    quantityUnit: FoodQuantityUnit.meals,
    message: 'We can pick up today.',
    status: status,
    createdAt: now,
    updatedAt: now,
    deliveryOtp: deliveryOtp,
  );
}

class _FakeRecipientFoodApi implements RecipientFoodApi {
  final FoodDonationListing listing = _sampleListing();
  int discoveryCalls = 0;
  int submitCalls = 0;
  int cancelCalls = 0;
  String? lastSearch;
  FoodCategory? lastCategory;
  FoodType? lastFoodType;
  FoodQuantityUnit? lastQuantityUnit;
  FoodDonationSortOrder? lastSortOrder;
  List<RecipientFoodRequestView> requests = [];

  @override
  Future<List<FoodDonationListing>> discoverAvailableDonations({
    String? search,
    FoodCategory? category,
    FoodType? foodType,
    FoodQuantityUnit? quantityUnit,
    required FoodDonationSortOrder sortOrder,
  }) async {
    discoveryCalls++;
    lastSearch = search;
    lastCategory = category;
    lastFoodType = foodType;
    lastQuantityUnit = quantityUnit;
    lastSortOrder = sortOrder;
    return [listing];
  }

  @override
  Future<FoodDonationListing> getDonationDetails(int donationId) async {
    return listing;
  }

  @override
  Future<RecipientFoodRequest> submitRequest({
    required int donationId,
    required double requestedQuantity,
    required FoodQuantityUnit quantityUnit,
    required String? message,
  }) async {
    submitCalls++;
    return RecipientFoodRequest(
      id: 44,
      donationId: donationId,
      requestedQuantity: requestedQuantity,
      quantityUnit: quantityUnit,
      message: message,
    );
  }

  @override
  Future<List<RecipientFoodRequestView>> getMyRequests() async {
    return requests;
  }

  @override
  Future<RecipientFoodRequest> cancelRequest(int requestId) async {
    cancelCalls++;
    requests = [
      for (final request in requests)
        if (request.requestId == requestId)
          request.copyWith(status: RecipientFoodRequestStatus.cancelled)
        else
          request,
    ];
    return RecipientFoodRequest(
      id: requestId,
      donationId: 31,
      requestedQuantity: 2,
      quantityUnit: FoodQuantityUnit.meals,
      status: RecipientFoodRequestStatus.cancelled,
    );
  }
}

class _FakeFoodRecoveryApi implements FoodRecoveryApi {
  @override
  Future<FoodRejectionReport> submitRejectionReport({
    required int recipientFoodRequestId,
    required FoodRejectionReason reason,
    required String description,
    required String? photoReference,
  }) async => throw UnimplementedError();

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
