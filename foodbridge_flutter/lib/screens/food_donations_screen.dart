// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:foodbridge_client/foodbridge_client.dart';

import 'donor_requests_screen.dart';

class FoodDonationsScreen extends StatefulWidget {
  const FoodDonationsScreen({super.key, required this.appClient});

  final Client appClient;

  @override
  State<FoodDonationsScreen> createState() => _FoodDonationsScreenState();
}

class _FoodDonationsScreenState extends State<FoodDonationsScreen> {
  bool _isLoading = true;
  Object? _loadError;
  List<FoodDonation> _donations = [];

  @override
  void initState() {
    super.initState();
    _loadDonations();
  }

  Future<void> _loadDonations() async {
    setState(() {
      _isLoading = true;
      _loadError = null;
    });

    try {
      final donations = await widget.appClient.foodDonation.getMyDonations();
      if (!mounted) return;
      setState(() {
        _donations = donations;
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

  Future<void> _createDonation() async {
    final donation = await Navigator.of(context).push<FoodDonation>(
      MaterialPageRoute(
        builder: (_) => FoodDonationFormScreen(appClient: widget.appClient),
      ),
    );
    if (!mounted || donation == null) return;
    await _loadDonations();
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Donation published successfully.')),
    );
  }

  Future<void> _openDonation(FoodDonation donation) async {
    await Navigator.of(context).push<void>(
      MaterialPageRoute(
        builder: (_) => FoodDonationDetailScreen(
          appClient: widget.appClient,
          initialDonation: donation,
        ),
      ),
    );
    if (mounted) await _loadDonations();
  }

  Future<void> _openIncomingRequests() {
    return Navigator.of(context).push<void>(
      MaterialPageRoute(
        builder: (_) => DonorRequestsScreen(
          loadRequests: () =>
              widget.appClient.foodDonation.getIncomingRequests(),
          loadVolunteers: () =>
              widget.appClient.foodDonation.getAvailableVolunteers(),
          approveRequest: (requestId) async {
            await widget.appClient.foodDonation.approveRequest(requestId);
          },
          rejectRequest: (requestId) async {
            await widget.appClient.foodDonation.rejectRequest(requestId);
          },
          assignVolunteer: (requestId, volunteerProfileId) async {
            await widget.appClient.foodDonation.assignVolunteer(
              requestId: requestId,
              volunteerProfileId: volunteerProfileId,
            );
          },
          markPickedUp: (requestId) async {
            await widget.appClient.foodDonation.markRequestPickedUp(requestId);
          },
          loadRejectionReports: () =>
              widget.appClient.foodRecovery.getMyDonationRejectionReports(),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(24, 22, 24, 16),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 920),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'My donations',
                          style: Theme.of(context).textTheme.headlineSmall
                              ?.copyWith(
                                color: const Color(0xFF26372E),
                                fontWeight: FontWeight.w700,
                              ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Share good food with your community.',
                          style: TextStyle(
                            color: Theme.of(
                              context,
                            ).colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Flexible(
                    child: Wrap(
                      alignment: WrapAlignment.end,
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        OutlinedButton.icon(
                          onPressed: _openIncomingRequests,
                          icon: const Icon(Icons.inbox_outlined),
                          label: const Text('Requests'),
                        ),
                        FilledButton.icon(
                          onPressed: _createDonation,
                          icon: const Icon(Icons.add),
                          label: const Text('Donate food'),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        Expanded(
          child: _isLoading
              ? const Center(child: CircularProgressIndicator())
              : _loadError != null
              ? _DonationLoadError(
                  error: _loadError!,
                  onRetry: _loadDonations,
                )
              : FoodDonationListBody(
                  donations: _donations,
                  onCreate: _createDonation,
                  onOpen: _openDonation,
                ),
        ),
      ],
    );
  }
}

class FoodDonationListBody extends StatelessWidget {
  const FoodDonationListBody({
    super.key,
    required this.donations,
    required this.onCreate,
    required this.onOpen,
  });

  final List<FoodDonation> donations;
  final VoidCallback onCreate;
  final ValueChanged<FoodDonation> onOpen;

  @override
  Widget build(BuildContext context) {
    if (donations.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 440),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(26),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.volunteer_activism_outlined,
                      size: 40,
                      color: Color(0xFF287A52),
                    ),
                    const SizedBox(height: 14),
                    Text(
                      'Your first donation can make a difference.',
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        color: const Color(0xFF26372E),
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Add details about safe, good food you would like to share.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Color(0xFF69756C),
                        height: 1.5,
                      ),
                    ),
                    const SizedBox(height: 18),
                    FilledButton.icon(
                      onPressed: onCreate,
                      icon: const Icon(Icons.add),
                      label: const Text('Create a donation'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(24, 4, 24, 28),
      itemCount: donations.length,
      itemBuilder: (context, index) {
        final donation = donations[index];
        return Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 920),
            child: _DonationListCard(
              donation: donation,
              onTap: () => onOpen(donation),
            ),
          ),
        );
      },
    );
  }
}

class _DonationListCard extends StatelessWidget {
  const _DonationListCard({required this.donation, required this.onTap});

  final FoodDonation donation;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: const Color(0xFFE8F2EB),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Icon(
                  Icons.restaurant_outlined,
                  color: Color(0xFF287A52),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      donation.foodName,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: const Color(0xFF26372E),
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${_categoryLabel(donation.category)} · ${_formatQuantity(donation)}',
                      style: const TextStyle(color: Color(0xFF69756C)),
                    ),
                    if (donation.remainingQuantity < donation.quantity) ...[
                      const SizedBox(height: 4),
                      Text(
                        'Available: ${_formatAmount(donation.remainingQuantity)} ${_quantityUnitLabel(donation.quantityUnit).toLowerCase()}',
                        style: const TextStyle(
                          color: Color(0xFF287A52),
                          fontSize: 13,
                        ),
                      ),
                    ],
                    const SizedBox(height: 8),
                    Text(
                      'Safe to consume until ${_formatDateTime(donation.expiresAt)}',
                      style: const TextStyle(
                        color: Color(0xFF56645B),
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              _DonationStatusBadge(status: donation.status),
              const Padding(
                padding: EdgeInsets.only(left: 8, top: 4),
                child: Icon(Icons.chevron_right, color: Color(0xFF69756C)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DonationLoadError extends StatelessWidget {
  const _DonationLoadError({required this.error, required this.onRetry});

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
            const Icon(Icons.cloud_off_outlined, size: 40),
            const SizedBox(height: 12),
            const Text(
              'We couldn’t load your donations.',
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 6),
            Text(
              '$error',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 12),
            FilledButton(onPressed: onRetry, child: const Text('Try again')),
          ],
        ),
      ),
    );
  }
}

class FoodDonationFormScreen extends StatefulWidget {
  const FoodDonationFormScreen({
    super.key,
    required this.appClient,
    this.initialDonation,
  });

  final Client appClient;
  final FoodDonation? initialDonation;

  @override
  State<FoodDonationFormScreen> createState() => _FoodDonationFormScreenState();
}

class _FoodDonationFormScreenState extends State<FoodDonationFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _foodNameController;
  late final TextEditingController _descriptionController;
  late final TextEditingController _quantityController;
  late final TextEditingController _peopleServedController;
  late final TextEditingController _pickupAddressController;
  late final TextEditingController _pickupInstructionsController;

  FoodCategory? _category;
  FoodType? _foodType;
  FoodQuantityUnit? _quantityUnit;
  late DateTime _preparationAt;
  late DateTime _expiresAt;
  bool _safetyDeclarationAccepted = false;
  bool _isSaving = false;
  String? _dateError;
  String? _saveError;

  bool get _isEditing => widget.initialDonation != null;

  @override
  void initState() {
    super.initState();
    final donation = widget.initialDonation;
    _foodNameController = TextEditingController(text: donation?.foodName);
    _descriptionController = TextEditingController(
      text: donation?.description ?? '',
    );
    _quantityController = TextEditingController(
      text: donation?.quantity.toString(),
    );
    _peopleServedController = TextEditingController(
      text: donation?.peopleServed?.toString() ?? '',
    );
    _pickupAddressController = TextEditingController(
      text: donation?.pickupAddress,
    );
    _pickupInstructionsController = TextEditingController(
      text: donation?.pickupInstructions ?? '',
    );
    _category = donation?.category;
    _foodType = donation?.foodType;
    _quantityUnit = donation?.quantityUnit;
    _preparationAt = donation?.preparationAt.toLocal() ?? DateTime.now();
    _expiresAt =
        donation?.expiresAt.toLocal() ??
        DateTime.now().add(const Duration(hours: 4));
    _safetyDeclarationAccepted = donation?.safetyDeclarationAccepted ?? false;
  }

  @override
  void dispose() {
    _foodNameController.dispose();
    _descriptionController.dispose();
    _quantityController.dispose();
    _peopleServedController.dispose();
    _pickupAddressController.dispose();
    _pickupInstructionsController.dispose();
    super.dispose();
  }

  Future<void> _selectDateTime({
    required String label,
    required DateTime initialValue,
    required ValueChanged<DateTime> onSelected,
  }) async {
    final date = await showDatePicker(
      context: context,
      initialDate: initialValue,
      firstDate: DateTime(2000),
      lastDate: DateTime.now().add(const Duration(days: 3650)),
      helpText: label,
    );
    if (date == null || !mounted) return;
    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(initialValue),
      helpText: label,
    );
    if (time == null || !mounted) return;
    onSelected(
      DateTime(date.year, date.month, date.day, time.hour, time.minute),
    );
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    final now = DateTime.now();
    if (!_expiresAt.isAfter(_preparationAt)) {
      setState(
        () =>
            _dateError = 'Expiry must be after the preparation date and time.',
      );
      return;
    }
    if (!_expiresAt.isAfter(now)) {
      setState(() => _dateError = 'Expired donations cannot be published.');
      return;
    }
    if (!_safetyDeclarationAccepted) {
      setState(
        () => _saveError =
            'Confirm the food safety declaration before publishing.',
      );
      return;
    }
    setState(() {
      _isSaving = true;
      _dateError = null;
      _saveError = null;
    });

    final values = (
      foodName: _foodNameController.text.trim(),
      description: _nullIfEmpty(_descriptionController.text),
      category: _category!,
      foodType: _foodType!,
      quantity: double.parse(_quantityController.text.trim()),
      quantityUnit: _quantityUnit!,
      peopleServed: int.tryParse(_peopleServedController.text.trim()),
      preparationAt: _preparationAt.toUtc(),
      expiresAt: _expiresAt.toUtc(),
      pickupAddress: _pickupAddressController.text.trim(),
      pickupInstructions: _nullIfEmpty(_pickupInstructionsController.text),
      safetyDeclarationAccepted: _safetyDeclarationAccepted,
    );

    try {
      final donation = _isEditing
          ? await widget.appClient.foodDonation.updateDonation(
              donationId: widget.initialDonation!.id!,
              foodName: values.foodName,
              description: values.description,
              category: values.category,
              foodType: values.foodType,
              quantity: values.quantity,
              quantityUnit: values.quantityUnit,
              peopleServed: values.peopleServed,
              preparationAt: values.preparationAt,
              expiresAt: values.expiresAt,
              pickupAddress: values.pickupAddress,
              pickupInstructions: values.pickupInstructions,
              safetyDeclarationAccepted: values.safetyDeclarationAccepted,
            )
          : await widget.appClient.foodDonation.createDonation(
              foodName: values.foodName,
              description: values.description,
              category: values.category,
              foodType: values.foodType,
              quantity: values.quantity,
              quantityUnit: values.quantityUnit,
              peopleServed: values.peopleServed,
              preparationAt: values.preparationAt,
              expiresAt: values.expiresAt,
              pickupAddress: values.pickupAddress,
              pickupInstructions: values.pickupInstructions,
              safetyDeclarationAccepted: values.safetyDeclarationAccepted,
            );
      if (mounted) Navigator.of(context).pop(donation);
    } on FoodDonationValidationException catch (error) {
      if (!mounted) return;
      setState(() {
        _isSaving = false;
        _saveError = error.message;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _isSaving = false;
        _saveError = 'Could not save your donation: $error';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_isEditing ? 'Edit donation' : 'New donation'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 760),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _isEditing
                          ? 'Update your food listing'
                          : 'Share good food',
                      style: Theme.of(context).textTheme.headlineSmall
                          ?.copyWith(
                            color: const Color(0xFF26372E),
                            fontWeight: FontWeight.w700,
                          ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Add clear, accurate details so neighbours know what is available.',
                      style: TextStyle(color: Color(0xFF69756C), height: 1.5),
                    ),
                    const SizedBox(height: 20),
                    _textField(
                      controller: _foodNameController,
                      label: 'Food name',
                      validator: (value) =>
                          _required(value, 'Enter a food name.'),
                    ),
                    const SizedBox(height: 16),
                    _textField(
                      controller: _descriptionController,
                      label: 'Description (optional)',
                      maxLines: 3,
                    ),
                    const SizedBox(height: 16),
                    DropdownButtonFormField<FoodCategory>(
                      initialValue: _category,
                      isExpanded: true,
                      decoration: const InputDecoration(
                        labelText: 'Food category',
                        border: OutlineInputBorder(),
                      ),
                      items: [
                        for (final category in FoodCategory.values)
                          DropdownMenuItem(
                            value: category,
                            child: Text(_categoryLabel(category)),
                          ),
                      ],
                      onChanged: _isSaving
                          ? null
                          : (value) => setState(() => _category = value),
                      validator: (value) =>
                          value == null ? 'Choose a food category.' : null,
                    ),
                    const SizedBox(height: 16),
                    DropdownButtonFormField<FoodType>(
                      initialValue: _foodType,
                      isExpanded: true,
                      decoration: const InputDecoration(
                        labelText: 'Food type',
                        border: OutlineInputBorder(),
                      ),
                      items: [
                        for (final type in FoodType.values)
                          DropdownMenuItem(
                            value: type,
                            child: Text(_foodTypeLabel(type)),
                          ),
                      ],
                      onChanged: _isSaving
                          ? null
                          : (value) => setState(() => _foodType = value),
                      validator: (value) =>
                          value == null ? 'Choose a food type.' : null,
                    ),
                    const SizedBox(height: 16),
                    LayoutBuilder(
                      builder: (context, constraints) {
                        final quantity = _textField(
                          controller: _quantityController,
                          label: 'Quantity',
                          keyboardType: const TextInputType.numberWithOptions(
                            decimal: true,
                          ),
                          validator: _validateQuantity,
                        );
                        final unit = DropdownButtonFormField<FoodQuantityUnit>(
                          initialValue: _quantityUnit,
                          isExpanded: true,
                          decoration: const InputDecoration(
                            labelText: 'Quantity unit',
                            border: OutlineInputBorder(),
                          ),
                          items: [
                            for (final unit in FoodQuantityUnit.values)
                              DropdownMenuItem(
                                value: unit,
                                child: Text(_quantityUnitLabel(unit)),
                              ),
                          ],
                          onChanged: _isSaving
                              ? null
                              : (value) =>
                                    setState(() => _quantityUnit = value),
                          validator: (value) =>
                              value == null ? 'Choose a quantity unit.' : null,
                        );

                        if (constraints.maxWidth < 500) {
                          return Column(
                            children: [
                              quantity,
                              const SizedBox(height: 16),
                              unit,
                            ],
                          );
                        }
                        return Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(child: quantity),
                            const SizedBox(width: 12),
                            Expanded(child: unit),
                          ],
                        );
                      },
                    ),
                    const SizedBox(height: 16),
                    _textField(
                      controller: _peopleServedController,
                      label: 'People / meals served (optional)',
                      keyboardType: TextInputType.number,
                      validator: _validatePeopleServed,
                    ),
                    const SizedBox(height: 20),
                    _dateTimeField(
                      context,
                      label: 'Preparation date and time',
                      value: _preparationAt,
                      onSelected: (value) =>
                          setState(() => _preparationAt = value),
                    ),
                    const SizedBox(height: 12),
                    _dateTimeField(
                      context,
                      label: 'Safe to consume until',
                      value: _expiresAt,
                      onSelected: (value) => setState(() {
                        _expiresAt = value;
                        _dateError = null;
                      }),
                    ),
                    if (_dateError != null) ...[
                      const SizedBox(height: 8),
                      Text(
                        _dateError!,
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.error,
                        ),
                      ),
                    ],
                    const SizedBox(height: 16),
                    _textField(
                      controller: _pickupAddressController,
                      label: 'Pickup address',
                      validator: (value) =>
                          _required(value, 'Enter a pickup address.'),
                    ),
                    const SizedBox(height: 16),
                    _textField(
                      controller: _pickupInstructionsController,
                      label: 'Pickup instructions (optional)',
                      maxLines: 2,
                    ),
                    const SizedBox(height: 16),
                    CheckboxListTile(
                      value: _safetyDeclarationAccepted,
                      onChanged: _isSaving
                          ? null
                          : (value) => setState(
                              () => _safetyDeclarationAccepted = value ?? false,
                            ),
                      controlAffinity: ListTileControlAffinity.leading,
                      contentPadding: EdgeInsets.zero,
                      title: const Text(
                        'I confirm these food details are accurate and that the food is safe for its declared intended use.',
                      ),
                    ),
                    const Padding(
                      padding: EdgeInsets.only(left: 12, bottom: 8),
                      child: Text(
                        'FoodBridge connects donors and recipients but does not independently guarantee food quality or safety.',
                        style: TextStyle(
                          color: Color(0xFF69756C),
                          fontSize: 12,
                          height: 1.45,
                        ),
                      ),
                    ),
                    if (_saveError != null) ...[
                      const SizedBox(height: 8),
                      _DonationErrorNotice(message: _saveError!),
                    ],
                    const SizedBox(height: 16),
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton.icon(
                        onPressed: _isSaving ? null : _submit,
                        icon: _isSaving
                            ? const SizedBox(
                                width: 18,
                                height: 18,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                ),
                              )
                            : const Icon(Icons.publish_outlined),
                        label: Text(
                          _isSaving
                              ? 'Publishing…'
                              : _isEditing
                              ? 'Save changes'
                              : 'Publish donation',
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _dateTimeField(
    BuildContext context, {
    required String label,
    required DateTime value,
    required ValueChanged<DateTime> onSelected,
  }) {
    return InputDecorator(
      decoration: const InputDecoration(
        border: OutlineInputBorder(),
        contentPadding: EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      ).copyWith(labelText: label),
      child: Row(
        children: [
          Expanded(
            child: Text(
              _formatDateTime(value),
              style: const TextStyle(color: Color(0xFF26372E)),
            ),
          ),
          TextButton.icon(
            onPressed: _isSaving
                ? null
                : () => _selectDateTime(
                    label: label,
                    initialValue: value,
                    onSelected: onSelected,
                  ),
            icon: const Icon(Icons.edit_calendar_outlined),
            label: const Text('Change'),
          ),
        ],
      ),
    );
  }

  Widget _textField({
    required TextEditingController controller,
    required String label,
    String? Function(String?)? validator,
    TextInputType? keyboardType,
    int maxLines = 1,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      maxLines: maxLines,
      validator: validator,
      enabled: !_isSaving,
      decoration: InputDecoration(
        labelText: label,
        border: const OutlineInputBorder(),
      ),
    );
  }

  String? _required(String? value, String message) {
    if (value == null || value.trim().isEmpty) return message;
    return null;
  }

  String? _validateQuantity(String? value) {
    final number = double.tryParse(value?.trim() ?? '');
    if (number == null || !number.isFinite || number <= 0) {
      return 'Enter a quantity greater than zero.';
    }
    if (_quantityUnit != FoodQuantityUnit.kilograms &&
        number != number.truncateToDouble()) {
      return 'Meals and packets must be whole numbers.';
    }
    return null;
  }

  String? _validatePeopleServed(String? value) {
    if (value == null || value.trim().isEmpty) return null;
    final number = int.tryParse(value.trim());
    if (number == null || number <= 0) {
      return 'Enter a positive whole number.';
    }
    return null;
  }
}

class FoodDonationDetailScreen extends StatefulWidget {
  const FoodDonationDetailScreen({
    super.key,
    required this.appClient,
    required this.initialDonation,
  });

  final Client appClient;
  final FoodDonation initialDonation;

  @override
  State<FoodDonationDetailScreen> createState() =>
      _FoodDonationDetailScreenState();
}

class _FoodDonationDetailScreenState extends State<FoodDonationDetailScreen> {
  late FoodDonation _donation = widget.initialDonation;
  bool _isLoading = false;
  bool _isCancelling = false;
  Object? _loadError;

  bool get _canEdit =>
      _donation.status == FoodDonationStatus.available &&
      _donation.remainingQuantity == _donation.quantity &&
      _donation.expiresAt.isAfter(DateTime.now());

  @override
  void initState() {
    super.initState();
    _loadLatestDonation();
  }

  Future<void> _loadLatestDonation() async {
    final id = _donation.id;
    if (id == null) return;
    setState(() {
      _isLoading = true;
      _loadError = null;
    });
    try {
      final latest = await widget.appClient.foodDonation.getMyDonation(id);
      if (!mounted) return;
      setState(() {
        _donation = latest;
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

  Future<void> _editDonation() async {
    final updated = await Navigator.of(context).push<FoodDonation>(
      MaterialPageRoute(
        builder: (_) => FoodDonationFormScreen(
          appClient: widget.appClient,
          initialDonation: _donation,
        ),
      ),
    );
    if (!mounted || updated == null) return;
    setState(() => _donation = updated);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Donation updated.')),
    );
  }

  Future<void> _cancelDonation() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Cancel this donation?'),
        content: const Text(
          'Recipients will no longer see this donation in Find Food.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Keep donation'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Cancel donation'),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;

    setState(() => _isCancelling = true);
    try {
      final result = await widget.appClient.foodDonation.cancelDonation(
        _donation.id!,
      );
      if (!mounted) return;
      setState(() {
        _donation = result;
        _isCancelling = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            result.status == FoodDonationStatus.expired
                ? 'This donation has expired.'
                : 'Donation cancelled.',
          ),
        ),
      );
    } on FoodDonationValidationException catch (error) {
      if (!mounted) return;
      setState(() => _isCancelling = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(error.message)),
      );
    } catch (error) {
      if (!mounted) return;
      setState(() => _isCancelling = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Could not cancel this donation: $error')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Donation details')),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _loadError != null
          ? _DonationLoadError(error: _loadError!, onRetry: _loadLatestDonation)
          : SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 760),
                  child: Card(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  _donation.foodName,
                                  style: Theme.of(context)
                                      .textTheme
                                      .headlineSmall
                                      ?.copyWith(
                                        color: const Color(0xFF26372E),
                                        fontWeight: FontWeight.w700,
                                      ),
                                ),
                              ),
                              _DonationStatusBadge(status: _donation.status),
                            ],
                          ),
                          const SizedBox(height: 16),
                          _detailLine(
                            context,
                            'Category',
                            _categoryLabel(_donation.category),
                          ),
                          _detailLine(
                            context,
                            'Food type',
                            _foodTypeLabel(_donation.foodType),
                          ),
                          _detailLine(
                            context,
                            'Quantity',
                            _formatQuantity(_donation),
                          ),
                          _detailLine(
                            context,
                            'Available quantity',
                            '${_formatAmount(_donation.remainingQuantity)} ${_quantityUnitLabel(_donation.quantityUnit).toLowerCase()}',
                          ),
                          if (_donation.peopleServed != null)
                            _detailLine(
                              context,
                              'People / meals served',
                              '${_donation.peopleServed}',
                            ),
                          if (_donation.description != null)
                            _detailLine(
                              context,
                              'Description',
                              _donation.description!,
                            ),
                          _detailLine(
                            context,
                            'Prepared',
                            _formatDateTime(_donation.preparationAt),
                          ),
                          _detailLine(
                            context,
                            'Safe to consume until',
                            _formatDateTime(_donation.expiresAt),
                          ),
                          _detailLine(
                            context,
                            'Pickup address',
                            _donation.pickupAddress,
                          ),
                          if (_donation.pickupInstructions != null)
                            _detailLine(
                              context,
                              'Pickup instructions',
                              _donation.pickupInstructions!,
                            ),
                          const Divider(height: 28),
                          const Text(
                            'FoodBridge connects donors and recipients but does not independently guarantee food quality or safety.',
                            style: TextStyle(
                              color: Color(0xFF69756C),
                              fontSize: 13,
                              height: 1.5,
                            ),
                          ),
                          if (_canEdit) ...[
                            const SizedBox(height: 20),
                            Wrap(
                              spacing: 12,
                              runSpacing: 8,
                              children: [
                                FilledButton.icon(
                                  onPressed: _editDonation,
                                  icon: const Icon(Icons.edit_outlined),
                                  label: const Text('Edit donation'),
                                ),
                                OutlinedButton.icon(
                                  onPressed: _isCancelling
                                      ? null
                                      : _cancelDonation,
                                  icon: const Icon(Icons.cancel_outlined),
                                  label: Text(
                                    _isCancelling
                                        ? 'Cancelling…'
                                        : 'Cancel donation',
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
    );
  }

  Widget _detailLine(BuildContext context, String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 180,
            child: Text(
              label,
              style: TextStyle(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                color: Color(0xFF26372E),
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _DonationStatusBadge extends StatelessWidget {
  const _DonationStatusBadge({required this.status});

  final FoodDonationStatus status;

  @override
  Widget build(BuildContext context) {
    final color = switch (status) {
      FoodDonationStatus.available => const Color(0xFF287A52),
      FoodDonationStatus.reserved => const Color(0xFF9A6B32),
      FoodDonationStatus.pickedUp => const Color(0xFF446B8A),
      FoodDonationStatus.delivered => const Color(0xFF287A52),
      FoodDonationStatus.cancelled => const Color(0xFF8A5E45),
      FoodDonationStatus.expired => const Color(0xFF69756C),
    };
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Text(
        _statusLabel(status),
        style: TextStyle(
          color: color,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

class _DonationErrorNotice extends StatelessWidget {
  const _DonationErrorNotice({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.errorContainer,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        message,
        style: TextStyle(color: Theme.of(context).colorScheme.onErrorContainer),
      ),
    );
  }
}

String? _nullIfEmpty(String value) {
  final normalized = value.trim();
  return normalized.isEmpty ? null : normalized;
}

String _categoryLabel(FoodCategory category) => switch (category) {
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
  FoodQuantityUnit.meals => 'Meals',
  FoodQuantityUnit.kilograms => 'Kilograms',
  FoodQuantityUnit.packets => 'Packets',
};

String _formatQuantity(FoodDonation donation) {
  final quantity = donation.quantity.truncateToDouble() == donation.quantity
      ? donation.quantity.toInt().toString()
      : donation.quantity.toString();
  return '$quantity ${_quantityUnitLabel(donation.quantityUnit).toLowerCase()}';
}

String _formatAmount(double quantity) => quantity == quantity.truncateToDouble()
    ? quantity.toInt().toString()
    : quantity.toString();

String _statusLabel(FoodDonationStatus status) => switch (status) {
  FoodDonationStatus.available => 'Available',
  FoodDonationStatus.reserved => 'Reserved',
  FoodDonationStatus.pickedUp => 'Picked up',
  FoodDonationStatus.delivered => 'Delivered',
  FoodDonationStatus.cancelled => 'Cancelled',
  FoodDonationStatus.expired => 'Expired',
};

String _formatDateTime(DateTime value) {
  final local = value.toLocal();
  final hour = local.hour % 12 == 0 ? 12 : local.hour % 12;
  final minute = local.minute.toString().padLeft(2, '0');
  final period = local.hour < 12 ? 'AM' : 'PM';
  return '${local.year}-${local.month.toString().padLeft(2, '0')}-${local.day.toString().padLeft(2, '0')} $hour:$minute $period';
}
