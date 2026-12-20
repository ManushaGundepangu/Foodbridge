// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foodbridge_client/foodbridge_client.dart';
import 'package:foodbridge/screens/volunteer_delivery_screen.dart';
import 'package:foodbridge/volunteer_delivery_api.dart';

void main() {
  testWidgets('volunteer verifies the recipient code to confirm delivery', (
    tester,
  ) async {
    _setTestViewport(tester);
    final api = _FakeVolunteerDeliveryApi();
    await tester.pumpWidget(
      MaterialApp(home: VolunteerDeliveryScreen(api: api)),
    );
    await tester.pumpAndSettle();

    expect(find.text('Assigned deliveries'), findsOneWidget);
    expect(find.text('Community meal boxes'), findsOneWidget);
    expect(find.text('Deliver to Recipient One'), findsOneWidget);
    expect(
      find.text('Picked up - awaiting delivery confirmation'),
      findsOneWidget,
    );
    await tester.tap(find.text('Open delivery'));
    await tester.pumpAndSettle();

    expect(find.text('Delivery details'), findsOneWidget);
    expect(find.text('Fresh vegetarian meal boxes'), findsOneWidget);
    expect(find.text('Category: Meals'), findsOneWidget);
    expect(find.text('Type: Vegetarian'), findsOneWidget);
    expect(find.text('Requested: 3 Meals'), findsOneWidget);
    expect(find.text('Pickup location'), findsOneWidget);
    expect(find.text('12 Market Street'), findsOneWidget);
    expect(find.text('Instructions: Use the side entrance'), findsOneWidget);
    expect(find.text('Recipient details'), findsOneWidget);
    expect(find.text('Phone: +1 555 123 4567'), findsOneWidget);
    expect(
      find.text('Delivery address: 12 Market Street, Springfield, CA 90210'),
      findsOneWidget,
    );

    await tester.enterText(
      find.byType(TextField),
      '483921',
    );
    await tester.tap(find.text('Confirm delivery'));
    await tester.pumpAndSettle();

    expect(api.confirmedRequestId, 73);
    expect(api.confirmedOtp, '483921');
    expect(find.text('Delivered'), findsOneWidget);
    expect(find.text('Delivery confirmed.'), findsOneWidget);
  });

  testWidgets('approved assignment opens without enabling OTP confirmation', (
    tester,
  ) async {
    _setTestViewport(tester);
    final api = _FakeVolunteerDeliveryApi()
      ..status = RecipientFoodRequestStatus.approved;
    await tester.pumpWidget(
      MaterialApp(home: VolunteerDeliveryScreen(api: api)),
    );
    await tester.pumpAndSettle();

    expect(find.text('Community meal boxes'), findsOneWidget);
    await tester.tap(find.text('Open delivery'));
    await tester.pumpAndSettle();

    expect(
      find.text(
        'OTP confirmation is available after the donor marks this delivery as picked up.',
      ),
      findsOneWidget,
    );
    expect(find.byType(TextField), findsNothing);
  });

  testWidgets('incorrect recipient code leaves delivery unconfirmed', (
    tester,
  ) async {
    _setTestViewport(tester);
    final api = _FakeVolunteerDeliveryApi()..shouldConfirm = false;
    await tester.pumpWidget(
      MaterialApp(home: VolunteerDeliveryScreen(api: api)),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Open delivery'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), '000000');
    await tester.tap(find.text('Confirm delivery'));
    await tester.pumpAndSettle();

    expect(
      find.text('That code is not correct. Ask the recipient to check it.'),
      findsOneWidget,
    );
    expect(find.text('Community meal boxes'), findsOneWidget);
  });
}

void _setTestViewport(WidgetTester tester) {
  tester.view.physicalSize = const Size(400, 1000);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
}

class _FakeVolunteerDeliveryApi implements VolunteerDeliveryApi {
  final request = VolunteerDeliveryRequestView(
    requestId: 73,
    donationName: 'Community meal boxes',
    description: 'Fresh vegetarian meal boxes',
    category: FoodCategory.meals,
    foodType: FoodType.vegetarian,
    requestedQuantity: 3,
    quantityUnit: FoodQuantityUnit.meals,
    pickupAddress: '12 Market Street',
    pickupInstructions: 'Use the side entrance',
    recipientName: 'Recipient One',
    recipientPhoneNumber: '+1 555 123 4567',
    deliveryAddress: '12 Market Street, Springfield, CA 90210',
    status: RecipientFoodRequestStatus.pickedUp,
  );
  RecipientFoodRequestStatus status = RecipientFoodRequestStatus.pickedUp;
  bool shouldConfirm = true;
  bool isConfirmed = false;
  int? confirmedRequestId;
  String? confirmedOtp;

  @override
  Future<bool> confirmRequestDelivery({
    required int requestId,
    required String otp,
  }) async {
    confirmedRequestId = requestId;
    confirmedOtp = otp;
    isConfirmed = shouldConfirm;
    return shouldConfirm;
  }

  @override
  Future<List<VolunteerDeliveryRequestView>>
  getMyAssignedDeliveryRequests() async {
    return [
      VolunteerDeliveryRequestView(
        requestId: request.requestId,
        donationName: request.donationName,
        description: request.description,
        category: request.category,
        foodType: request.foodType,
        requestedQuantity: request.requestedQuantity,
        quantityUnit: request.quantityUnit,
        pickupAddress: request.pickupAddress,
        pickupInstructions: request.pickupInstructions,
        recipientName: request.recipientName,
        recipientPhoneNumber: request.recipientPhoneNumber,
        deliveryAddress: request.deliveryAddress,
        status: isConfirmed ? RecipientFoodRequestStatus.delivered : status,
      ),
    ];
  }
}
