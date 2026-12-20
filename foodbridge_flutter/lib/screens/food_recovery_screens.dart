// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:foodbridge_client/foodbridge_client.dart';

import '../food_recovery_api.dart';

class FoodRejectionReportScreen extends StatefulWidget {
  const FoodRejectionReportScreen({
    super.key,
    required this.api,
    required this.request,
    this.existingReport,
  });

  final FoodRecoveryApi api;
  final RecipientFoodRequestView request;
  final FoodRecoveryUserReportView? existingReport;

  @override
  State<FoodRejectionReportScreen> createState() =>
      _FoodRejectionReportScreenState();
}

class _FoodRejectionReportScreenState extends State<FoodRejectionReportScreen> {
  final _formKey = GlobalKey<FormState>();
  late FoodRejectionReason _reason =
      widget.existingReport?.reason ?? FoodRejectionReason.otherSafetyConcern;
  late final _descriptionController = TextEditingController(
    text: widget.existingReport?.description,
  );
  late final _photoController = TextEditingController(
    text: widget.existingReport?.photoReference,
  );
  bool _isSubmitting = false;
  Object? _error;

  @override
  void dispose() {
    _descriptionController.dispose();
    _photoController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() {
      _isSubmitting = true;
      _error = null;
    });
    try {
      final existing = widget.existingReport;
      if (existing == null) {
        await widget.api.submitRejectionReport(
          recipientFoodRequestId: widget.request.requestId,
          reason: _reason,
          description: _descriptionController.text,
          photoReference: _photoController.text,
        );
      } else {
        await widget.api.updateMyRejectionReport(
          reportId: existing.reportId,
          reason: _reason,
          description: _descriptionController.text,
          photoReference: _photoController.text,
        );
      }
      if (!mounted) return;
      Navigator.of(context).pop(true);
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _error = error;
        _isSubmitting = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.existingReport == null
              ? 'Report a food problem'
              : 'Update your report',
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 680),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.request.donationName,
                      style: Theme.of(context).textTheme.headlineSmall
                          ?.copyWith(
                            color: const Color(0xFF26372E),
                            fontWeight: FontWeight.w700,
                          ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Report an issue with your approved or received food. A FoodBridge administrator will review it.',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 20),
                    DropdownButtonFormField<FoodRejectionReason>(
                      key: const ValueKey('rejection-reason-field'),
                      initialValue: _reason,
                      decoration: const InputDecoration(
                        labelText: 'Problem',
                        border: OutlineInputBorder(),
                      ),
                      items: [
                        for (final reason in FoodRejectionReason.values)
                          DropdownMenuItem(
                            value: reason,
                            child: Text(_rejectionReasonLabel(reason)),
                          ),
                      ],
                      onChanged: _isSubmitting
                          ? null
                          : (value) {
                              if (value != null) {
                                setState(() => _reason = value);
                              }
                            },
                    ),
                    const SizedBox(height: 14),
                    TextFormField(
                      key: const ValueKey('rejection-description-field'),
                      controller: _descriptionController,
                      maxLength: 2000,
                      minLines: 4,
                      maxLines: 7,
                      decoration: const InputDecoration(
                        labelText: 'What happened?',
                        hintText:
                            'Describe the problem and any safety concern.',
                        border: OutlineInputBorder(),
                        alignLabelWithHint: true,
                      ),
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return 'Describe the problem.';
                        }
                        if (value.trim().length > 2000) {
                          return 'Keep feedback to 2,000 characters or fewer.';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 14),
                    TextFormField(
                      key: const ValueKey('rejection-photo-reference-field'),
                      controller: _photoController,
                      keyboardType: TextInputType.url,
                      decoration: const InputDecoration(
                        labelText: 'Photo link (optional)',
                        hintText: 'https://…',
                        helperText: 'Use a secure HTTPS link if you have one.',
                        border: OutlineInputBorder(),
                      ),
                      validator: (value) {
                        final normalized = value?.trim() ?? '';
                        if (normalized.isEmpty) return null;
                        final uri = Uri.tryParse(normalized);
                        if (normalized.length > 500 ||
                            uri == null ||
                            uri.scheme != 'https' ||
                            uri.host.isEmpty) {
                          return 'Enter a valid HTTPS link of 500 characters or fewer.';
                        }
                        return null;
                      },
                    ),
                    if (_error != null) ...[
                      const SizedBox(height: 14),
                      _RecoveryError(
                        message: 'Could not save your report: $_error',
                      ),
                    ],
                    const SizedBox(height: 18),
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton.icon(
                        key: const ValueKey('submit-rejection-report-button'),
                        onPressed: _isSubmitting ? null : _submit,
                        icon: _isSubmitting
                            ? const SizedBox.square(
                                dimension: 18,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                ),
                              )
                            : const Icon(Icons.report_outlined),
                        label: Text(
                          _isSubmitting ? 'Saving report…' : 'Send report',
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      'FoodBridge will review the report before any recovery route is selected.',
                      style: TextStyle(color: Color(0xFF69756C)),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class FoodRecoveryUpdatesScreen extends StatefulWidget {
  const FoodRecoveryUpdatesScreen({
    super.key,
    required this.loadReports,
    required this.title,
  });

  final Future<List<FoodRecoveryUserReportView>> Function() loadReports;
  final String title;

  @override
  State<FoodRecoveryUpdatesScreen> createState() =>
      _FoodRecoveryUpdatesScreenState();
}

class _FoodRecoveryUpdatesScreenState extends State<FoodRecoveryUpdatesScreen> {
  bool _isLoading = true;
  Object? _error;
  List<FoodRecoveryUserReportView> _reports = [];

  @override
  void initState() {
    super.initState();
    _loadReports();
  }

  Future<void> _loadReports() async {
    setState(() {
      _isLoading = true;
      _error = null;
    });
    try {
      final reports = await widget.loadReports();
      if (!mounted) return;
      setState(() {
        _reports = reports;
        _isLoading = false;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _error = error;
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        actions: [
          IconButton(
            tooltip: 'Refresh updates',
            onPressed: _loadReports,
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _error != null
          ? _RecoveryError(
              message: 'Could not load food-safety updates: $_error',
              onRetry: _loadReports,
            )
          : _reports.isEmpty
          ? const Center(
              child: Text('There are no food-safety reports to show.'),
            )
          : RefreshIndicator(
              onRefresh: _loadReports,
              child: ListView.builder(
                padding: const EdgeInsets.all(20),
                itemCount: _reports.length,
                itemBuilder: (context, index) {
                  final report = _reports[index];
                  return Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 760),
                      child: _UserReportCard(report: report),
                    ),
                  );
                },
              ),
            ),
    );
  }
}

class _UserReportCard extends StatelessWidget {
  const _UserReportCard({required this.report});

  final FoodRecoveryUserReportView report;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              report.donationName,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: const Color(0xFF26372E),
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 8),
            Chip(
              label: Text(_reportStatusLabel(report.status)),
              avatar: const Icon(Icons.shield_outlined, size: 18),
            ),
            Text('Problem: ${_rejectionReasonLabel(report.reason)}'),
            const SizedBox(height: 4),
            Text(report.description),
            if (report.recipientName.isNotEmpty)
              Text(
                'Reported by ${report.recipientName} · ${report.recipientOrganizationName}',
              ),
            if (report.outcome != null) ...[
              const SizedBox(height: 8),
              Text('Final outcome: ${_outcomeLabel(report.outcome!)}'),
              if (report.outcomeNotes != null) Text(report.outcomeNotes!),
            ],
          ],
        ),
      ),
    );
  }
}

