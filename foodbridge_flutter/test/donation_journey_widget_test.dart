// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foodbridge_client/foodbridge_client.dart';
import 'package:foodbridge/screens/admin_dashboard_screen.dart';
import 'package:foodbridge/screens/donor_requests_screen.dart';
import 'package:foodbridge/screens/impact_screen.dart';

void main() {
  testWidgets('donors can review an incoming request from the request screen', (
    tester,
  ) async {
    var approvedRequestId = 0;
    var status = RecipientFoodRequestStatus.pending;
    var assignedVolunteerId = 0;
    String? assignedVolunteerName;
    await tester.pumpWidget(
      MaterialApp(
        home: DonorRequestsScreen(
          loadRequests: () async => [
            _sampleDonorRequest(
              status: status,
              assignedVolunteerProfileId: assignedVolunteerId == 0
                  ? null
                  : assignedVolunteerId,
              assignedVolunteerName: assignedVolunteerName,
            ),
          ],
          loadVolunteers: () async => [
            FoodBridgeVolunteerView(profileId: 7, fullName: 'Volunteer One'),
          ],
          approveRequest: (requestId) async {
            approvedRequestId = requestId;
            status = RecipientFoodRequestStatus.approved;
          },
          rejectRequest: (_) async {},
          assignVolunteer: (_, volunteerProfileId) async {
            assignedVolunteerId = volunteerProfileId;
            assignedVolunteerName = 'Volunteer One';
          },
          markPickedUp: (_) async {
            status = RecipientFoodRequestStatus.pickedUp;
          },
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Incoming requests'), findsOneWidget);
    expect(find.text('Rice and lentils'), findsOneWidget);
    expect(find.text('Pending'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('approve-request-42')));
    await tester.pumpAndSettle();

    expect(approvedRequestId, 42);
    expect(find.text('Approved'), findsOneWidget);

    await tester.tap(find.text('Assign volunteer'));
    await tester.pumpAndSettle();
    await tester.tap(find.byType(DropdownButtonFormField<int>));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Volunteer One').last);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Assign'));
    await tester.pumpAndSettle();
    expect(assignedVolunteerId, 7);
    expect(find.text('Assigned volunteer: Volunteer One'), findsOneWidget);

    await tester.tap(find.text('Mark as picked up'));
    await tester.pumpAndSettle();
    expect(find.text('Picked up'), findsOneWidget);
    expect(find.text('Mark as delivered'), findsNothing);
  });

  testWidgets('impact screen displays database-backed statistics', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        home: FoodBridgeImpactScreen(
          loadStatistics: () async => FoodBridgeImpactStatistics(
            totalDonations: 8,
            availableDonations: 3,
            deliveredDonations: 5,
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Community impact'), findsOneWidget);
    expect(find.text('Donations shared'), findsOneWidget);
    expect(find.text('Available now'), findsOneWidget);
    expect(find.text('Delivered'), findsOneWidget);
    expect(find.text('8'), findsOneWidget);
    expect(find.text('3'), findsOneWidget);
    expect(find.text('5'), findsOneWidget);
  });

  testWidgets('admin dashboard statistics panel displays record counts', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: FoodBridgeAdminStatisticsPanel(
            statistics: FoodBridgeAdminStatistics(
              totalAccounts: 7,
              donorAccounts: 3,
              recipientAccounts: 4,
              totalDonations: 12,
              availableDonations: 2,
              pendingRequests: 5,
              approvedRequests: 6,
              deliveredDonations: 4,
            ),
          ),
        ),
      ),
    );

    expect(find.text('Accounts'), findsOneWidget);
    expect(find.text('Pending requests'), findsOneWidget);
    expect(find.text('Delivered'), findsOneWidget);
    expect(find.text('7'), findsOneWidget);
    expect(find.text('5'), findsOneWidget);
    expect(find.text('4'), findsWidgets);
  });
}

FoodDonationRequestView _sampleDonorRequest({
  required RecipientFoodRequestStatus status,
  int? assignedVolunteerProfileId,
  String? assignedVolunteerName,
}) {
  final now = DateTime.now().toUtc();
  return FoodDonationRequestView(
    requestId: 42,
    donationId: 12,
    donationName: 'Rice and lentils',
    recipientName: 'Community Member',
    recipientOrganizationName: 'Neighbourhood Shelter',
    recipientOrganizationType: FoodBridgeOrganizationType.orphanage,
    requestedQuantity: 3,
    quantityUnit: FoodQuantityUnit.meals,
    message: 'We can collect this afternoon.',
    status: status,
    createdAt: now,
    updatedAt: now,
    assignedVolunteerProfileId: assignedVolunteerProfileId,
    assignedVolunteerName: assignedVolunteerName,
  );
}
