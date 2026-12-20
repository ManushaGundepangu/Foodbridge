// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:foodbridge_client/foodbridge_client.dart';

import '../volunteer_delivery_api.dart';

class VolunteerDeliveryScreen extends StatefulWidget {
  const VolunteerDeliveryScreen({super.key, required this.api});

  final VolunteerDeliveryApi api;

  @override
  State<VolunteerDeliveryScreen> createState() =>
      _VolunteerDeliveryScreenState();
}

class _VolunteerDeliveryScreenState extends State<VolunteerDeliveryScreen> {
  bool _isLoading = true;
  Object? _loadError;
  List<VolunteerDeliveryRequestView> _requests = [];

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
      final requests = await widget.api.getMyAssignedDeliveryRequests();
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

  Future<void> _onDeliveryConfirmed() async {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Delivery confirmed.')),
    );
    await _loadRequests();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Assigned deliveries'),
        actions: [
          IconButton(
            tooltip: 'Refresh deliveries',
            onPressed: _loadRequests,
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _loadError != null
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text('Could not load assigned deliveries: $_loadError'),
                    const SizedBox(height: 12),
                    OutlinedButton.icon(
                      onPressed: _loadRequests,
                      icon: const Icon(Icons.refresh),
                      label: const Text('Try again'),
                    ),
                  ],
                ),
              ),
            )
          : _requests.isEmpty
          ? const Center(
              child: Padding(
                padding: EdgeInsets.all(24),
                child: Text('You have no assigned deliveries.'),
              ),
            )
          : RefreshIndicator(
              onRefresh: _loadRequests,
              child: ListView.builder(
                padding: const EdgeInsets.all(20),
                itemCount: _requests.length,
                itemBuilder: (context, index) {
                  final request = _requests[index];
                  return _VolunteerDeliveryCard(
                    request: request,
                    onOpen: () => Navigator.of(context).push<void>(
                      MaterialPageRoute(
                        builder: (_) => _VolunteerDeliveryDetailsScreen(
                          request: request,
                          onConfirm: (otp) => widget.api.confirmRequestDelivery(
                            requestId: request.requestId,
                            otp: otp,
                          ),
                          onDelivered: _onDeliveryConfirmed,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
    );
  }
}

class _VolunteerDeliveryCard extends StatelessWidget {
  const _VolunteerDeliveryCard({required this.request, required this.onOpen});

  final VolunteerDeliveryRequestView request;
  final VoidCallback onOpen;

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
              request.donationName,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: const Color(0xFF26372E),
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 8),
            Text('Deliver to ${request.recipientName}'),
            const SizedBox(height: 8),
            Chip(label: Text(_deliveryStatusLabel(request.status))),
            const SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: onOpen,
                icon: const Icon(Icons.open_in_new),
                label: const Text('Open delivery'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _VolunteerDeliveryDetailsScreen extends StatefulWidget {
  const _VolunteerDeliveryDetailsScreen({
    required this.request,
    required this.onConfirm,
    required this.onDelivered,
  });

  final VolunteerDeliveryRequestView request;
  final Future<bool> Function(String otp) onConfirm;
  final Future<void> Function() onDelivered;

  @override
  State<_VolunteerDeliveryDetailsScreen> createState() =>
      _VolunteerDeliveryDetailsScreenState();
}

class _VolunteerDeliveryDetailsScreenState
    extends State<_VolunteerDeliveryDetailsScreen> {
  final _otpController = TextEditingController();
  late RecipientFoodRequestStatus _status;
  bool _isVerifying = false;
  String? _message;

  @override
  void initState() {
    super.initState();
    _status = widget.request.status;
  }

  @override
  void dispose() {
    _otpController.dispose();
    super.dispose();
  }

  Future<void> _verify() async {
    if (_status != RecipientFoodRequestStatus.pickedUp) return;
    setState(() {
      _isVerifying = true;
      _message = null;
    });
    try {
      final confirmed = await widget.onConfirm(_otpController.text);
      if (!mounted) return;
      if (!confirmed) {
        setState(() {
          _isVerifying = false;
          _message = 'That code is not correct. Ask the recipient to check it.';
        });
        return;
      }
      setState(() {
        _isVerifying = false;
        _status = RecipientFoodRequestStatus.delivered;
        _message = null;
      });
      await widget.onDelivered();
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _isVerifying = false;
        _message = 'Could not confirm delivery: $error';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final request = widget.request;
    return Scaffold(
      appBar: AppBar(title: const Text('Delivery details')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(
            request.donationName,
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 8),
          Chip(label: Text(_deliveryStatusLabel(_status))),
          const SizedBox(height: 20),
          _DetailsSection(
            title: 'Food details',
            children: [
              if (request.description?.isNotEmpty == true)
                Text(request.description!),
              if (request.category != null)
                Text('Category: ${_enumLabel(request.category!.name)}'),
              if (request.foodType != null)
                Text('Type: ${_enumLabel(request.foodType!.name)}'),
              if (request.requestedQuantity != null &&
                  request.quantityUnit != null)
                Text(
                  'Requested: ${_formatQuantity(request.requestedQuantity!)} '
                  '${_enumLabel(request.quantityUnit!.name)}',
                ),
            ],
          ),
          const SizedBox(height: 12),
          _DetailsSection(
            title: 'Pickup location',
            children: [
              Text(request.pickupAddress ?? 'Pickup location unavailable'),
              if (request.pickupInstructions?.isNotEmpty == true)
                Text('Instructions: ${request.pickupInstructions}'),
            ],
          ),
          const SizedBox(height: 12),
          _DetailsSection(
            title: 'Recipient details',
            children: [
              Text(request.recipientName),
              if (request.recipientPhoneNumber?.isNotEmpty == true)
                Text('Phone: ${request.recipientPhoneNumber}'),
              const SizedBox(height: 4),
              Text('Delivery address: ${request.deliveryAddress}'),
            ],
          ),
          const SizedBox(height: 20),
          if (_status == RecipientFoodRequestStatus.pickedUp) ...[
            TextField(
              controller: _otpController,
              keyboardType: TextInputType.number,
              maxLength: 6,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              decoration: const InputDecoration(
                labelText: 'Recipient delivery code',
                border: OutlineInputBorder(),
                counterText: '',
              ),
            ),
            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: _isVerifying ? null : _verify,
                icon: _isVerifying
                    ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.verified_outlined),
                label: Text(
                  _isVerifying ? 'Checking code…' : 'Confirm delivery',
                ),
              ),
            ),
          ] else if (_status == RecipientFoodRequestStatus.approved) ...[
            const Text(
              'OTP confirmation is available after the donor marks this '
              'delivery as picked up.',
            ),
          ],
          if (_message != null) ...[
            const SizedBox(height: 10),
            Text(
              _message!,
              style: TextStyle(
                color: _status == RecipientFoodRequestStatus.delivered
                    ? const Color(0xFF287A52)
                    : Theme.of(context).colorScheme.error,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _DetailsSection extends StatelessWidget {
  const _DetailsSection({required this.title, required this.children});

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            ...children,
          ],
        ),
      ),
    );
  }
}

String _deliveryStatusLabel(RecipientFoodRequestStatus status) =>
    switch (status) {
      RecipientFoodRequestStatus.approved => 'Approved - awaiting pickup',
      RecipientFoodRequestStatus.pickedUp =>
        'Picked up - awaiting delivery confirmation',
      RecipientFoodRequestStatus.delivered => 'Delivered',
      RecipientFoodRequestStatus.pending => 'Pending',
      RecipientFoodRequestStatus.rejected => 'Rejected',
      RecipientFoodRequestStatus.cancelled => 'Cancelled',
    };

String _enumLabel(String value) {
  final words = value.replaceAllMapped(
    RegExp(r'([a-z])([A-Z])'),
    (match) => '${match[1]} ${match[2]}',
  );
  return words[0].toUpperCase() + words.substring(1);
}

String _formatQuantity(double quantity) {
  if (quantity == quantity.roundToDouble()) return quantity.toInt().toString();
  return quantity.toString();
}
