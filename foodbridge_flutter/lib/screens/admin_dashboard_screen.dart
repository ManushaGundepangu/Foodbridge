// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:foodbridge_client/foodbridge_client.dart';

import '../food_recovery_admin_api.dart';
import 'food_recovery_admin_section.dart';

class FoodBridgeAdminDashboardScreen extends StatefulWidget {
  const FoodBridgeAdminDashboardScreen({
    super.key,
    required this.appClient,
  });

  final Client appClient;

  @override
  State<FoodBridgeAdminDashboardScreen> createState() =>
      _FoodBridgeAdminDashboardScreenState();
}

class _FoodBridgeAdminDashboardScreenState
    extends State<FoodBridgeAdminDashboardScreen> {
  bool _isLoading = true;
  Object? _loadError;
  List<FoodBridgeNgoReviewItem> _pendingReviews = [];
  final Set<int> _updatingProfiles = {};
  bool _isLoadingStatistics = true;
  Object? _statisticsError;
  FoodBridgeAdminStatistics? _statistics;

  @override
  void initState() {
    super.initState();
    _loadPendingReviews();
    _loadStatistics();
  }

  Future<void> _loadPendingReviews() async {
    setState(() {
      _isLoading = true;
      _loadError = null;
    });

    try {
      final reviews = await widget.appClient.ngoVerification.pendingReviews();
      if (!mounted) return;
      setState(() {
        _pendingReviews = reviews;
        _isLoading = false;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _loadError = error;
        _isLoading = false;
      });
    }
  }

  Future<void> _loadStatistics() async {
    setState(() {
      _isLoadingStatistics = true;
      _statisticsError = null;
    });
    try {
      final statistics = await widget.appClient.foodBridgeStatistics
          .getAdminStatistics();
      if (!mounted) return;
      setState(() {
        _statistics = statistics;
        _isLoadingStatistics = false;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _statisticsError = error;
        _isLoadingStatistics = false;
      });
    }
  }

  Future<void> _refreshDashboard() async {
    await Future.wait([_loadPendingReviews(), _loadStatistics()]);
  }

  Future<void> _setReviewStatus(
    FoodBridgeNgoReviewItem review,
    NgoVerificationStatus status,
  ) async {
    setState(() => _updatingProfiles.add(review.profileId));
    try {
      await widget.appClient.ngoVerification.setProfileStatus(
        profileId: review.profileId,
        status: status,
      );
      if (!mounted) return;
      setState(() {
        _pendingReviews = _pendingReviews
            .where((item) => item.profileId != review.profileId)
            .toList();
        _updatingProfiles.remove(review.profileId);
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            status == NgoVerificationStatus.approved
                ? 'NGO approved.'
                : 'NGO rejected.',
          ),
        ),
      );
    } catch (error) {
      if (!mounted) return;
      setState(() => _updatingProfiles.remove(review.profileId));
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Could not update NGO review: $error')),
      );
    }
  }

  Future<void> _confirmRejection(FoodBridgeNgoReviewItem review) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Reject this NGO?'),
        content: Text(
          'The verification request for ${review.organizationName} will be rejected.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Reject NGO'),
          ),
        ],
      ),
    );
    if (confirmed == true && mounted) {
      await _setReviewStatus(review, NgoVerificationStatus.rejected);
    }
  }

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: _refreshDashboard,
      child: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          Text(
            'FoodBridge statistics',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              color: const Color(0xFF26372E),
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 12),
          if (_isLoadingStatistics)
            const Padding(
              padding: EdgeInsets.all(20),
              child: Center(child: CircularProgressIndicator()),
            )
          else if (_statisticsError != null)
            _AdminErrorNotice(
              message:
                  'Could not load database statistics. Administrator access is required. $_statisticsError',
              onRetry: _loadStatistics,
            )
          else if (_statistics != null)
            FoodBridgeAdminStatisticsPanel(statistics: _statistics!),
          const SizedBox(height: 28),
          Text(
            'Organization verification',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              color: const Color(0xFF26372E),
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Review NGOs and wedding/function-hall donors before approving or rejecting verification.',
            style: TextStyle(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 20),
          if (_isLoading)
            const Center(
              child: Padding(
                padding: EdgeInsets.all(28),
                child: CircularProgressIndicator(),
              ),
            )
          else if (_loadError != null)
            _AdminErrorNotice(
              message:
                  'Could not load NGO requests. Administrator access is required. $_loadError',
              onRetry: _loadPendingReviews,
            )
          else if (_pendingReviews.isEmpty)
            const Card(
              child: Padding(
                padding: EdgeInsets.all(22),
                child: Text('There are no NGOs awaiting review.'),
              ),
            )
          else
            for (final review in _pendingReviews)
              _NgoReviewCard(
                review: review,
                isUpdating: _updatingProfiles.contains(review.profileId),
                onApprove: () => _setReviewStatus(
                  review,
                  NgoVerificationStatus.approved,
                ),
                onReject: () => _confirmRejection(review),
              ),
          const SizedBox(height: 32),
          FoodRecoveryAdminSection(
            api: ServerpodFoodRecoveryAdminApi(widget.appClient),
          ),
        ],
      ),
    );
  }
}

