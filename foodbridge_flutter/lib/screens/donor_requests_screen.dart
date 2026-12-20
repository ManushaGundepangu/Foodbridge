// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:foodbridge_client/foodbridge_client.dart';

import 'food_recovery_screens.dart';

class DonorRequestsScreen extends StatefulWidget {
  const DonorRequestsScreen({
    super.key,
    required this.loadRequests,
    required this.loadVolunteers,
    required this.approveRequest,
    required this.rejectRequest,
    required this.assignVolunteer,
    required this.markPickedUp,
    this.loadRejectionReports,
  });

  final Future<List<FoodDonationRequestView>> Function() loadRequests;
  final Future<List<FoodBridgeVolunteerView>> Function() loadVolunteers;
  final Future<void> Function(int requestId) approveRequest;
  final Future<void> Function(int requestId) rejectRequest;
  final Future<void> Function(int requestId, int volunteerProfileId)
  assignVolunteer;
  final Future<void> Function(int requestId) markPickedUp;
  final Future<List<FoodRecoveryUserReportView>> Function()?
  loadRejectionReports;

  @override
  State<DonorRequestsScreen> createState() => _DonorRequestsScreenState();
}

class _DonorRequestsScreenState extends State<DonorRequestsScreen> {
  bool _isLoading = true;
  Object? _loadError;
  List<FoodDonationRequestView> _requests = [];
  final Set<int> _updatingRequests = {};

  @override
  void initState() {
    super.initState();
    _loadRequests();
  }

  Future<void> _loadRequests() async {
    setState(() {
      _isLoading = true;
      _loadError = null;
    });
    try {
      final requests = await widget.loadRequests();
      if (!mounted) return;
      setState(() {
        _requests = requests;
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

  Future<void> _reviewRequest(
    FoodDonationRequestView request, {
    required bool approve,
  }) async {
    setState(() => _updatingRequests.add(request.requestId));
    try {
      if (approve) {
        await widget.approveRequest(request.requestId);
      } else {
        await widget.rejectRequest(request.requestId);
      }
      if (!mounted) return;
      setState(() => _updatingRequests.remove(request.requestId));
      await _loadRequests();
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(approve ? 'Request approved.' : 'Request rejected.'),
        ),
      );
    } catch (error) {
      if (!mounted) return;
      setState(() => _updatingRequests.remove(request.requestId));
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Could not review this request: $error')),
      );
    }
  }

  Future<void> _updateFulfilment(FoodDonationRequestView request) async {
    setState(() => _updatingRequests.add(request.requestId));
    try {
      await widget.markPickedUp(request.requestId);
      if (!mounted) return;
      setState(() => _updatingRequests.remove(request.requestId));
      await _loadRequests();
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Request marked picked up.')),
      );
    } catch (error) {
      if (!mounted) return;
      setState(() => _updatingRequests.remove(request.requestId));
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Could not update this request: $error')),
      );
    }
  }

  Future<void> _assignVolunteer(FoodDonationRequestView request) async {
    try {
      final volunteers = await widget.loadVolunteers();
      if (!mounted) return;
      if (volunteers.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('No volunteer profiles are available to assign.'),
          ),
        );
        return;
      }
      final volunteer = await showDialog<FoodBridgeVolunteerView>(
        context: context,
        builder: (context) => _VolunteerAssignmentDialog(
          volunteers: volunteers,
          assignedProfileId: request.assignedVolunteerProfileId,
        ),
      );
      if (!mounted) return;
      if (volunteer == null) return;
      setState(() => _updatingRequests.add(request.requestId));
      await widget.assignVolunteer(request.requestId, volunteer.profileId);
      if (!mounted) return;
      setState(() => _updatingRequests.remove(request.requestId));
      await _loadRequests();
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Assigned ${volunteer.fullName}.')),
      );
    } catch (error) {
      if (!mounted) return;
      setState(() => _updatingRequests.remove(request.requestId));
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Could not assign a volunteer: $error')),
      );
    }
  }

  Future<void> _openRejectionReports() async {
    final loadReports = widget.loadRejectionReports;
    if (loadReports == null) return;
    await Navigator.of(context).push<void>(
      MaterialPageRoute(
        builder: (_) => FoodRecoveryUpdatesScreen(
          loadReports: loadReports,
          title: 'Food-safety reports',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Incoming requests'),
        actions: [
          if (widget.loadRejectionReports != null)
            IconButton(
              key: const ValueKey('donor-food-safety-reports-button'),
              tooltip: 'Food-safety reports',
              onPressed: _openRejectionReports,
              icon: const Icon(Icons.report_outlined),
            ),
          IconButton(
            tooltip: 'Refresh requests',
            onPressed: _loadRequests,
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _loadError != null
          ? _DonorRequestsError(error: _loadError!, onRetry: _loadRequests)
          : _requests.isEmpty
          ? const Center(
              child: Padding(
                padding: EdgeInsets.all(24),
                child: Text('You have no food requests yet.'),
              ),
            )
          : RefreshIndicator(
              onRefresh: _loadRequests,
              child: ListView.builder(
                padding: const EdgeInsets.all(20),
                itemCount: _requests.length,
                itemBuilder: (context, index) {
                  final request = _requests[index];
                  return Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 820),
                      child: _DonorRequestCard(
                        request: request,
                        isUpdating: _updatingRequests.contains(
                          request.requestId,
                        ),
                        onApprove:
                            request.status == RecipientFoodRequestStatus.pending
                            ? () => _reviewRequest(request, approve: true)
                            : null,
                        onReject:
                            request.status == RecipientFoodRequestStatus.pending
                            ? () => _reviewRequest(request, approve: false)
                            : null,
                        onPickedUp:
                            request.status ==
                                RecipientFoodRequestStatus.approved
                            ? () => _updateFulfilment(request)
                            : null,
                        onAssignVolunteer:
                            request.status ==
                                    RecipientFoodRequestStatus.approved ||
                                request.status ==
                                    RecipientFoodRequestStatus.pickedUp
                            ? () => _assignVolunteer(request)
                            : null,
                        assignedVolunteerName: request.assignedVolunteerName,
                      ),
                    ),
                  );
                },
              ),
            ),
    );
  }
}

