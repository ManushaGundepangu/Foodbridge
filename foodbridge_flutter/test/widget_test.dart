import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foodbridge_client/foodbridge_client.dart';
import 'package:foodbridge/screens/auth_screen.dart';
import 'package:foodbridge/screens/food_donations_screen.dart';
import 'package:foodbridge/screens/profile_details_screen.dart';
import 'package:foodbridge/role_navigation.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';

void main() {
  testWidgets('donor navigation only exposes donor actions', (tester) async {
    final destinations = foodBridgeDestinationsForRole(
      FoodBridgeUserRole.donor,
    );

    expect(destinations.map((destination) => destination.label), [
      'Home',
      'Donate Food',
      'Impact',
      'Profile',
    ]);
    expect(
      destinations[1].page,
      FoodBridgeDestinationPage.donateFood,
    );
  });

  testWidgets('recipient navigation only exposes recipient actions', (
    tester,
  ) async {
    final destinations = foodBridgeDestinationsForRole(
      FoodBridgeUserRole.recipient,
    );

    expect(destinations.map((destination) => destination.label), [
      'Home',
      'Find Food',
      'Impact',
      'Profile',
    ]);
  });

  testWidgets('volunteer navigation exposes assigned delivery verification', (
    tester,
  ) async {
    final destinations = foodBridgeDestinationsForRole(
      FoodBridgeUserRole.volunteer,
    );

    expect(destinations.map((destination) => destination.label), [
      'Home',
      'Deliveries',
      'Impact',
      'Profile',
    ]);
    expect(destinations[1].page, FoodBridgeDestinationPage.deliveries);
  });

  testWidgets('admin navigation exposes only admin and profile areas', (
    tester,
  ) async {
    final destinations = foodBridgeDestinationsForRole(
      FoodBridgeUserRole.admin,
    );

    expect(destinations.map((destination) => destination.label), [
      'Admin',
      'Profile',
    ]);
  });

  testWidgets('donation form displays required field validation', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(800, 1200);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      MaterialApp(
        home: FoodDonationFormScreen(
          appClient: Client('http://127.0.0.1:8080/'),
        ),
      ),
    );
    await tester.ensureVisible(find.text('Publish donation'));
    await tester.tap(find.text('Publish donation'));
    await tester.pumpAndSettle();

    expect(find.text('Enter a food name.'), findsOneWidget);
    expect(find.text('Choose a food category.'), findsOneWidget);
    expect(find.text('Choose a food type.'), findsOneWidget);
    expect(find.text('Enter a quantity greater than zero.'), findsOneWidget);
    expect(find.text('Enter a pickup address.'), findsOneWidget);
  });

  testWidgets('donation form rejects expired dates before sending a request', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(800, 1200);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final now = DateTime.now().toUtc();
    await tester.pumpWidget(
      MaterialApp(
        home: FoodDonationFormScreen(
          appClient: Client('http://127.0.0.1:8080/'),
          initialDonation: _sampleDonation(
            preparationAt: now.subtract(const Duration(hours: 3)),
            expiresAt: now.subtract(const Duration(hours: 1)),
          ),
        ),
      ),
    );
    await tester.ensureVisible(find.text('Save changes'));
    await tester.tap(find.text('Save changes'));
    await tester.pumpAndSettle();

    expect(find.text('Expired donations cannot be published.'), findsOneWidget);
  });

  testWidgets('donation form requires the food safety declaration', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(800, 1200);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      MaterialApp(
        home: FoodDonationFormScreen(
          appClient: Client('http://127.0.0.1:8080/'),
          initialDonation: _sampleDonation(
            safetyDeclarationAccepted: false,
          ),
        ),
      ),
    );
    await tester.ensureVisible(find.text('Save changes'));
    await tester.tap(find.text('Save changes'));
    await tester.pumpAndSettle();

    expect(
      find.text('Confirm the food safety declaration before publishing.'),
      findsOneWidget,
    );
  });

  testWidgets('my donations list shows status and the safe-to-consume time', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: FoodDonationListBody(
            donations: [_sampleDonation()],
            onCreate: () {},
            onOpen: (_) {},
          ),
        ),
      ),
    );

    expect(find.text('Seasonal apples'), findsOneWidget);
    expect(find.text('Available'), findsOneWidget);
    expect(find.textContaining('Safe to consume until'), findsOneWidget);
  });

  testWidgets('email sign-in screen exposes Serverpod registration flow', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(400, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final appClient = Client('http://127.0.0.1:8080/')
      ..authSessionManager = FlutterAuthSessionManager();

    await tester.pumpWidget(
      MaterialApp(home: FoodBridgeAuthScreen(appClient: appClient)),
    );
    await tester.pumpAndSettle();

    expect(find.text('Welcome to FoodBridge'), findsOneWidget);
    expect(
      find.textContaining('verification codes appear in'),
      findsOneWidget,
    );
    expect(find.text('Member?'), findsNothing);
    expect(find.text('New here?'), findsOneWidget);
    expect(find.text('Sign up'), findsOneWidget);

    await tester.pumpWidget(
      MaterialApp(
        home: FoodBridgeAuthScreen(
          appClient: appClient,
          startScreen: EmailFlowScreen.startRegistration,
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Member?'), findsOneWidget);
    expect(find.text('Sign Up with email'), findsOneWidget);
  });

  testWidgets('recipient role offers recipient types without admin', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(400, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final appClient = Client('http://127.0.0.1:8080/');
    final profile = FoodBridgeProfile(
      fullName: 'Community Member',
      email: 'member@example.test',
      phoneNumber: '+1 555 123 4567',
      accountRole: FoodBridgeAccountRole.donor,
      organizationName: 'Community Kitchen',
      organizationType: FoodBridgeOrganizationType.restaurant,
      address: '12 Market Street',
      city: 'Springfield',
      state: 'CA',
      postalCode: '90210',
    );

    await tester.pumpWidget(
      MaterialApp(
        home: FoodBridgeProfileDetailsScreen(
          appClient: appClient,
          profile: profile,
          onSaved: (_) {},
        ),
      ),
    );

    await tester.tap(find.text('Recipient'));
    await tester.pumpAndSettle();

    expect(find.text('NGO'), findsOneWidget);
    expect(
      find.text(
        'New NGO profiles start as pending and require administrator approval.',
      ),
      findsOneWidget,
    );
    expect(find.text('Admin'), findsNothing);
  });

  testWidgets('volunteer role offers the independent volunteer profile', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(400, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      MaterialApp(
        home: FoodBridgeProfileDetailsScreen(
          appClient: Client('http://127.0.0.1:8080/'),
          onSaved: (_) {},
        ),
      ),
    );

    await tester.tap(find.text('Volunteer'));
    await tester.pumpAndSettle();

    expect(find.text('Other'), findsOneWidget);
    expect(find.text('Admin'), findsNothing);
  });
}

FoodDonation _sampleDonation({
  DateTime? preparationAt,
  DateTime? expiresAt,
  bool safetyDeclarationAccepted = true,
}) {
  final now = DateTime.now().toUtc();
  return FoodDonation(
    id: 1,
    foodName: 'Seasonal apples',
    description: 'Freshly picked',
    category: FoodCategory.fruits,
    foodType: FoodType.vegan,
    quantity: 4,
    remainingQuantity: 4,
    quantityUnit: FoodQuantityUnit.kilograms,
    peopleServed: null,
    preparationAt: preparationAt ?? now.subtract(const Duration(minutes: 30)),
    expiresAt: expiresAt ?? now.add(const Duration(hours: 4)),
    pickupAddress: '12 Market Street',
    pickupInstructions: 'Use the side entrance',
    safetyDeclarationAccepted: safetyDeclarationAccepted,
    status: FoodDonationStatus.available,
    createdAt: now,
    updatedAt: now,
  );
}