class FoodBridgeAdminStatisticsPanel extends StatelessWidget {
  const FoodBridgeAdminStatisticsPanel({
    super.key,
    required this.statistics,
  });

  final FoodBridgeAdminStatistics statistics;

  @override
  Widget build(BuildContext context) {
    final values = <(String, int)>[
      ('Accounts', statistics.totalAccounts),
      ('Donors', statistics.donorAccounts),
      ('Recipients', statistics.recipientAccounts),
      ('Donations', statistics.totalDonations),
      ('Available', statistics.availableDonations),
      ('Pending requests', statistics.pendingRequests),
      ('Approved requests', statistics.approvedRequests),
      ('Delivered', statistics.deliveredDonations),
    ];
    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: [
        for (final (label, value) in values)
          SizedBox(
            width: 170,
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '$value',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        color: const Color(0xFF287A52),
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(label),
                  ],
                ),
              ),
            ),
          ),
      ],
    );
  }
}

class _NgoReviewCard extends StatelessWidget {
  const _NgoReviewCard({
    required this.review,
    required this.isUpdating,
    required this.onApprove,
    required this.onReject,
  });

  final FoodBridgeNgoReviewItem review;
  final bool isUpdating;
  final VoidCallback onApprove;
  final VoidCallback onReject;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              review.organizationName,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                color: const Color(0xFF26372E),
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 8),
            Text('Applicant: ${review.applicantName}'),
            Text(
              '${review.accountRole == FoodBridgeAccountRole.donor ? 'Donor' : 'Recipient'} · ${_organizationTypeLabel(review.organizationType)}',
            ),
            if (review.email != null) Text('Email: ${review.email}'),
            Text('Location: ${review.city}, ${review.state}'),
            const SizedBox(height: 14),
            Wrap(
              spacing: 10,
              children: [
                FilledButton.icon(
                  onPressed: isUpdating ? null : onApprove,
                  icon: const Icon(Icons.verified_outlined),
                  label: const Text('Approve'),
                ),
                OutlinedButton.icon(
                  onPressed: isUpdating ? null : onReject,
                  icon: const Icon(Icons.close),
                  label: const Text('Reject'),
                ),
              ],
            ),
            if (isUpdating) ...[
              const SizedBox(height: 10),
              const LinearProgressIndicator(),
            ],
          ],
        ),
      ),
    );
  }

  String _organizationTypeLabel(
    FoodBridgeOrganizationType type,
  ) => switch (type) {
    FoodBridgeOrganizationType.restaurant => 'Restaurant',
    FoodBridgeOrganizationType.hostel => 'Hostel',
    FoodBridgeOrganizationType.household => 'Household',
    FoodBridgeOrganizationType.weddingFunctionHall => 'Wedding / Function Hall',
    FoodBridgeOrganizationType.ngo => 'NGO',
    FoodBridgeOrganizationType.orphanage => 'Orphanage',
    FoodBridgeOrganizationType.oldAgeHome => 'Old-age home',
    FoodBridgeOrganizationType.charityOrganization => 'Charity organization',
    FoodBridgeOrganizationType.other => 'Other',
  };
}

class _AdminErrorNotice extends StatelessWidget {
  const _AdminErrorNotice({required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Theme.of(context).colorScheme.errorContainer,
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(message),
            const SizedBox(height: 12),
            TextButton.icon(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh),
              label: const Text('Try again'),
            ),
          ],
        ),
      ),
    );
  }
}
