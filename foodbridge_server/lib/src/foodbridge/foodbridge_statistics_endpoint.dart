import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

class FoodBridgeStatisticsEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  Future<FoodBridgeImpactStatistics> getImpactStatistics(
    Session session,
  ) async {
    final now = DateTime.now().toUtc();
    return session.db.transaction((transaction) async {
      final totalDonations = await FoodDonation.db.count(
        session,
        transaction: transaction,
      );
      final availableDonations = await FoodDonation.db.count(
        session,
        where: (donation) =>
            donation.status.equals(FoodDonationStatus.available) &
            (donation.expiresAt > now),
        transaction: transaction,
      );
      final deliveredDonations = await FoodDonation.db.count(
        session,
        where: (donation) =>
            donation.status.equals(FoodDonationStatus.delivered),
        transaction: transaction,
      );

      return FoodBridgeImpactStatistics(
        totalDonations: totalDonations,
        availableDonations: availableDonations,
        deliveredDonations: deliveredDonations,
      );
    });
  }

  Future<FoodBridgeAdminStatistics> getAdminStatistics(
    Session session,
  ) async {
    if (!session.authenticated!.scopes.contains(Scope.admin)) {
      throw FoodBridgeStatisticsException(
        message: 'Administrator access is required to view these statistics.',
      );
    }

    final now = DateTime.now().toUtc();
    return session.db.transaction((transaction) async {
      final totalAccounts = await FoodBridgeProfile.db.count(
        session,
        transaction: transaction,
      );
      final donorAccounts = await FoodBridgeProfile.db.count(
        session,
        where: (profile) =>
            profile.accountRole.equals(FoodBridgeAccountRole.donor),
        transaction: transaction,
      );
      final recipientAccounts = await FoodBridgeProfile.db.count(
        session,
        where: (profile) =>
            profile.accountRole.equals(FoodBridgeAccountRole.recipient),
        transaction: transaction,
      );
      final totalDonations = await FoodDonation.db.count(
        session,
        transaction: transaction,
      );
      final availableDonations = await FoodDonation.db.count(
        session,
        where: (donation) =>
            donation.status.equals(FoodDonationStatus.available) &
            (donation.expiresAt > now),
        transaction: transaction,
      );
      final pendingRequests = await RecipientFoodRequest.db.count(
        session,
        where: (request) =>
            request.status.equals(RecipientFoodRequestStatus.pending),
        transaction: transaction,
      );
      final approvedRequests = await RecipientFoodRequest.db.count(
        session,
        where: (request) =>
            request.status.equals(RecipientFoodRequestStatus.approved),
        transaction: transaction,
      );
      final deliveredDonations = await FoodDonation.db.count(
        session,
        where: (donation) =>
            donation.status.equals(FoodDonationStatus.delivered),
        transaction: transaction,
      );

      return FoodBridgeAdminStatistics(
        totalAccounts: totalAccounts,
        donorAccounts: donorAccounts,
        recipientAccounts: recipientAccounts,
        totalDonations: totalDonations,
        availableDonations: availableDonations,
        pendingRequests: pendingRequests,
        approvedRequests: approvedRequests,
        deliveredDonations: deliveredDonations,
      );
    });
  }
}
