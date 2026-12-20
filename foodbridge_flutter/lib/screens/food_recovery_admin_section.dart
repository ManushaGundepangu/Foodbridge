// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:foodbridge_client/foodbridge_client.dart';

import '../food_recovery_admin_api.dart';

class FoodRecoveryAdminSection extends StatefulWidget {
  const FoodRecoveryAdminSection({
    super.key,
    required this.api,
  });

  final FoodRecoveryAdminApi api;

  @override
  State<FoodRecoveryAdminSection> createState() =>
      _FoodRecoveryAdminSectionState();
}

class _FoodRecoveryAdminSectionState extends State<FoodRecoveryAdminSection> {
  final _emailController = TextEditingController();
  FoodRecoveryPartnerCategory _newPartnerCategory =
      FoodRecoveryPartnerCategory.animalFeedDairyFarm;
  bool _isLoading = true;
  bool _isRegistering = false;
  Object? _loadError;
  List<FoodRecoveryAdminReportView> _reports = [];
  List<FoodRecoveryPartnerView> _partners = [];
  List<FoodRecoveryCaseView> _cases = [];
  final Set<int> _busyIds = {};

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    setState(() {
      _isLoading = true;
      _loadError = null;
    });
    try {
      final reports = await widget.api.getReports();
      final partners = await widget.api.getPartners();
      final cases = await widget.api.getRecoveryCases();
      if (!mounted) return;
      setState(() {
        _reports = reports;
        _partners = partners;
        _cases = cases;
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

  Future<void> _registerPartner() async {
    final email = _emailController.text.trim();
    if (email.isEmpty) {
      _showMessage('Enter the email of an existing FoodBridge account.');
      return;
    }
    setState(() => _isRegistering = true);
    try {
      await widget.api.registerPartner(
        email: email,
        category: _newPartnerCategory,
      );
      if (!mounted) return;
      _emailController.clear();
      setState(() => _isRegistering = false);
      await _load();
      if (!mounted) return;
      _showMessage(
        'Partner registered. Verify the partner before sending offers.',
      );
    } catch (error) {
      if (!mounted) return;
      setState(() => _isRegistering = false);
      _showMessage('Could not register partner: $error');
    }
  }

  Future<void> _setPartnerStatus(FoodRecoveryPartnerView partner) async {
    final shouldActivate = !partner.isVerified || !partner.isActive;
    setState(() => _busyIds.add(partner.partnerId));
    try {
      await widget.api.setPartnerStatus(
        partnerId: partner.partnerId,
        isVerified: shouldActivate,
        isActive: shouldActivate,
      );
      if (!mounted) return;
      setState(() => _busyIds.remove(partner.partnerId));
      await _load();
      if (!mounted) return;
      _showMessage(shouldActivate ? 'Partner verified.' : 'Partner suspended.');
    } catch (error) {
      if (!mounted) return;
      setState(() => _busyIds.remove(partner.partnerId));
      _showMessage('Could not update partner: $error');
    }
  }

  Future<void> _reviewReport(FoodRecoveryAdminReportView report) async {
    final notesController = TextEditingController();
    final addressController = TextEditingController();
    final instructionsController = TextEditingController();
    var assessment = FoodRecoverySafetyAssessment.suitableForBiogasCompost;
    final result =
        await showDialog<
          ({
            FoodRecoverySafetyAssessment assessment,
            String notes,
            String address,
            String? instructions,
          })
        >(
          context: context,
          builder: (context) => StatefulBuilder(
            builder: (context, setDialogState) => AlertDialog(
              title: const Text('Assess the reported food'),
              content: SizedBox(
                width: 520,
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Text(
                        'Do not assume reported food is safe for animal feed. Unsafe material can only be offered to an authorized waste-treatment partner.',
                      ),
                      const SizedBox(height: 14),
                      DropdownButtonFormField<FoodRecoverySafetyAssessment>(
                        initialValue: assessment,
                        isExpanded: true,
                        decoration: const InputDecoration(
                          labelText: 'Safety assessment',
                          border: OutlineInputBorder(),
                        ),
                        items: [
                          for (final option
                              in FoodRecoverySafetyAssessment.values)
                            DropdownMenuItem(
                              value: option,
                              child: Text(
                                _safetyAssessmentLabel(option),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                        ],
                        onChanged: (value) {
                          if (value != null) {
                            setDialogState(() => assessment = value);
                          }
                        },
                      ),
                      const SizedBox(height: 12),
                      TextField(
                        controller: notesController,
                        minLines: 3,
                        maxLines: 5,
                        decoration: const InputDecoration(
                          labelText: 'Assessment evidence and notes (required)',
                          border: OutlineInputBorder(),
                        ),
                      ),
                      const SizedBox(height: 12),
                      TextField(
                        controller: addressController,
                        decoration: const InputDecoration(
                          labelText: 'Current collection address (required)',
                          hintText: 'Confirm where the material is now',
                          border: OutlineInputBorder(),
                        ),
                      ),
                      const SizedBox(height: 12),
                      TextField(
                        controller: instructionsController,
                        minLines: 2,
                        maxLines: 3,
                        decoration: const InputDecoration(
                          labelText: 'Collection instructions (optional)',
                          border: OutlineInputBorder(),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Cancel'),
                ),
                FilledButton(
                  key: const ValueKey('assess-rejection-report-button'),
                  onPressed: () => Navigator.pop(
                    context,
                    (
                      assessment: assessment,
                      notes: notesController.text,
                      address: addressController.text,
                      instructions: instructionsController.text,
                    ),
                  ),
                  child: const Text('Save assessment'),
                ),
              ],
            ),
          ),
        );
    notesController.dispose();
    addressController.dispose();
    instructionsController.dispose();
    if (result == null) return;
    await _runAdminAction(
      report.reportId,
      () => widget.api.reviewReport(
        reportId: report.reportId,
        safetyAssessment: result.assessment,
        suitabilityNotes: result.notes,
        collectionAddress: result.address,
        collectionInstructions: result.instructions,
      ),
      successMessage: 'Report assessed. Choose verified partners to notify.',
    );
  }

  Future<void> _dismissReport(FoodRecoveryAdminReportView report) async {
    final notesController = TextEditingController();
    final notes = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Close this report?'),
        content: TextField(
          controller: notesController,
          minLines: 2,
          maxLines: 4,
          decoration: const InputDecoration(
            labelText: 'Decision notes (required)',
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, notesController.text),
            child: const Text('Close report'),
          ),
        ],
      ),
    );
    notesController.dispose();
    if (notes == null || notes.trim().isEmpty) return;
    await _runAdminAction(
      report.reportId,
      () => widget.api.dismissReport(
        reportId: report.reportId,
        notes: notes,
      ),
      successMessage: 'Report closed with an administrative decision recorded.',
    );
  }

  Future<void> _sendOffers(FoodRecoveryCaseView recoveryCase) async {
    final eligiblePartners = _partners
        .where(
          (partner) =>
              partner.isVerified &&
              partner.isActive &&
              !recoveryCase.offers.any(
                (offer) => offer.partnerId == partner.partnerId,
              ),
        )
        .toList();
    if (eligiblePartners.isEmpty) {
      _showMessage(
        'There are no new verified partners available for this case.',
      );
      return;
    }
    var category = _availableCategories(recoveryCase.safetyAssessment).first;
    final selectedPartnerIds = <int>{};
    final selection =
        await showDialog<
          ({FoodRecoveryPartnerCategory category, List<int> partnerIds})
        >(
          context: context,
          builder: (context) => StatefulBuilder(
            builder: (context, setDialogState) {
              final partnersInCategory = eligiblePartners
                  .where((partner) => partner.category == category)
                  .toList();
              return AlertDialog(
                title: const Text('Notify recovery partners'),
                content: SizedBox(
                  width: 520,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      DropdownButtonFormField<FoodRecoveryPartnerCategory>(
                        initialValue: category,
                        decoration: const InputDecoration(
                          labelText: 'Partner category',
                          border: OutlineInputBorder(),
                        ),
                        items: [
                          for (final option in _availableCategories(
                            recoveryCase.safetyAssessment,
                          ))
                            DropdownMenuItem(
                              value: option,
                              child: Text(_partnerCategoryLabel(option)),
                            ),
                        ],
                        onChanged: (value) {
                          if (value != null) {
                            setDialogState(() {
                              category = value;
                              selectedPartnerIds.clear();
                            });
                          }
                        },
                      ),
                      const SizedBox(height: 8),
                      if (partnersInCategory.isEmpty)
                        const Padding(
                          padding: EdgeInsets.all(14),
                          child: Text(
                            'No new verified partners in this category. You can choose a suitable fallback category.',
                          ),
                        )
                      else
                        Flexible(
                          child: ListView(
                            shrinkWrap: true,
                            children: [
                              for (final partner in partnersInCategory)
                                CheckboxListTile(
                                  value: selectedPartnerIds.contains(
                                    partner.partnerId,
                                  ),
                                  title: Text(partner.organizationName),
                                  subtitle: Text(partner.email ?? ''),
                                  onChanged: (selected) {
                                    setDialogState(() {
                                      if (selected == true) {
                                        selectedPartnerIds.add(
                                          partner.partnerId,
                                        );
                                      } else {
                                        selectedPartnerIds.remove(
                                          partner.partnerId,
                                        );
                                      }
                                    });
                                  },
                                ),
                            ],
                          ),
                        ),
                    ],
                  ),
                ),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('Cancel'),
                  ),
                  FilledButton(
                    key: const ValueKey('send-recovery-offers-button'),
                    onPressed: selectedPartnerIds.isEmpty
                        ? null
                        : () => Navigator.pop(
                            context,
                            (
                              category: category,
                              partnerIds: selectedPartnerIds.toList(),
                            ),
                          ),
                    child: const Text('Send offers'),
                  ),
                ],
              );
            },
          ),
        );
    if (selection == null) return;
    await _runAdminAction(
      recoveryCase.caseId,
      () => widget.api.sendOffers(
        caseId: recoveryCase.caseId,
        category: selection.category,
        partnerIds: selection.partnerIds,
      ),
      successMessage:
          'Offer sent. Partners will see it in their recovery-offers screen.',
    );
  }

  Future<void> _recordOutcome(FoodRecoveryCaseView recoveryCase) async {
    final collectedOffer = recoveryCase.offers.firstWhere(
      (offer) => offer.status == FoodRecoveryOfferStatus.collected,
    );
    final allowedOutcomes = switch (collectedOffer.category) {
      FoodRecoveryPartnerCategory.animalFeedDairyFarm => [
        FoodRecoveryOutcome.animalFeed,
      ],
      FoodRecoveryPartnerCategory.biogasCompost => [
        FoodRecoveryOutcome.biogas,
        FoodRecoveryOutcome.compost,
      ],
      FoodRecoveryPartnerCategory.authorizedWasteTreatment => [
        FoodRecoveryOutcome.authorizedWasteTreatment,
      ],
    };
    var outcome = allowedOutcomes.first;
    final notesController = TextEditingController();
    final result =
        await showDialog<({FoodRecoveryOutcome outcome, String notes})>(
          context: context,
          builder: (context) => StatefulBuilder(
            builder: (context, setDialogState) => AlertDialog(
              title: const Text('Record final recovery outcome'),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  DropdownButtonFormField<FoodRecoveryOutcome>(
                    initialValue: outcome,
                    decoration: const InputDecoration(
                      labelText: 'Final outcome',
                      border: OutlineInputBorder(),
                    ),
                    items: [
                      for (final option in allowedOutcomes)
                        DropdownMenuItem(
                          value: option,
                          child: Text(_outcomeLabel(option)),
                        ),
                    ],
                    onChanged: (value) {
                      if (value != null) setDialogState(() => outcome = value);
                    },
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: notesController,
                    minLines: 2,
                    maxLines: 4,
                    decoration: const InputDecoration(
                      labelText: 'Final outcome details (required)',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Cancel'),
                ),
                FilledButton(
                  onPressed: () => Navigator.pop(
                    context,
                    (outcome: outcome, notes: notesController.text),
                  ),
                  child: const Text('Save outcome'),
                ),
              ],
            ),
          ),
        );
    notesController.dispose();
    if (result == null || result.notes.trim().isEmpty) return;
    await _runAdminAction(
      recoveryCase.caseId,
      () => widget.api.recordFinalOutcome(
        caseId: recoveryCase.caseId,
        outcome: result.outcome,
        notes: result.notes,
      ),
      successMessage: 'Final outcome recorded; the report is now resolved.',
    );
  }

  Future<void> _runAdminAction(
    int busyId,
    Future<Object> Function() action, {
    required String successMessage,
  }) async {
    setState(() => _busyIds.add(busyId));
    try {
      await action();
      if (!mounted) return;
      setState(() => _busyIds.remove(busyId));
      await _load();
      if (!mounted) return;
      _showMessage(successMessage);
    } catch (error) {
      if (!mounted) return;
      setState(() => _busyIds.remove(busyId));
      _showMessage('Could not complete administrative action: $error');
    }
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Padding(
        padding: EdgeInsets.all(24),
        child: Center(child: CircularProgressIndicator()),
      );
    }
    if (_loadError != null) {
      return Card(
        color: Theme.of(context).colorScheme.errorContainer,
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Could not load recovery management: $_loadError'),
              TextButton.icon(
                onPressed: _load,
                icon: const Icon(Icons.refresh),
                label: const Text('Try again'),
              ),
            ],
          ),
        ),
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                'Rejected-food recovery',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  color: const Color(0xFF26372E),
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            IconButton(
              tooltip: 'Refresh recovery cases',
              onPressed: _load,
              icon: const Icon(Icons.refresh),
            ),
          ],
        ),
        const Text(
          'Review recipient reports, assess safety, and notify verified recovery or authorized waste-treatment partners.',
        ),
        const SizedBox(height: 16),
        _buildPartnerRegistry(context),
        const SizedBox(height: 20),
        Text(
          'Recipient reports',
          style: Theme.of(context).textTheme.titleLarge,
        ),
        const SizedBox(height: 8),
        if (_reports.isEmpty)
          const Card(
            child: Padding(
              padding: EdgeInsets.all(18),
              child: Text('There are no reported food problems.'),
            ),
          )
        else
          for (final report in _reports) _buildReportCard(report),
        const SizedBox(height: 20),
        Text(
          'Recovery cases and partner responses',
          style: Theme.of(context).textTheme.titleLarge,
        ),
        const SizedBox(height: 8),
        if (_cases.isEmpty)
          const Card(
            child: Padding(
              padding: EdgeInsets.all(18),
              child: Text('No recovery cases have been created.'),
            ),
          )
        else
          for (final recoveryCase in _cases)
            _buildRecoveryCaseCard(recoveryCase),
      ],
    );
  }

  Widget _buildPartnerRegistry(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Verified recovery partners',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 4),
            const Text(
              'Register an existing FoodBridge account, then verify it before sending offers.',
            ),
            const SizedBox(height: 14),
            LayoutBuilder(
              builder: (context, constraints) {
                final fieldWidth = constraints.maxWidth >= 700
                    ? (constraints.maxWidth - 180) / 2
                    : constraints.maxWidth;
                return Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    SizedBox(
                      width: fieldWidth,
                      child: TextField(
                        key: const ValueKey('recovery-partner-email-field'),
                        controller: _emailController,
                        keyboardType: TextInputType.emailAddress,
                        decoration: const InputDecoration(
                          labelText: 'Existing account email',
                          border: OutlineInputBorder(),
                        ),
                      ),
                    ),
                    SizedBox(
                      width: fieldWidth,
                      child:
                          DropdownButtonFormField<FoodRecoveryPartnerCategory>(
                            key: const ValueKey(
                              'recovery-partner-category-field',
                            ),
                            initialValue: _newPartnerCategory,
                            isExpanded: true,
                            decoration: const InputDecoration(
                              labelText: 'Partner category',
                              border: OutlineInputBorder(),
                            ),
                            items: [
                              for (final category
                                  in FoodRecoveryPartnerCategory.values)
                                DropdownMenuItem(
                                  value: category,
                                  child: Text(_partnerCategoryLabel(category)),
                                ),
                            ],
                            onChanged: _isRegistering
                                ? null
                                : (value) {
                                    if (value != null) {
                                      setState(
                                        () => _newPartnerCategory = value,
                                      );
                                    }
                                  },
                          ),
                    ),
                    FilledButton.icon(
                      key: const ValueKey('register-recovery-partner-button'),
                      onPressed: _isRegistering ? null : _registerPartner,
                      icon: _isRegistering
                          ? const SizedBox.square(
                              dimension: 18,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                              ),
                            )
                          : const Icon(Icons.add),
                      label: const Text('Register partner'),
                    ),
                  ],
                );
              },
            ),
            const SizedBox(height: 12),
            if (_partners.isEmpty)
              const Text('No partners are registered yet.')
            else
              for (final partner in _partners)
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(partner.organizationName),
                  subtitle: Text(
                    '${_partnerCategoryLabel(partner.category)} · ${partner.email ?? 'No email'} · ${partner.isVerified && partner.isActive
                        ? 'Verified and active'
                        : partner.isVerified
                        ? 'Suspended'
                        : 'Not verified'}',
                  ),
                  trailing: TextButton(
                    onPressed: _busyIds.contains(partner.partnerId)
                        ? null
                        : () => _setPartnerStatus(partner),
                    child: Text(
                      !partner.isVerified
                          ? 'Verify'
                          : partner.isActive
                          ? 'Suspend'
                          : 'Activate',
                    ),
                  ),
                ),
          ],
        ),
      ),
    );
  }

  Widget _buildReportCard(FoodRecoveryAdminReportView report) {
    final canReview = report.status == FoodRejectionReportStatus.pending;
    return Card(
      key: ValueKey('admin-rejection-report-${report.reportId}'),
      margin: const EdgeInsets.only(bottom: 10),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    report.donationName,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                Chip(label: Text(_reportStatusLabel(report.status))),
              ],
            ),
            Text(
              '${_formatQuantity(report.quantity)} ${_quantityUnitLabel(report.quantityUnit)} · ${_foodCategoryLabel(report.foodCategory)} · ${_foodTypeLabel(report.foodType)}',
            ),
            Text('Donor: ${report.donorOrganizationName}'),
            Text(
              'Recipient: ${report.recipientName} · ${report.recipientOrganizationName}',
            ),
            Text('Reason: ${_rejectionReasonLabel(report.reason)}'),
            const SizedBox(height: 4),
            Text('Feedback: ${report.description}'),
            if (report.photoReference != null)
              SelectableText('Photo reference: ${report.photoReference}'),
            Text(
              'Prepared ${_formatDateTime(report.preparationAt)} · expires ${_formatDateTime(report.expiresAt)}',
            ),
            if (report.decisions.isNotEmpty) ...[
              const SizedBox(height: 8),
              const Text(
                'Administrative decision history',
                style: TextStyle(fontWeight: FontWeight.w700),
              ),
              for (final decision in report.decisions)
                Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: Text(
                    '${_adminActionLabel(decision.action)} · ${decision.decision}${decision.notes == null ? '' : ' — ${decision.notes}'}',
                  ),
                ),
            ],
            if (canReview) ...[
              const SizedBox(height: 12),
              Wrap(
                spacing: 10,
                children: [
                  FilledButton.icon(
                    key: ValueKey('review-rejection-report-${report.reportId}'),
                    onPressed: _busyIds.contains(report.reportId)
                        ? null
                        : () => _reviewReport(report),
                    icon: const Icon(Icons.fact_check_outlined),
                    label: const Text('Assess and create recovery case'),
                  ),
                  OutlinedButton(
                    onPressed: _busyIds.contains(report.reportId)
                        ? null
                        : () => _dismissReport(report),
                    child: const Text('Dismiss report'),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildRecoveryCaseCard(FoodRecoveryCaseView recoveryCase) {
    final canSendOffers =
        recoveryCase.status == FoodRecoveryCaseStatus.awaitingOffers ||
        recoveryCase.status == FoodRecoveryCaseStatus.offering;
    return Card(
      key: ValueKey('recovery-case-${recoveryCase.caseId}'),
      margin: const EdgeInsets.only(bottom: 10),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              recoveryCase.donationName,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            Text(
              '${_formatQuantity(recoveryCase.quantity)} ${_quantityUnitLabel(recoveryCase.quantityUnit)} · ${_caseStatusLabel(recoveryCase.status)}',
            ),
            Text(
              'Safety assessment: ${_safetyAssessmentLabel(recoveryCase.safetyAssessment)}',
            ),
            Text('Assessment notes: ${recoveryCase.suitabilityNotes}'),
            Text('Collection address: ${recoveryCase.collectionAddress}'),
            if (recoveryCase.collectionInstructions != null)
              Text('Instructions: ${recoveryCase.collectionInstructions}'),
            const SizedBox(height: 8),
            for (final offer in recoveryCase.offers)
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(
                  '${offer.partnerOrganizationName} · ${_partnerCategoryLabel(offer.category)}',
                ),
                subtitle: Text(
                  '${_offerStatusLabel(offer.status)}${offer.response == null ? '' : ' · ${offer.response}'}${offer.collectionNotes == null ? '' : ' · Collection: ${offer.collectionNotes}'}',
                ),
              ),
            if (recoveryCase.outcome != null) ...[
              Text('Final outcome: ${_outcomeLabel(recoveryCase.outcome!)}'),
              if (recoveryCase.outcomeNotes != null)
                Text(recoveryCase.outcomeNotes!),
            ],
            if (canSendOffers) ...[
              const SizedBox(height: 10),
              FilledButton.icon(
                key: ValueKey(
                  'notify-recovery-partners-${recoveryCase.caseId}',
                ),
                onPressed: _busyIds.contains(recoveryCase.caseId)
                    ? null
                    : () => _sendOffers(recoveryCase),
                icon: const Icon(Icons.notifications_active_outlined),
                label: const Text('Notify verified partners'),
              ),
            ] else if (recoveryCase.status == FoodRecoveryCaseStatus.collected)
              FilledButton.icon(
                key: ValueKey('record-recovery-outcome-${recoveryCase.caseId}'),
                onPressed: _busyIds.contains(recoveryCase.caseId)
                    ? null
                    : () => _recordOutcome(recoveryCase),
                icon: const Icon(Icons.task_alt),
                label: const Text('Record final outcome'),
              ),
          ],
        ),
      ),
    );
  }
}

