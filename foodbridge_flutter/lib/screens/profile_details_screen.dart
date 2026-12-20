import 'package:flutter/material.dart';
import 'package:foodbridge_client/foodbridge_client.dart';

class FoodBridgeProfileDetailsScreen extends StatefulWidget {
  const FoodBridgeProfileDetailsScreen({
    super.key,
    required this.appClient,
    required this.onSaved,
    this.profile,
    this.onCancel,
    this.onSignOut,
  });

  final Client appClient;
  final FoodBridgeProfile? profile;
  final ValueChanged<FoodBridgeProfile> onSaved;
  final VoidCallback? onCancel;
  final VoidCallback? onSignOut;

  @override
  State<FoodBridgeProfileDetailsScreen> createState() =>
      _FoodBridgeProfileDetailsScreenState();
}

class _FoodBridgeProfileDetailsScreenState
    extends State<FoodBridgeProfileDetailsScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _fullNameController;
  late final TextEditingController _emailController;
  late final TextEditingController _phoneNumberController;
  late final TextEditingController _organizationNameController;
  late final TextEditingController _addressController;
  late final TextEditingController _cityController;
  late final TextEditingController _stateController;
  late final TextEditingController _postalCodeController;
  late final TextEditingController _latitudeController;
  late final TextEditingController _longitudeController;

  late FoodBridgeAccountRole _accountRole;
  late FoodBridgeOrganizationType _organizationType;
  bool _shareLocationForMatching = false;
  bool _isLoadingEmail = false;
  bool _isSaving = false;
  String? _emailError;
  String? _saveError;

  @override
  void initState() {
    super.initState();
    final profile = widget.profile;
    _fullNameController = TextEditingController(text: profile?.fullName ?? '');
    _emailController = TextEditingController(text: profile?.email ?? '');
    _phoneNumberController = TextEditingController(
      text: profile?.phoneNumber ?? '',
    );
    _organizationNameController = TextEditingController(
      text: profile?.organizationName ?? '',
    );
    _addressController = TextEditingController(text: profile?.address ?? '');
    _cityController = TextEditingController(text: profile?.city ?? '');
    _stateController = TextEditingController(text: profile?.state ?? '');
    _postalCodeController = TextEditingController(
      text: profile?.postalCode ?? '',
    );
    _latitudeController = TextEditingController();
    _longitudeController = TextEditingController();
    _accountRole = profile?.accountRole ?? FoodBridgeAccountRole.donor;
    _organizationType =
        profile?.organizationType ?? FoodBridgeOrganizationType.restaurant;
    _shareLocationForMatching = profile?.shareLocationForMatching ?? false;

    if (profile?.email == null) {
      _loadEmail();
    }
  }

  @override
  void dispose() {
    _fullNameController.dispose();
    _emailController.dispose();
    _phoneNumberController.dispose();
    _organizationNameController.dispose();
    _addressController.dispose();
    _cityController.dispose();
    _stateController.dispose();
    _postalCodeController.dispose();
    _latitudeController.dispose();
    _longitudeController.dispose();
    super.dispose();
  }

  Future<void> _loadEmail() async {
    setState(() {
      _isLoadingEmail = true;
      _emailError = null;
    });

    try {
      final profile = await widget
          .appClient
          .modules
          .serverpod_auth_core
          .userProfileInfo
          .get();
      if (!mounted) return;
      final email = profile.email?.trim();
      setState(() {
        _isLoadingEmail = false;
        if (email == null || email.isEmpty) {
          _emailError = 'No verified email is available for this account.';
        } else {
          _emailController.text = email;
        }
      });
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _isLoadingEmail = false;
        _emailError = 'Could not load your verified email: $error';
      });
    }
  }

  List<FoodBridgeOrganizationType> get _organizationTypes =>
      switch (_accountRole) {
        FoodBridgeAccountRole.donor => const [
          FoodBridgeOrganizationType.restaurant,
          FoodBridgeOrganizationType.hostel,
          FoodBridgeOrganizationType.household,
          FoodBridgeOrganizationType.weddingFunctionHall,
          FoodBridgeOrganizationType.other,
        ],
        FoodBridgeAccountRole.recipient => const [
          FoodBridgeOrganizationType.ngo,
          FoodBridgeOrganizationType.orphanage,
          FoodBridgeOrganizationType.oldAgeHome,
          FoodBridgeOrganizationType.charityOrganization,
          FoodBridgeOrganizationType.other,
        ],
        FoodBridgeAccountRole.volunteer => const [
          FoodBridgeOrganizationType.other,
        ],
      };

  void _selectRole(FoodBridgeAccountRole role) {
    setState(() {
      _accountRole = role;
      if (!_organizationTypes.contains(_organizationType)) {
        _organizationType = _organizationTypes.first;
      }
    });
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate() ||
        _isLoadingEmail ||
        _emailError != null ||
        _emailController.text.trim().isEmpty) {
      return;
    }

    setState(() {
      _isSaving = true;
      _saveError = null;
    });

    try {
      final profile = await widget.appClient.foodBridgeProfile.saveMine(
        fullName: _fullNameController.text.trim(),
        phoneNumber: _phoneNumberController.text.trim(),
        accountRole: _accountRole,
        organizationName: _organizationNameController.text.trim(),
        organizationType: _organizationType,
        address: _addressController.text.trim(),
        city: _cityController.text.trim(),
        state: _stateController.text.trim(),
        postalCode: _postalCodeController.text.trim(),
        shareLocationForMatching: _shareLocationForMatching,
        manualLatitude: _optionalCoordinate(_latitudeController.text),
        manualLongitude: _optionalCoordinate(_longitudeController.text),
      );
      if (mounted) widget.onSaved(profile);
    } on FoodBridgeProfileValidationException catch (error) {
      if (!mounted) return;
      setState(() {
        _isSaving = false;
        _saveError = error.message;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _isSaving = false;
        _saveError = 'Could not save your profile: $error';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.profile != null;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Your FoodBridge profile'),
        leading: widget.onCancel == null
            ? null
            : IconButton(
                tooltip: 'Cancel',
                onPressed: widget.onCancel,
                icon: const Icon(Icons.arrow_back),
              ),
        actions: [
          if (widget.onSignOut != null)
            TextButton(
              onPressed: widget.onSignOut,
              child: const Text('Sign out'),
            ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 680),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      isEditing
                          ? 'Update your details'
                          : 'Let’s get to know you',
                      style: Theme.of(context).textTheme.headlineSmall
                          ?.copyWith(
                            color: const Color(0xFF26372E),
                            fontWeight: FontWeight.w700,
                          ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Choose how you would like to take part. Required organization verification is reviewed separately.',
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                        height: 1.5,
                      ),
                    ),
                    const SizedBox(height: 24),
                    _sectionLabel(context, 'I want to'),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 10,
                      runSpacing: 8,
                      children: [
                        ChoiceChip(
                          avatar: const Icon(
                            Icons.volunteer_activism_outlined,
                            size: 18,
                          ),
                          label: const Text('Donor'),
                          selected: _accountRole == FoodBridgeAccountRole.donor,
                          onSelected: (selected) {
                            if (selected) {
                              _selectRole(FoodBridgeAccountRole.donor);
                            }
                          },
                        ),
                        ChoiceChip(
                          avatar: const Icon(
                            Icons.local_shipping_outlined,
                            size: 18,
                          ),
                          label: const Text('Volunteer'),
                          selected:
                              _accountRole == FoodBridgeAccountRole.volunteer,
                          onSelected: (selected) {
                            if (selected) {
                              _selectRole(FoodBridgeAccountRole.volunteer);
                            }
                          },
                        ),
                        ChoiceChip(
                          avatar: const Icon(
                            Icons.shopping_basket_outlined,
                            size: 18,
                          ),
                          label: const Text('Recipient'),
                          selected:
                              _accountRole == FoodBridgeAccountRole.recipient,
                          onSelected: (selected) {
                            if (selected) {
                              _selectRole(FoodBridgeAccountRole.recipient);
                            }
                          },
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    DropdownButtonFormField<FoodBridgeOrganizationType>(
                      key: ValueKey((_accountRole, _organizationType)),
                      initialValue: _organizationType,
                      isExpanded: true,
                      decoration: const InputDecoration(
                        labelText: 'Organization or household type',
                        border: OutlineInputBorder(),
                      ),
                      items: [
                        for (final type in _organizationTypes)
                          DropdownMenuItem(
                            value: type,
                            child: Text(_organizationTypeLabel(type)),
                          ),
                      ],
                      onChanged: _isSaving
                          ? null
                          : (type) {
                              if (type != null) {
                                setState(() => _organizationType = type);
                              }
                            },
                    ),
                    const SizedBox(height: 16),
                    _textField(
                      controller: _fullNameController,
                      label: 'Full name',
                      textCapitalization: TextCapitalization.words,
                      validator: (value) =>
                          _required(value, 'Enter your name.'),
                    ),
                    const SizedBox(height: 16),
                    TextField(
                      controller: _emailController,
                      readOnly: true,
                      decoration: InputDecoration(
                        labelText: 'Verified email',
                        border: const OutlineInputBorder(),
                        suffixIcon: _isLoadingEmail
                            ? const Padding(
                                padding: EdgeInsets.all(12),
                                child: SizedBox(
                                  width: 18,
                                  height: 18,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                  ),
                                ),
                              )
                            : null,
                      ),
                    ),
                    if (_emailError != null) ...[
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              _emailError!,
                              style: TextStyle(
                                color: Theme.of(context).colorScheme.error,
                              ),
                            ),
                          ),
                          TextButton(
                            onPressed: _isSaving ? null : _loadEmail,
                            child: const Text('Retry'),
                          ),
                        ],
                      ),
                    ],
                    const SizedBox(height: 16),
                    _textField(
                      controller: _phoneNumberController,
                      label: 'Phone number',
                      keyboardType: TextInputType.phone,
                      validator: (value) =>
                          _required(value, 'Enter your phone number.'),
                    ),
                    const SizedBox(height: 16),
                    _textField(
                      controller: _organizationNameController,
                      label: 'Organization or household name',
                      textCapitalization: TextCapitalization.words,
                      validator: (value) =>
                          _required(value, 'Enter an organization name.'),
                    ),
                    const SizedBox(height: 16),
                    _textField(
                      controller: _addressController,
                      label: 'Address',
                      textCapitalization: TextCapitalization.sentences,
                      validator: (value) =>
                          _required(value, 'Enter an address.'),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: _textField(
                            controller: _cityController,
                            label: 'City',
                            textCapitalization: TextCapitalization.words,
                            validator: (value) =>
                                _required(value, 'Enter a city.'),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _textField(
                            controller: _stateController,
                            label: 'State',
                            textCapitalization: TextCapitalization.words,
                            validator: (value) =>
                                _required(value, 'Enter a state.'),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    _textField(
                      controller: _postalCodeController,
                      label: 'Postal code',
                      textCapitalization: TextCapitalization.characters,
                      validator: (value) =>
                          _required(value, 'Enter a postal code.'),
                    ),
                    const SizedBox(height: 16),
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(14),
                        child: Column(
                          children: [
                            CheckboxListTile(
                              contentPadding: EdgeInsets.zero,
                              value: _shareLocationForMatching,
                              onChanged: _isSaving
                                  ? null
                                  : (value) => setState(
                                      () => _shareLocationForMatching =
                                          value ?? false,
                                    ),
                              title: const Text(
                                'Use approximate location for matching',
                              ),
                              subtitle: const Text(
                                'With your consent, FoodBridge sends only your '
                                'city, state and postal code to OpenCage over '
                                'HTTPS—not your street address, name, email or '
                                'phone. Coordinates stay on the server and '
                                'are not shown to other users. You can turn '
                                'this off at any time.',
                              ),
                            ),
                            if (_shareLocationForMatching) ...[
                              const SizedBox(height: 8),
                              const Align(
                                alignment: Alignment.centerLeft,
                                child: Text(
                                  'OpenCage geocoding is used only after you '
                                  'opt in. If its server key is unavailable, '
                                  'you can enter both coordinates manually.',
                                  style: TextStyle(
                                    color: Color(0xFF69756C),
                                    fontSize: 13,
                                    height: 1.45,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 12),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(
                                    child: _textField(
                                      controller: _latitudeController,
                                      label: 'Manual latitude (optional)',
                                      keyboardType:
                                          const TextInputType.numberWithOptions(
                                            decimal: true,
                                            signed: true,
                                          ),
                                      validator: _validateManualCoordinates,
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: _textField(
                                      controller: _longitudeController,
                                      label: 'Manual longitude (optional)',
                                      keyboardType:
                                          const TextInputType.numberWithOptions(
                                            decimal: true,
                                            signed: true,
                                          ),
                                      validator: _validateManualCoordinates,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              const Align(
                                alignment: Alignment.centerLeft,
                                child: Text(
                                  'Manual coordinates override OpenCage and '
                                  'are stored privately as user-provided.',
                                  style: TextStyle(
                                    color: Color(0xFF69756C),
                                    fontSize: 13,
                                  ),
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ),
                    if (_accountRole == FoodBridgeAccountRole.recipient &&
                        _organizationType ==
                            FoodBridgeOrganizationType.ngo) ...[
                      const SizedBox(height: 12),
                      const Text(
                        'New NGO profiles start as pending and require administrator approval.',
                        style: TextStyle(
                          color: Color(0xFF69756C),
                          fontSize: 13,
                          height: 1.45,
                        ),
                      ),
                    ],
                    if (_accountRole == FoodBridgeAccountRole.donor &&
                        _organizationType ==
                            FoodBridgeOrganizationType.weddingFunctionHall) ...[
                      const SizedBox(height: 12),
                      const Text(
                        'Wedding and function-hall donor profiles require administrator approval before publishing donations.',
                        style: TextStyle(
                          color: Color(0xFF69756C),
                          fontSize: 13,
                          height: 1.45,
                        ),
                      ),
                    ],
                    if (_saveError != null) ...[
                      const SizedBox(height: 16),
                      _ErrorNotice(message: _saveError!),
                    ],
                    const SizedBox(height: 24),
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton.icon(
                        onPressed:
                            _isSaving || _isLoadingEmail || _emailError != null
                            ? null
                            : _save,
                        icon: _isSaving
                            ? const SizedBox(
                                width: 18,
                                height: 18,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                ),
                              )
                            : const Icon(Icons.check),
                        label: Text(
                          _isSaving
                              ? 'Saving…'
                              : isEditing
                              ? 'Save changes'
                              : 'Create my profile',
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

  Widget _sectionLabel(BuildContext context, String label) {
    return Text(
      label,
      style: Theme.of(context).textTheme.titleSmall?.copyWith(
        color: const Color(0xFF26372E),
        fontWeight: FontWeight.w600,
      ),
    );
  }

  Widget _textField({
    required TextEditingController controller,
    required String label,
    required String? Function(String?) validator,
    TextInputType? keyboardType,
    TextCapitalization textCapitalization = TextCapitalization.none,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      textCapitalization: textCapitalization,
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

  String? _validateManualCoordinates(String? _) {
    if (!_shareLocationForMatching) return null;
    final latitudeText = _latitudeController.text.trim();
    final longitudeText = _longitudeController.text.trim();
    if (latitudeText.isEmpty && longitudeText.isEmpty) return null;
    if (latitudeText.isEmpty || longitudeText.isEmpty) {
      return 'Enter both manual coordinates.';
    }

    final latitude = double.tryParse(latitudeText);
    final longitude = double.tryParse(longitudeText);
    if (latitude == null ||
        longitude == null ||
        !latitude.isFinite ||
        !longitude.isFinite ||
        latitude < -90 ||
        latitude > 90 ||
        longitude < -180 ||
        longitude > 180) {
      return 'Enter a valid latitude (-90 to 90) and longitude (-180 to 180).';
    }
    return null;
  }

  double? _optionalCoordinate(String value) {
    final normalized = value.trim();
    return normalized.isEmpty ? null : double.tryParse(normalized);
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

class _ErrorNotice extends StatelessWidget {
  const _ErrorNotice({required this.message});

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
