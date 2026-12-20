// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:foodbridge_client/foodbridge_client.dart';

import '../food_recovery_api.dart';
import '../recipient_food_api.dart';
import 'food_recovery_screens.dart';

class RecipientFoodDiscoveryScreen extends StatefulWidget {
  const RecipientFoodDiscoveryScreen({
    super.key,
    required this.api,
    required this.recoveryApi,
  });

  final RecipientFoodApi api;
  final FoodRecoveryApi recoveryApi;

  @override
  State<RecipientFoodDiscoveryScreen> createState() =>
      _RecipientFoodDiscoveryScreenState();
}

class _RecipientFoodDiscoveryScreenState
    extends State<RecipientFoodDiscoveryScreen> {
  final _searchController = TextEditingController();
  bool _isLoading = true;
  Object? _loadError;
  List<FoodDonationListing> _listings = [];
  FoodCategory? _category;
  FoodType? _foodType;
  FoodQuantityUnit? _quantityUnit;
  FoodDonationSortOrder _sortOrder = FoodDonationSortOrder.newest;
  int _loadGeneration = 0;

  @override
  void initState() {
    super.initState();
    _loadListings();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _loadListings() async {
    final generation = ++_loadGeneration;
    setState(() {
      _isLoading = true;
      _loadError = null;
    });
    try {
      final listings = await widget.api.discoverAvailableDonations(
        search: _searchController.text.trim(),
        category: _category,
        foodType: _foodType,
        quantityUnit: _quantityUnit,
        sortOrder: _sortOrder,
      );
      if (!mounted || generation != _loadGeneration) return;
      setState(() {
        _listings = listings;
        _isLoading = false;
      });
    } catch (error) {
      if (!mounted || generation != _loadGeneration) return;
      setState(() {
        _loadError = error;
        _isLoading = false;
      });
    }
  }

  void _updateFilters() {
    setState(() {});
    _loadListings();
  }

  Future<void> _openDonation(FoodDonationListing listing) async {
    await Navigator.of(context).push<void>(
      MaterialPageRoute(
        builder: (_) => RecipientFoodDetailsScreen(
          api: widget.api,
          initialListing: listing,
        ),
      ),
    );
    if (mounted) _loadListings();
  }

  Future<void> _openMyRequests() async {
    await Navigator.of(context).push<void>(
      MaterialPageRoute(
        builder: (_) => RecipientFoodRequestsScreen(
          api: widget.api,
          recoveryApi: widget.recoveryApi,
        ),
      ),
    );
    if (mounted) _loadListings();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(24, 20, 24, 12),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1000),
              child: Row(
                children: [
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Find food',
                          style: TextStyle(
                            color: Color(0xFF26372E),
                            fontSize: 26,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          'Explore food shared by your community.',
                          style: TextStyle(color: Color(0xFF69756C)),
                        ),
                      ],
                    ),
                  ),
                  OutlinedButton.icon(
                    key: const ValueKey('my-requests-button'),
                    onPressed: _openMyRequests,
                    icon: const Icon(Icons.receipt_long_outlined),
                    label: const Text('My requests'),
                  ),
                  const SizedBox(width: 8),
                  IconButton(
                    tooltip: 'Refresh donations',
                    onPressed: _loadListings,
                    icon: const Icon(Icons.refresh),
                  ),
                ],
              ),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(24, 0, 24, 12),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1000),
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final fieldWidth = constraints.maxWidth >= 700
                      ? 205.0
                      : (constraints.maxWidth - 12) / 2;
                  return Wrap(
                    spacing: 12,
                    runSpacing: 8,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      SizedBox(
                        width: constraints.maxWidth >= 700
                            ? constraints.maxWidth
                            : constraints.maxWidth,
                        child: TextField(
                          key: const ValueKey('food-search-field'),
                          controller: _searchController,
                          textInputAction: TextInputAction.search,
                          onSubmitted: (_) => _loadListings(),
                          decoration: InputDecoration(
                            labelText: 'Search food name',
                            prefixIcon: const Icon(Icons.search),
                            suffixIcon: IconButton(
                              tooltip: 'Search',
                              onPressed: _loadListings,
                              icon: const Icon(Icons.arrow_forward),
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                            isDense: true,
                          ),
                        ),
                      ),
                      SizedBox(
                        width: fieldWidth,
                        child: DropdownButtonFormField<FoodCategory?>(
                          key: const ValueKey('food-category-filter'),
                          initialValue: _category,
                          isExpanded: true,
                          decoration: _filterDecoration('Category'),
                          items: [
                            const DropdownMenuItem<FoodCategory?>(
                              value: null,
                              child: Text('All categories'),
                            ),
                            for (final category in FoodCategory.values)
                              DropdownMenuItem<FoodCategory?>(
                                value: category,
                                child: Text(
                                  foodCategoryLabel(category),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                          ],
                          onChanged: (value) {
                            _category = value;
                            _updateFilters();
                          },
                        ),
                      ),
                      SizedBox(
                        width: fieldWidth,
                        child: DropdownButtonFormField<FoodType?>(
                          key: const ValueKey('food-type-filter'),
                          initialValue: _foodType,
                          isExpanded: true,
                          decoration: _filterDecoration('Food type'),
                          items: [
                            const DropdownMenuItem<FoodType?>(
                              value: null,
                              child: Text('All food types'),
                            ),
                            for (final foodType in FoodType.values)
                              DropdownMenuItem<FoodType?>(
                                value: foodType,
                                child: Text(
                                  foodTypeLabel(foodType),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                          ],
                          onChanged: (value) {
                            _foodType = value;
                            _updateFilters();
                          },
                        ),
                      ),
                      SizedBox(
                        width: fieldWidth,
                        child: DropdownButtonFormField<FoodQuantityUnit?>(
                          key: const ValueKey('food-unit-filter'),
                          initialValue: _quantityUnit,
                          isExpanded: true,
                          decoration: _filterDecoration('Quantity unit'),
                          items: [
                            const DropdownMenuItem<FoodQuantityUnit?>(
                              value: null,
                              child: Text('All units'),
                            ),
                            for (final unit in FoodQuantityUnit.values)
                              DropdownMenuItem<FoodQuantityUnit?>(
                                value: unit,
                                child: Text(
                                  foodQuantityUnitLabel(unit),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                          ],
                          onChanged: (value) {
                            _quantityUnit = value;
                            _updateFilters();
                          },
                        ),
                      ),
                      SizedBox(
                        width: fieldWidth,
                        child: DropdownButtonFormField<FoodDonationSortOrder>(
                          key: const ValueKey('food-sort-filter'),
                          initialValue: _sortOrder,
                          isExpanded: true,
                          decoration: _filterDecoration('Sort by'),
                          items: const [
                            DropdownMenuItem(
                              value: FoodDonationSortOrder.newest,
                              child: Text('Newest'),
                            ),
                            DropdownMenuItem(
                              value: FoodDonationSortOrder.earliestExpiry,
                              child: Text('Earliest expiry'),
                            ),
                          ],
                          onChanged: (value) {
                            if (value == null) return;
                            _sortOrder = value;
                            _updateFilters();
                          },
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(24, 0, 24, 12),
          child: Center(
            child: ConstrainedBox(
              constraints: BoxConstraints(maxWidth: 1000),
              child: FoodSafetyDisclaimer(),
            ),
          ),
        ),
        Expanded(
          child: _isLoading
              ? const Center(child: CircularProgressIndicator())
              : _loadError != null
              ? _RecipientFoodError(
                  error: _loadError!,
                  onRetry: _loadListings,
                )
              : _listings.isEmpty
              ? _RecipientFoodEmpty(
                  onRefresh: _loadListings,
                  onClearFilters: () {
                    _searchController.clear();
                    _category = null;
                    _foodType = null;
                    _quantityUnit = null;
                    _sortOrder = FoodDonationSortOrder.newest;
                    _updateFilters();
                  },
                )
              : RefreshIndicator(
                  onRefresh: _loadListings,
                  child: ListView.builder(
                    key: const ValueKey('food-discovery-list'),
                    padding: const EdgeInsets.fromLTRB(24, 0, 24, 28),
                    itemCount: _listings.length,
                    itemBuilder: (context, index) {
                      final listing = _listings[index];
                      return Center(
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 1000),
                          child: FoodDonationDiscoveryCard(
                            listing: listing,
                            onTap: () => _openDonation(listing),
                          ),
                        ),
                      );
                    },
                  ),
                ),
        ),
      ],
    );
  }
}

class FoodDonationDiscoveryCard extends StatelessWidget {
  const FoodDonationDiscoveryCard({
    super.key,
    required this.listing,
    required this.onTap,
  });

  final FoodDonationListing listing;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final expiresSoon =
        listing.expiresAt.difference(DateTime.now().toUtc()) <=
        const Duration(hours: 2);
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Text(
                      listing.foodName,
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        color: const Color(0xFF26372E),
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  const Icon(Icons.chevron_right, color: Color(0xFF69756C)),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                '${foodCategoryLabel(listing.category)} · ${foodTypeLabel(listing.foodType)}',
                style: const TextStyle(color: Color(0xFF69756C)),
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  _InfoChip(
                    icon: Icons.inventory_2_outlined,
                    label:
                        '${formatQuantity(listing.quantity)} ${foodQuantityUnitLabel(listing.quantityUnit)}',
                  ),
                  if (listing.peopleServed != null)
                    _InfoChip(
                      icon: Icons.people_outline,
                      label: 'Serves ${listing.peopleServed}',
                    ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                '${listing.donorOrganizationName} · ${foodOrganizationTypeLabel(listing.donorOrganizationType)}',
                style: const TextStyle(
                  color: Color(0xFF56645B),
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                'Pickup: ${listing.pickupAddress}',
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(color: Color(0xFF69756C)),
              ),
              const SizedBox(height: 5),
              Text(
                'Prepared ${formatFoodDateTime(listing.preparationAt)}',
                style: const TextStyle(color: Color(0xFF69756C)),
              ),
              const SizedBox(height: 5),
              Text(
                'Safe to consume until ${formatFoodDateTime(listing.expiresAt)}',
                style: TextStyle(
                  color: expiresSoon
                      ? const Color(0xFF9A5A18)
                      : const Color(0xFF287A52),
                  fontWeight: FontWeight.w600,
                ),
              ),
              if (expiresSoon) ...[
                const SizedBox(height: 4),
                const Text(
                  'Expiring soon — please plan pickup promptly.',
                  style: TextStyle(color: Color(0xFF9A5A18), fontSize: 13),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class RecipientFoodDetailsScreen extends StatefulWidget {
  const RecipientFoodDetailsScreen({
    super.key,
    required this.api,
    required this.initialListing,
  });

  final RecipientFoodApi api;
  final FoodDonationListing initialListing;

  @override
  State<RecipientFoodDetailsScreen> createState() =>
      _RecipientFoodDetailsScreenState();
}

class _RecipientFoodDetailsScreenState
    extends State<RecipientFoodDetailsScreen> {
  late FoodDonationListing _listing = widget.initialListing;
  bool _isLoading = true;
  Object? _loadError;

  @override
  void initState() {
    super.initState();
    _loadDetails();
  }

  Future<void> _loadDetails() async {
    setState(() {
      _isLoading = true;
      _loadError = null;
    });
    try {
      final listing = await widget.api.getDonationDetails(
        widget.initialListing.donationId,
      );
      if (!mounted) return;
      setState(() {
        _listing = listing;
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

  Future<void> _requestFood() async {
    final sent = await Navigator.of(context).push<bool>(
      MaterialPageRoute(
        builder: (_) => FoodRequestFormScreen(
          api: widget.api,
          listing: _listing,
        ),
      ),
    );
    if (sent == true && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Your request is pending donor review.'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Food details')),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _loadError != null
          ? _RecipientFoodError(error: _loadError!, onRetry: _loadDetails)
          : SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 700),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _listing.foodName,
                        style: Theme.of(context).textTheme.headlineSmall
                            ?.copyWith(
                              color: const Color(0xFF26372E),
                              fontWeight: FontWeight.w700,
                            ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        '${foodCategoryLabel(_listing.category)} · ${foodTypeLabel(_listing.foodType)}',
                      ),
                      if (_listing.description != null) ...[
                        const SizedBox(height: 16),
                        Text(_listing.description!),
                      ],
                      const SizedBox(height: 20),
                      _DetailLine(
                        label: 'Available quantity',
                        value:
                            '${formatQuantity(_listing.quantity)} ${foodQuantityUnitLabel(_listing.quantityUnit)}',
                      ),
                      if (_listing.peopleServed != null)
                        _DetailLine(
                          label: 'People/meals served',
                          value: '${_listing.peopleServed}',
                        ),
                      _DetailLine(
                        label: 'Prepared',
                        value: formatFoodDateTime(_listing.preparationAt),
                      ),
                      _DetailLine(
                        label: 'Safe to consume until',
                        value: formatFoodDateTime(_listing.expiresAt),
                      ),
                      if (_listing.expiresAt.difference(
                            DateTime.now().toUtc(),
                          ) <=
                          const Duration(hours: 2))
                        const Padding(
                          padding: EdgeInsets.only(bottom: 12),
                          child: Text(
                            'Expiring soon — please plan pickup promptly.',
                            style: TextStyle(
                              color: Color(0xFF9A5A18),
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      _DetailLine(
                        label: 'Donor',
                        value:
                            '${_listing.donorOrganizationName} · ${foodOrganizationTypeLabel(_listing.donorOrganizationType)}',
                      ),
                      _DetailLine(
                        label: 'Pickup address',
                        value: _listing.pickupAddress,
                      ),
                      if (_listing.pickupInstructions != null)
                        _DetailLine(
                          label: 'Pickup instructions',
                          value: _listing.pickupInstructions!,
                        ),
                      const SizedBox(height: 12),
                      const FoodSafetyDisclaimer(),
                      const SizedBox(height: 18),
                      SizedBox(
                        width: double.infinity,
                        child: FilledButton.icon(
                          key: const ValueKey('request-food-button'),
                          onPressed: _requestFood,
                          icon: const Icon(Icons.send_outlined),
                          label: const Text('Request this food'),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
    );
  }
}

class FoodRequestFormScreen extends StatefulWidget {
  const FoodRequestFormScreen({
    super.key,
    required this.api,
    required this.listing,
  });

  final RecipientFoodApi api;
  final FoodDonationListing listing;

  @override
  State<FoodRequestFormScreen> createState() => _FoodRequestFormScreenState();
}

class _FoodRequestFormScreenState extends State<FoodRequestFormScreen> {
  late final TextEditingController _quantityController = TextEditingController(
    text: formatQuantity(widget.listing.quantity),
  );
  final _messageController = TextEditingController();
  bool _isSubmitting = false;
  bool _submitted = false;
  String? _quantityError;
  String? _submitError;

  @override
  void dispose() {
    _quantityController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  Future<void> _submitRequest() async {
    final quantity = double.tryParse(_quantityController.text.trim());
    if (quantity == null || !quantity.isFinite || quantity <= 0) {
      setState(() {
        _quantityError = 'Enter a quantity greater than zero.';
        _submitError = null;
      });
      return;
    }
    if (quantity > widget.listing.quantity) {
      setState(() {
        _quantityError =
            'Request no more than ${formatQuantity(widget.listing.quantity)} ${foodQuantityUnitLabel(widget.listing.quantityUnit)}.';
        _submitError = null;
      });
      return;
    }
    if (widget.listing.quantityUnit != FoodQuantityUnit.kilograms &&
        quantity != quantity.truncateToDouble()) {
      setState(() {
        _quantityError = 'Meals and packets must be whole numbers.';
        _submitError = null;
      });
      return;
    }
    setState(() {
      _quantityError = null;
      _submitError = null;
    });

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Send this food request?'),
        content: Text(
          'Request ${formatQuantity(quantity)} ${foodQuantityUnitLabel(widget.listing.quantityUnit)} of ${widget.listing.foodName}. This will not reserve or reduce the listed quantity.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Go back'),
          ),
          FilledButton(
            key: const ValueKey('confirm-food-request-button'),
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Confirm request'),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;

    setState(() => _isSubmitting = true);
    try {
      await widget.api.submitRequest(
        donationId: widget.listing.donationId,
        requestedQuantity: quantity,
        quantityUnit: widget.listing.quantityUnit,
        message: _messageController.text.trim(),
      );
      if (!mounted) return;
      setState(() {
        _isSubmitting = false;
        _submitted = true;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _isSubmitting = false;
        _submitError = '$error';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Request food')),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: _submitted
                ? _RequestSubmitted(onDone: () => Navigator.pop(context, true))
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.listing.foodName,
                        style: Theme.of(context).textTheme.headlineSmall
                            ?.copyWith(
                              color: const Color(0xFF26372E),
                              fontWeight: FontWeight.w700,
                            ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Available: ${formatQuantity(widget.listing.quantity)} ${foodQuantityUnitLabel(widget.listing.quantityUnit)}',
                      ),
                      const SizedBox(height: 20),
                      TextField(
                        key: const ValueKey('request-quantity-field'),
                        controller: _quantityController,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        decoration: InputDecoration(
                          labelText:
                              'Requested quantity (${foodQuantityUnitLabel(widget.listing.quantityUnit)})',
                          errorText: _quantityError,
                          border: const OutlineInputBorder(),
                        ),
                      ),
                      const SizedBox(height: 14),
                      TextField(
                        key: const ValueKey('request-message-field'),
                        controller: _messageController,
                        maxLines: 4,
                        maxLength: 1000,
                        decoration: const InputDecoration(
                          labelText: 'Optional message to the donor',
                          border: OutlineInputBorder(),
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'A request does not reserve the food or reduce its listed quantity. The donor will review it.',
                        style: TextStyle(
                          color: Color(0xFF69756C),
                          height: 1.5,
                        ),
                      ),
                      const SizedBox(height: 8),
                      const FoodSafetyDisclaimer(),
                      if (_submitError != null) ...[
                        const SizedBox(height: 12),
                        Text(
                          _submitError!,
                          key: const ValueKey('request-submit-error'),
                          style: TextStyle(
                            color: Theme.of(context).colorScheme.error,
                          ),
                        ),
                      ],
                      const SizedBox(height: 18),
                      SizedBox(
                        width: double.infinity,
                        child: FilledButton(
                          key: const ValueKey('send-food-request-button'),
                          onPressed: _isSubmitting ? null : _submitRequest,
                          child: _isSubmitting
                              ? const SizedBox(
                                  width: 20,
                                  height: 20,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                  ),
                                )
                              : const Text('Send request'),
                        ),
                      ),
                    ],
                  ),
          ),
        ),
      ),
    );
  }
}

class RecipientFoodRequestsScreen extends StatefulWidget {
  const RecipientFoodRequestsScreen({
    super.key,
    required this.api,
    required this.recoveryApi,
  });

  final RecipientFoodApi api;
  final FoodRecoveryApi recoveryApi;

  @override
  State<RecipientFoodRequestsScreen> createState() =>
      _RecipientFoodRequestsScreenState();
}

class _RecipientFoodRequestsScreenState
    extends State<RecipientFoodRequestsScreen> {
  bool _isLoading = true;
  Object? _loadError;
  List<RecipientFoodRequestView> _requests = [];
  List<FoodRecoveryUserReportView> _reports = [];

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
      final requests = await widget.api.getMyRequests();
      final reports = await widget.recoveryApi.getMyRejectionReports();
      if (!mounted) return;
      setState(() {
        _requests = requests;
        _reports = reports;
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

  Future<void> _openReport(
    RecipientFoodRequestView request,
    FoodRecoveryUserReportView? report,
  ) async {
    final saved = await Navigator.of(context).push<bool>(
      MaterialPageRoute(
        builder: (_) => FoodRejectionReportScreen(
          api: widget.recoveryApi,
          request: request,
          existingReport: report,
        ),
      ),
    );
    if (saved == true && mounted) await _loadRequests();
  }

  FoodRecoveryUserReportView? _reportFor(int requestId) {
    for (final report in _reports) {
      if (report.recipientFoodRequestId == requestId) return report;
    }
    return null;
  }

  Future<void> _cancelRequest(RecipientFoodRequestView request) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Cancel this request?'),
        content: Text('Cancel your request for ${request.donationName}?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Keep request'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Cancel request'),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;
    try {
      await widget.api.cancelRequest(request.requestId);
      if (!mounted) return;
      await _loadRequests();
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Request cancelled.')),
      );
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Could not cancel request: $error')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My requests'),
        actions: [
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
          ? _RecipientFoodError(error: _loadError!, onRetry: _loadRequests)
          : _requests.isEmpty
          ? const Center(
              child: Padding(
                padding: EdgeInsets.all(24),
                child: Text(
                  'You have not sent any food requests yet.',
                  textAlign: TextAlign.center,
                ),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(20),
              itemCount: _requests.length,
              itemBuilder: (context, index) {
                final request = _requests[index];
                final report = _reportFor(request.requestId);
                final canReport =
                    request.status == RecipientFoodRequestStatus.approved ||
                    request.status == RecipientFoodRequestStatus.pickedUp ||
                    request.status == RecipientFoodRequestStatus.delivered;
                return Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 760),
                    child: RecipientFoodRequestCard(
                      request: request,
                      onCancel:
                          request.status == RecipientFoodRequestStatus.pending
                          ? () => _cancelRequest(request)
                          : null,
                      report: report,
                      onReport:
                          canReport &&
                              (report == null ||
                                  report.status ==
                                      FoodRejectionReportStatus.pending)
                          ? () => _openReport(request, report)
                          : null,
                    ),
                  ),
                );
              },
            ),
    );
  }
}

class RecipientFoodRequestCard extends StatelessWidget {
  const RecipientFoodRequestCard({
    super.key,
    required this.request,
    required this.onCancel,
    required this.report,
    required this.onReport,
  });

  final RecipientFoodRequestView request;
  final VoidCallback? onCancel;
  final FoodRecoveryUserReportView? report;
  final VoidCallback? onReport;

  @override
  Widget build(BuildContext context) {
    final isPending = request.status == RecipientFoodRequestStatus.pending;
    final requestLabel = _recipientRequestStatusLabel(request);
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              request.donationName,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: const Color(0xFF26372E),
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Requested ${formatQuantity(request.requestedQuantity)} ${foodQuantityUnitLabel(request.quantityUnit)}',
            ),
            const SizedBox(height: 8),
            Chip(
              label: Text(requestLabel),
              avatar: Icon(
                _recipientRequestStatusIcon(request),
                size: 18,
              ),
              backgroundColor: isPending
                  ? const Color(0xFFE8F2EB)
                  : request.status == RecipientFoodRequestStatus.approved ||
                        request.status == RecipientFoodRequestStatus.pickedUp ||
                        request.status == RecipientFoodRequestStatus.delivered
                  ? const Color(0xFFE8F2EB)
                  : const Color(0xFFF3F1E9),
            ),
            if (request.deliveryOtp != null) ...[
              const SizedBox(height: 12),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: const Color(0xFFE8F2EB),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Your delivery code',
                      style: TextStyle(fontWeight: FontWeight.w700),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      request.deliveryOtp!,
                      key: ValueKey('delivery-otp-${request.requestId}'),
                      style: Theme.of(context).textTheme.headlineSmall
                          ?.copyWith(
                            letterSpacing: 4,
                            fontWeight: FontWeight.w700,
                          ),
                    ),
                    const Text(
                      'Tell this code to your assigned volunteer when the food arrives.',
                    ),
                  ],
                ),
              ),
            ],
            if (request.status == RecipientFoodRequestStatus.delivered) ...[
              const SizedBox(height: 10),
              const Text(
                'Delivery confirmed. Your donor has been notified.',
                key: ValueKey('delivery-confirmed'),
                style: TextStyle(
                  color: Color(0xFF287A52),
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
            if (request.message != null && request.message!.isNotEmpty) ...[
              const SizedBox(height: 4),
              Text('Your message: ${request.message}'),
            ],
            const SizedBox(height: 4),
            Text(
              'Safe to consume until ${formatFoodDateTime(request.donationExpiresAt)}',
              style: const TextStyle(color: Color(0xFF69756C)),
            ),
            if (report != null) ...[
              const SizedBox(height: 8),
              Text(
                'Food-safety report: ${_foodRecoveryReportStatusLabel(report!.status)}',
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
              if (report!.outcome != null)
                Text(
                  'Final outcome: ${_foodRecoveryOutcomeLabel(report!.outcome!)}',
                ),
              if (report!.outcomeNotes != null) Text(report!.outcomeNotes!),
            ],
            if (onReport != null) ...[
              const SizedBox(height: 8),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton.icon(
                  key: ValueKey('report-food-problem-${request.requestId}'),
                  onPressed: onReport,
                  icon: const Icon(Icons.report_outlined),
                  label: Text(
                    report == null ? 'Report a problem' : 'Update report',
                  ),
                ),
              ),
            ],
            if (onCancel != null) ...[
              const SizedBox(height: 8),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton.icon(
                  onPressed: onCancel,
                  icon: const Icon(Icons.cancel_outlined),
                  label: const Text('Cancel request'),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  String _foodRecoveryReportStatusLabel(FoodRejectionReportStatus status) =>
      switch (status) {
        FoodRejectionReportStatus.pending => 'Awaiting administrator review',
        FoodRejectionReportStatus.awaitingRecovery =>
          'Finding a recovery partner',
        FoodRejectionReportStatus.inRecovery => 'Recovery in progress',
        FoodRejectionReportStatus.resolved => 'Resolved',
        FoodRejectionReportStatus.dismissed => 'Closed after review',
      };

  String _foodRecoveryOutcomeLabel(FoodRecoveryOutcome outcome) =>
      switch (outcome) {
        FoodRecoveryOutcome.animalFeed => 'Animal feed',
        FoodRecoveryOutcome.biogas => 'Biogas',
        FoodRecoveryOutcome.compost => 'Compost',
        FoodRecoveryOutcome.authorizedWasteTreatment =>
          'Authorized waste treatment',
      };
}

String _recipientRequestStatusLabel(RecipientFoodRequestView request) {
  if (request.status == RecipientFoodRequestStatus.approved) {
    return switch (request.donationStatus) {
      FoodDonationStatus.pickedUp => 'Picked up',
      FoodDonationStatus.delivered => 'Delivered',
      _ => 'Approved',
    };
  }
  return switch (request.status) {
    RecipientFoodRequestStatus.pending => 'Pending donor review',
    RecipientFoodRequestStatus.approved => 'Approved',
    RecipientFoodRequestStatus.pickedUp => 'Picked up',
    RecipientFoodRequestStatus.delivered => 'Delivered',
    RecipientFoodRequestStatus.rejected => 'Rejected',
    RecipientFoodRequestStatus.cancelled => 'Cancelled',
  };
}

IconData _recipientRequestStatusIcon(RecipientFoodRequestView request) {
  if (request.status == RecipientFoodRequestStatus.approved) {
    return switch (request.donationStatus) {
      FoodDonationStatus.pickedUp => Icons.local_shipping_outlined,
      FoodDonationStatus.delivered => Icons.check_circle_outline,
      _ => Icons.check_circle_outline,
    };
  }
  return switch (request.status) {
    RecipientFoodRequestStatus.pending => Icons.hourglass_top,
    RecipientFoodRequestStatus.approved => Icons.check_circle_outline,
    RecipientFoodRequestStatus.pickedUp => Icons.local_shipping_outlined,
    RecipientFoodRequestStatus.delivered => Icons.check_circle_outline,
    RecipientFoodRequestStatus.rejected => Icons.block_outlined,
    RecipientFoodRequestStatus.cancelled => Icons.cancel_outlined,
  };
}

class FoodSafetyDisclaimer extends StatelessWidget {
  const FoodSafetyDisclaimer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF4E3),
        borderRadius: BorderRadius.circular(14),
      ),
      child: const Text(
        'FoodBridge connects donors and recipients but does not independently guarantee food quality or safety. Please check the listed safe-to-consume time and coordinate pickup carefully.',
        style: TextStyle(color: Color(0xFF755627), height: 1.45, fontSize: 13),
      ),
    );
  }
}

class _RequestSubmitted extends StatelessWidget {
  const _RequestSubmitted({required this.onDone});

  final VoidCallback onDone;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.check_circle_outline,
              color: Color(0xFF287A52),
              size: 48,
            ),
            const SizedBox(height: 14),
            Text(
              'Request sent',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Your request has been sent and is awaiting donor review. It does not reserve or reduce the listed food quantity.',
              textAlign: TextAlign.center,
              style: TextStyle(height: 1.5),
            ),
            const SizedBox(height: 18),
            FilledButton(onPressed: onDone, child: const Text('Done')),
          ],
        ),
      ),
    );
  }
}

class _RecipientFoodError extends StatelessWidget {
  const _RecipientFoodError({
    required this.error,
    required this.onRetry,
  });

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
            const Icon(Icons.cloud_off_outlined, size: 38),
            const SizedBox(height: 12),
            const Text(
              'Food listings could not be loaded.',
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 6),
            Text(
              '$error',
              textAlign: TextAlign.center,
              style: const TextStyle(color: Color(0xFF69756C)),
            ),
            const SizedBox(height: 14),
            FilledButton.icon(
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

class _RecipientFoodEmpty extends StatelessWidget {
  const _RecipientFoodEmpty({
    required this.onRefresh,
    required this.onClearFilters,
  });

  final VoidCallback onRefresh;
  final VoidCallback onClearFilters;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.search_off_outlined,
              size: 40,
              color: Color(0xFF287A52),
            ),
            const SizedBox(height: 12),
            const Text(
              'No available food matches these filters.',
              textAlign: TextAlign.center,
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 14),
            Wrap(
              spacing: 8,
              children: [
                OutlinedButton(
                  onPressed: onClearFilters,
                  child: const Text('Clear filters'),
                ),
                TextButton(
                  onPressed: onRefresh,
                  child: const Text('Refresh'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoChip extends StatelessWidget {
  const _InfoChip({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Chip(
      visualDensity: VisualDensity.compact,
      avatar: Icon(icon, size: 17),
      label: Text(label),
      backgroundColor: const Color(0xFFE8F2EB),
      side: BorderSide.none,
    );
  }
}

class _DetailLine extends StatelessWidget {
  const _DetailLine({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              color: Color(0xFF69756C),
              fontSize: 13,
            ),
          ),
          const SizedBox(height: 3),
          Text(value, style: const TextStyle(fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}

InputDecoration _filterDecoration(String label) {
  return InputDecoration(
    labelText: label,
    border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
    isDense: true,
  );
}

String foodCategoryLabel(FoodCategory category) => switch (category) {
  FoodCategory.rice => 'Rice',
  FoodCategory.meals => 'Meals',
  FoodCategory.snacks => 'Snacks',
  FoodCategory.fruits => 'Fruits',
  FoodCategory.vegetables => 'Vegetables',
  FoodCategory.bakery => 'Bakery',
  FoodCategory.other => 'Other',
};

String foodTypeLabel(FoodType foodType) => switch (foodType) {
  FoodType.vegetarian => 'Vegetarian',
  FoodType.nonVegetarian => 'Non-vegetarian',
  FoodType.vegan => 'Vegan',
};

String foodQuantityUnitLabel(FoodQuantityUnit unit) => switch (unit) {
  FoodQuantityUnit.meals => 'Meals',
  FoodQuantityUnit.kilograms => 'Kilograms',
  FoodQuantityUnit.packets => 'Packets',
};

String foodOrganizationTypeLabel(FoodBridgeOrganizationType type) {
  return switch (type) {
    FoodBridgeOrganizationType.restaurant => 'Restaurant',
    FoodBridgeOrganizationType.hostel => 'Hostel',
    FoodBridgeOrganizationType.household => 'Household',
    FoodBridgeOrganizationType.weddingFunctionHall => 'Function hall',
    FoodBridgeOrganizationType.ngo => 'NGO',
    FoodBridgeOrganizationType.orphanage => 'Orphanage',
    FoodBridgeOrganizationType.oldAgeHome => 'Old-age home',
    FoodBridgeOrganizationType.charityOrganization => 'Charity organization',
    FoodBridgeOrganizationType.other => 'Other',
  };
}

String formatQuantity(double quantity) {
  return quantity == quantity.truncateToDouble()
      ? quantity.toInt().toString()
      : quantity.toString();
}

String formatFoodDateTime(DateTime dateTime) {
  final local = dateTime.toLocal();
  final date =
      '${local.year.toString().padLeft(4, '0')}-'
      '${local.month.toString().padLeft(2, '0')}-'
      '${local.day.toString().padLeft(2, '0')}';
  final time =
      '${local.hour.toString().padLeft(2, '0')}:'
      '${local.minute.toString().padLeft(2, '0')}';
  return '$date at $time';
}