List<FoodRecoveryPartnerCategory> _availableCategories(
  FoodRecoverySafetyAssessment assessment,
) => switch (assessment) {
  FoodRecoverySafetyAssessment.suitableForAnimalFeed => [
    FoodRecoveryPartnerCategory.animalFeedDairyFarm,
    FoodRecoveryPartnerCategory.biogasCompost,
    FoodRecoveryPartnerCategory.authorizedWasteTreatment,
  ],
  FoodRecoverySafetyAssessment.suitableForBiogasCompost => [
    FoodRecoveryPartnerCategory.biogasCompost,
    FoodRecoveryPartnerCategory.authorizedWasteTreatment,
  ],
  FoodRecoverySafetyAssessment.unsafeForWasteTreatment => [
    FoodRecoveryPartnerCategory.authorizedWasteTreatment,
  ],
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
        'Unsafe · authorized waste treatment only',
    };

String _rejectionReasonLabel(FoodRejectionReason reason) => switch (reason) {
  FoodRejectionReason.spoiledFood => 'Spoiled food',
  FoodRejectionReason.badSmell => 'Bad smell',
  FoodRejectionReason.damagedPackaging => 'Damaged packaging',
  FoodRejectionReason.otherSafetyConcern => 'Other safety concern',
};

String _reportStatusLabel(FoodRejectionReportStatus status) => switch (status) {
  FoodRejectionReportStatus.pending => 'Pending review',
  FoodRejectionReportStatus.awaitingRecovery => 'Awaiting offers',
  FoodRejectionReportStatus.inRecovery => 'In recovery',
  FoodRejectionReportStatus.resolved => 'Resolved',
  FoodRejectionReportStatus.dismissed => 'Dismissed',
};

