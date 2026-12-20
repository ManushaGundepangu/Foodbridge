// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:foodbridge_client/foodbridge_client.dart';

class FoodBridgeImpactScreen extends StatefulWidget {
  const FoodBridgeImpactScreen({
    super.key,
    required this.loadStatistics,
  });

  final Future<FoodBridgeImpactStatistics> Function() loadStatistics;

  @override
  State<FoodBridgeImpactScreen> createState() => _FoodBridgeImpactScreenState();
}

class _FoodBridgeImpactScreenState extends State<FoodBridgeImpactScreen> {
  bool _isLoading = true;
  Object? _loadError;
  FoodBridgeImpactStatistics? _statistics;

  @override
  void initState() {
    super.initState();
    _loadStatistics();
  }

  Future<void> _loadStatistics() async {
    setState(() {
      _isLoading = true;
      _loadError = null;
    });
    try {
      final statistics = await widget.loadStatistics();
      if (!mounted) return;
      setState(() {
        _statistics = statistics;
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

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: _loadStatistics,
      child: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 900),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Community impact',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      color: const Color(0xFF26372E),
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Counts below come from FoodBridge donation records.',
                    style: TextStyle(color: Color(0xFF69756C)),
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
                    _ImpactError(error: _loadError!, onRetry: _loadStatistics)
                  else if (_statistics != null)
                    Wrap(
                      spacing: 14,
                      runSpacing: 14,
                      children: [
                        _ImpactStatCard(
                          label: 'Donations shared',
                          value: _statistics!.totalDonations,
                          icon: Icons.volunteer_activism_outlined,
                        ),
                        _ImpactStatCard(
                          label: 'Available now',
                          value: _statistics!.availableDonations,
                          icon: Icons.inventory_2_outlined,
                        ),
                        _ImpactStatCard(
                          label: 'Delivered',
                          value: _statistics!.deliveredDonations,
                          icon: Icons.local_shipping_outlined,
                        ),
                      ],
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

class _ImpactStatCard extends StatelessWidget {
  const _ImpactStatCard({
    required this.label,
    required this.value,
    required this.icon,
  });

  final String label;
  final int value;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 250,
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icon, color: const Color(0xFF287A52), size: 25),
              const SizedBox(height: 14),
              Text(
                '$value',
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  color: const Color(0xFF26372E),
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 4),
              Text(label, style: const TextStyle(color: Color(0xFF69756C))),
            ],
          ),
        ),
      ),
    );
  }
}

class _ImpactError extends StatelessWidget {
  const _ImpactError({required this.error, required this.onRetry});

  final Object error;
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
            Text('Could not load community impact: $error'),
            const SizedBox(height: 8),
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