class _DonorRequestCard extends StatelessWidget {
  const _DonorRequestCard({
    required this.request,
    required this.isUpdating,
    required this.onApprove,
    required this.onReject,
    required this.onPickedUp,
    required this.onAssignVolunteer,
    required this.assignedVolunteerName,
  });

  final FoodDonationRequestView request;
  final bool isUpdating;
  final VoidCallback? onApprove;
  final VoidCallback? onReject;
  final VoidCallback? onPickedUp;
  final VoidCallback? onAssignVolunteer;
  final String? assignedVolunteerName;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    request.donationName,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: const Color(0xFF26372E),
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                Chip(label: Text(_requestStatusLabel(request.status))),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              '${request.recipientName} · ${request.recipientOrganizationName}',
            ),
            const SizedBox(height: 4),
            Text(
              'Requested ${_formatQuantity(request.requestedQuantity)} ${_quantityUnitLabel(request.quantityUnit)}',
            ),
            if (request.message != null && request.message!.isNotEmpty) ...[
              const SizedBox(height: 8),
              Text('Message: ${request.message}'),
            ],
            if (isUpdating) ...[
              const SizedBox(height: 12),
              const LinearProgressIndicator(),
            ] else if (onApprove != null && onReject != null) ...[
              const SizedBox(height: 12),
              Wrap(
                spacing: 10,
                runSpacing: 8,
                children: [
                  FilledButton.icon(
                    key: ValueKey('approve-request-${request.requestId}'),
                    onPressed: onApprove,
                    icon: const Icon(Icons.check),
                    label: const Text('Approve'),
                  ),
                  OutlinedButton.icon(
                    key: ValueKey('reject-request-${request.requestId}'),
                    onPressed: onReject,
                    icon: const Icon(Icons.close),
                    label: const Text('Reject'),
                  ),
                ],
              ),
            ] else if (onPickedUp != null || onAssignVolunteer != null) ...[
              const SizedBox(height: 12),
              if (assignedVolunteerName != null)
                Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Text('Assigned volunteer: $assignedVolunteerName'),
                ),
              Wrap(
                spacing: 10,
                runSpacing: 8,
                children: [
                  if (onPickedUp != null)
                    FilledButton.icon(
                      onPressed: onPickedUp,
                      icon: const Icon(Icons.check_circle_outline),
                      label: const Text('Mark as picked up'),
                    ),
                  if (onAssignVolunteer != null)
                    OutlinedButton.icon(
                      onPressed: onAssignVolunteer,
                      icon: const Icon(Icons.person_add_alt_1_outlined),
                      label: Text(
                        assignedVolunteerName == null
                            ? 'Assign volunteer'
                            : 'Change volunteer',
                      ),
                    ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _VolunteerAssignmentDialog extends StatefulWidget {
  const _VolunteerAssignmentDialog({
    required this.volunteers,
    required this.assignedProfileId,
  });

  final List<FoodBridgeVolunteerView> volunteers;
  final int? assignedProfileId;

  @override
  State<_VolunteerAssignmentDialog> createState() =>
      _VolunteerAssignmentDialogState();
}

class _VolunteerAssignmentDialogState
    extends State<_VolunteerAssignmentDialog> {
  late int? _selectedProfileId = widget.assignedProfileId;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Assign a volunteer'),
      content: DropdownButtonFormField<int>(
        initialValue: _selectedProfileId,
        decoration: const InputDecoration(
          labelText: 'Volunteer',
          border: OutlineInputBorder(),
        ),
        items: [
          for (final volunteer in widget.volunteers)
            DropdownMenuItem(
              value: volunteer.profileId,
              child: Text(volunteer.fullName),
            ),
        ],
        onChanged: (value) => setState(() => _selectedProfileId = value),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: _selectedProfileId == null
              ? null
              : () {
                  final selected = widget.volunteers.firstWhere(
                    (volunteer) => volunteer.profileId == _selectedProfileId,
                  );
                  Navigator.pop(context, selected);
                },
          child: const Text('Assign'),
        ),
      ],
    );
  }
}

class _DonorRequestsError extends StatelessWidget {
  const _DonorRequestsError({required this.error, required this.onRetry});

  final Object error;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Could not load incoming requests: $error'),
            const SizedBox(height: 12),
            OutlinedButton.icon(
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

String _requestStatusLabel(RecipientFoodRequestStatus status) =>
    switch (status) {
      RecipientFoodRequestStatus.pending => 'Pending',
      RecipientFoodRequestStatus.approved => 'Approved',
      RecipientFoodRequestStatus.pickedUp => 'Picked up',
      RecipientFoodRequestStatus.delivered => 'Delivered',
      RecipientFoodRequestStatus.rejected => 'Rejected',
      RecipientFoodRequestStatus.cancelled => 'Cancelled',
    };

String _quantityUnitLabel(FoodQuantityUnit unit) => switch (unit) {
  FoodQuantityUnit.meals => 'meals',
  FoodQuantityUnit.kilograms => 'kg',
  FoodQuantityUnit.packets => 'packets',
};

String _formatQuantity(double quantity) =>
    quantity == quantity.truncateToDouble()
    ? quantity.toInt().toString()
    : quantity.toString();