String _caseStatusLabel(FoodRecoveryCaseStatus status) => switch (status) {
  FoodRecoveryCaseStatus.awaitingOffers => 'Awaiting partner offers',
  FoodRecoveryCaseStatus.offering => 'Offers sent',
  FoodRecoveryCaseStatus.allocated => 'Partner accepted · collection pending',
  FoodRecoveryCaseStatus.collected => 'Collected · outcome pending',
  FoodRecoveryCaseStatus.completed => 'Completed',
  FoodRecoveryCaseStatus.cancelled => 'Cancelled',
};

String _offerStatusLabel(FoodRecoveryOfferStatus status) => switch (status) {
  FoodRecoveryOfferStatus.offered => 'Awaiting response',
  FoodRecoveryOfferStatus.accepted => 'Accepted',
  FoodRecoveryOfferStatus.rejected => 'Rejected',
  FoodRecoveryOfferStatus.withdrawn => 'Withdrawn',
  FoodRecoveryOfferStatus.collected => 'Collected',
  FoodRecoveryOfferStatus.completed => 'Completed',
};

String _outcomeLabel(FoodRecoveryOutcome outcome) => switch (outcome) {
  FoodRecoveryOutcome.animalFeed => 'Animal feed',
  FoodRecoveryOutcome.biogas => 'Biogas',
  FoodRecoveryOutcome.compost => 'Compost',
  FoodRecoveryOutcome.authorizedWasteTreatment => 'Authorized waste treatment',
};