class FoodRecoveryPartnerScreen extends StatefulWidget {
  const FoodRecoveryPartnerScreen({
    super.key,
    required this.api,
  });

  final FoodRecoveryApi api;

  @override
  State<FoodRecoveryPartnerScreen> createState() =>
      _FoodRecoveryPartnerScreenState();
}

class _FoodRecoveryPartnerScreenState extends State<FoodRecoveryPartnerScreen> {
  bool _isLoading = true;
  Object? _error;
  List<FoodRecoveryPartnerOfferView> _offers = [];
  final Set<int> _busyOffers = {};

  @override
  void initState() {
    super.initState();
    _loadOffers();
  }

  Future<void> _loadOffers() async {
    setState(() {
      _isLoading = true;
      _error = null;
    });
    try {
      final offers = await widget.api.getMyRecoveryOffers();
      if (!mounted) return;
      setState(() {
        _offers = offers;
        _isLoading = false;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _error = error;
        _isLoading = false;
      });
    }
  }

  Future<void> _respond(
    FoodRecoveryPartnerOfferView offer, {
    required bool accept,
  }) async {
    final controller = TextEditingController();
    final response = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          accept ? 'Accept recovery offer?' : 'Reject recovery offer?',
        ),
        content: TextField(
          controller: controller,
          minLines: 2,
          maxLines: 4,
          decoration: const InputDecoration(
            labelText: 'Response (required)',
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, controller.text),
            child: Text(accept ? 'Accept offer' : 'Reject offer'),
          ),
        ],
      ),
    );
    controller.dispose();
    if (response == null || response.trim().isEmpty) return;
    await _runOfferAction(
      offer.offerId,
      () => widget.api.respondToRecoveryOffer(
        offerId: offer.offerId,
        accept: accept,
        response: response,
      ),
      successMessage: accept
          ? 'Offer accepted. This quantity is now allocated to your organization.'
          : 'Offer rejected.',
    );
  }

  Future<void> _markCollected(FoodRecoveryPartnerOfferView offer) async {
    final controller = TextEditingController();
    final notes = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Confirm collection'),
        content: TextField(
          controller: controller,
          minLines: 2,
          maxLines: 4,
          decoration: const InputDecoration(
            labelText: 'Collection details (required)',
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, controller.text),
            child: const Text('Confirm collection'),
          ),
        ],
      ),
    );
    controller.dispose();
    if (notes == null || notes.trim().isEmpty) return;
    await _runOfferAction(
      offer.offerId,
      () => widget.api.markOfferCollected(
        offerId: offer.offerId,
        collectionNotes: notes,
      ),
      successMessage: 'Collection recorded.',
    );
  }

  Future<void> _runOfferAction(
    int offerId,
    Future<Object> Function() action, {
    required String successMessage,
  }) async {
    setState(() => _busyOffers.add(offerId));
    try {
      await action();
      if (!mounted) return;
      setState(() => _busyOffers.remove(offerId));
      await _loadOffers();
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(successMessage)));
    } catch (error) {
      if (!mounted) return;
      setState(() => _busyOffers.remove(offerId));
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Could not update recovery offer: $error')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: _loadOffers,
      child: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 900),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          'Recovery offers',
                          style: Theme.of(context).textTheme.headlineSmall
                              ?.copyWith(
                                color: const Color(0xFF26372E),
                                fontWeight: FontWeight.w700,
                              ),
                        ),
                      ),
                      IconButton(
                        tooltip: 'Refresh offers',
                        onPressed: _loadOffers,
                        icon: const Icon(Icons.refresh),
                      ),
                    ],
                  ),
                  const Text(
                    'Offers sent by FoodBridge administrators appear here. Accepting an offer allocates its quantity to your organization.',
                  ),
                  const SizedBox(height: 16),
                  if (_isLoading)
                    const Center(child: CircularProgressIndicator())
                  else if (_error != null)
                    _RecoveryError(
                      message: 'Could not load recovery offers: $_error',
                      onRetry: _loadOffers,
                    )
                  else if (_offers.isEmpty)
                    const Card(
                      child: Padding(
                        padding: EdgeInsets.all(20),
                        child: Text('There are no recovery offers right now.'),
                      ),
                    )
                  else
                    for (final offer in _offers)
                      _PartnerOfferCard(
                        offer: offer,
                        isBusy: _busyOffers.contains(offer.offerId),
                        onAccept:
                            offer.status == FoodRecoveryOfferStatus.offered
                            ? () => _respond(offer, accept: true)
                            : null,
                        onReject:
                            offer.status == FoodRecoveryOfferStatus.offered
                            ? () => _respond(offer, accept: false)
                            : null,
                        onCollected:
                            offer.status == FoodRecoveryOfferStatus.accepted
                            ? () => _markCollected(offer)
                            : null,
                      ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PartnerOfferCard extends StatelessWidget {
  const _PartnerOfferCard({
    required this.offer,
    required this.isBusy,
    required this.onAccept,
    required this.onReject,
    required this.onCollected,
  });

  final FoodRecoveryPartnerOfferView offer;
  final bool isBusy;
  final VoidCallback? onAccept;
  final VoidCallback? onReject;
  final VoidCallback? onCollected;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              offer.donationName,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: const Color(0xFF26372E),
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 8),
            Chip(label: Text(_offerStatusLabel(offer.status))),
            Text(
              '${_formatQuantity(offer.quantity)} ${_quantityUnitLabel(offer.quantityUnit)} · ${_partnerCategoryLabel(offer.partnerCategory)}',
            ),
            Text('Reported issue: ${_rejectionReasonLabel(offer.reason)}'),
            Text(
              'Safety assessment: ${_safetyAssessmentLabel(offer.safetyAssessment)}',
            ),
            const SizedBox(height: 4),
            Text(offer.suitabilityNotes),
            const SizedBox(height: 8),
            Text('Collection address: ${offer.pickupAddress}'),
            if (offer.pickupInstructions != null)
              Text('Collection instructions: ${offer.pickupInstructions}'),
            Text(
              'Safe-to-consume date: ${_formatDateTime(offer.expiresAt)}',
            ),
            if (offer.response != null)
              Text('Your response: ${offer.response}'),
            if (offer.collectionNotes != null)
              Text('Collection record: ${offer.collectionNotes}'),
            if (isBusy) ...[
              const SizedBox(height: 10),
              const LinearProgressIndicator(),
            ] else if (onAccept != null && onReject != null) ...[
              const SizedBox(height: 12),
              Wrap(
                spacing: 10,
                children: [
                  FilledButton(
                    onPressed: onAccept,
                    child: const Text('Accept'),
                  ),
                  OutlinedButton(
                    onPressed: onReject,
                    child: const Text('Reject'),
                  ),
                ],
              ),
            ] else if (onCollected != null) ...[
              const SizedBox(height: 12),
              FilledButton.icon(
                onPressed: onCollected,
                icon: const Icon(Icons.inventory_2_outlined),
                label: const Text('Mark collected'),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _RecoveryError extends StatelessWidget {
  const _RecoveryError({required this.message, this.onRetry});

  final String message;
  final VoidCallback? onRetry;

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
            if (onRetry != null) ...[
              const SizedBox(height: 10),
              TextButton.icon(
                onPressed: onRetry,
                icon: const Icon(Icons.refresh),
                label: const Text('Try again'),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

String _rejectionReasonLabel(FoodRejectionReason reason) => switch (reason) {
  FoodRejectionReason.spoiledFood => 'Spoiled food',
  FoodRejectionReason.badSmell => 'Bad smell',
  FoodRejectionReason.damagedPackaging => 'Damaged packaging',
  FoodRejectionReason.otherSafetyConcern => 'Other safety concern',
};

String _reportStatusLabel(FoodRejectionReportStatus status) => switch (status) {
  FoodRejectionReportStatus.pending => 'Awaiting administrator review',
  FoodRejectionReportStatus.awaitingRecovery => 'Finding a recovery partner',
  FoodRejectionReportStatus.inRecovery => 'Recovery in progress',
  FoodRejectionReportStatus.resolved => 'Resolved',
  FoodRejectionReportStatus.dismissed => 'Closed after review',
};

String _offerStatusLabel(FoodRecoveryOfferStatus status) => switch (status) {
  FoodRecoveryOfferStatus.offered => 'Response needed',
  FoodRecoveryOfferStatus.accepted => 'Accepted · collection needed',
  FoodRecoveryOfferStatus.rejected => 'Rejected',
  FoodRecoveryOfferStatus.withdrawn =>
    'Withdrawn · quantity allocated elsewhere',
  FoodRecoveryOfferStatus.collected => 'Collected · awaiting final outcome',
  FoodRecoveryOfferStatus.completed => 'Completed',
};

String _partnerCategoryLabel(FoodRecoveryPartnerCategory category) =>
    switch (category) {
      FoodRecoveryPartnerCategory.animalFeedDairyFarm =>
        'Animal-feed / dairy farm',
      FoodRecoveryPartnerCategory.biogasCompost => 'Biogas / compost',
      FoodRecoveryPartnerCategory.authorizedWasteTreatment =>
        'Authorized waste treatment',
    };

String _safetyAssessmentLabel(FoodRecoverySafetyAssessment assessment) =>
    switch (assessment) {
      FoodRecoverySafetyAssessment.suitableForAnimalFeed =>
        'Explicitly suitable for animal feed',
      FoodRecoverySafetyAssessment.suitableForBiogasCompost =>
        'Suitable for biogas / compost',
      FoodRecoverySafetyAssessment.unsafeForWasteTreatment =>
        'Unsafe for recovery · authorized waste treatment only',
    };

String _outcomeLabel(FoodRecoveryOutcome outcome) => switch (outcome) {
  FoodRecoveryOutcome.animalFeed => 'Animal feed',
  FoodRecoveryOutcome.biogas => 'Biogas',
  FoodRecoveryOutcome.compost => 'Compost',
  FoodRecoveryOutcome.authorizedWasteTreatment => 'Authorized waste treatment',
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

String _formatDateTime(DateTime value) {
  final local = value.toLocal();
  final hour = local.hour % 12 == 0 ? 12 : local.hour % 12;
  final minute = local.minute.toString().padLeft(2, '0');
  final period = local.hour < 12 ? 'AM' : 'PM';
  return '${local.year}-${local.month.toString().padLeft(2, '0')}-${local.day.toString().padLeft(2, '0')} $hour:$minute $period';
}