String _adminActionLabel(FoodRecoveryAdminAction action) => switch (action) {
  FoodRecoveryAdminAction.partnerRegistered => 'Partner registered',
  FoodRecoveryAdminAction.partnerVerified => 'Partner verified',
  FoodRecoveryAdminAction.partnerSuspended => 'Partner suspended',
  FoodRecoveryAdminAction.reportReviewed => 'Report assessed',
  FoodRecoveryAdminAction.reportDismissed => 'Report dismissed',
  FoodRecoveryAdminAction.offersSent => 'Offers sent',
  FoodRecoveryAdminAction.finalOutcomeRecorded => 'Final outcome recorded',
};

String _foodCategoryLabel(FoodCategory category) => switch (category) {
  FoodCategory.rice => 'Rice',
  FoodCategory.meals => 'Meals',
  FoodCategory.snacks => 'Snacks',
  FoodCategory.fruits => 'Fruits',
  FoodCategory.vegetables => 'Vegetables',
  FoodCategory.bakery => 'Bakery',
  FoodCategory.other => 'Other',
};

String _foodTypeLabel(FoodType type) => switch (type) {
  FoodType.vegetarian => 'Vegetarian',
  FoodType.nonVegetarian => 'Non-vegetarian',
  FoodType.vegan => 'Vegan',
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
