import 'package:flutter/material.dart';
import 'package:foodbridge_client/foodbridge_client.dart';

class FoodBridgeProfileScreen extends StatelessWidget {
  const FoodBridgeProfileScreen({
    super.key,
    required this.profile,
    required this.onEdit,
    required this.onSignOut,
  });

  final FoodBridgeProfile profile;
  final VoidCallback onEdit;
  final VoidCallback onSignOut;

  @override
  Widget build(BuildContext context) {
    final role = switch (profile.accountRole) {
      FoodBridgeAccountRole.donor => 'Donor',
      FoodBridgeAccountRole.recipient => 'Recipient',
      FoodBridgeAccountRole.volunteer => 'Volunteer',
    };
    final organizationType = switch (profile.organizationType) {
      FoodBridgeOrganizationType.restaurant => 'Restaurant',
      FoodBridgeOrganizationType.hostel => 'Hostel',
      FoodBridgeOrganizationType.household => 'Household',
      FoodBridgeOrganizationType.weddingFunctionHall =>
        'Wedding / Function Hall',
      FoodBridgeOrganizationType.ngo => 'NGO',
      FoodBridgeOrganizationType.orphanage => 'Orphanage',
      FoodBridgeOrganizationType.oldAgeHome => 'Old-age home',
      FoodBridgeOrganizationType.charityOrganization => 'Charity organization',
      FoodBridgeOrganizationType.other => 'Other',
    };
    final requiresVerification =
        (profile.accountRole == FoodBridgeAccountRole.recipient &&
            profile.organizationType == FoodBridgeOrganizationType.ngo) ||
        (profile.accountRole == FoodBridgeAccountRole.donor &&
            profile.organizationType ==
                FoodBridgeOrganizationType.weddingFunctionHall);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 760),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Your profile',
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  color: const Color(0xFF26372E),
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 20),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(22),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        profile.fullName,
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          color: const Color(0xFF26372E),
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      if (profile.email != null) ...[
                        const SizedBox(height: 5),
                        Text(
                          profile.email!,
                          style: TextStyle(
                            color: Theme.of(
                              context,
                            ).colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                      const SizedBox(height: 20),
                      _ProfileDetail(label: 'Account type', value: role),
                      _ProfileDetail(
                        label: 'Organization type',
                        value: organizationType,
                      ),
                      _ProfileDetail(
                        label: 'Organization',
                        value: profile.organizationName,
                      ),
                      _ProfileDetail(
                        label: 'Phone',
                        value: profile.phoneNumber,
                      ),
                      _ProfileDetail(
                        label: 'Address',
                        value:
                            '${profile.address}, ${profile.city}, ${profile.state} ${profile.postalCode}',
                      ),
                      _ProfileDetail(
                        label: 'Approximate location',
                        value: profile.shareLocationForMatching
                            ? 'Shared for matching'
                            : 'Not shared',
                      ),
                      if (requiresVerification) ...[
                        const Divider(height: 28),
                        _ProfileDetail(
                          label: 'Organization verification',
                          value: _verificationLabel(
                            profile.ngoVerificationStatus,
                          ),
                        ),
                      ],
                      const Divider(height: 28),
                      _ProfileDetail(
                        label: 'Profile created',
                        value: _dateLabel(profile.createdAt),
                      ),
                      const SizedBox(height: 18),
                      Wrap(
                        spacing: 12,
                        runSpacing: 8,
                        children: [
                          FilledButton.icon(
                            onPressed: onEdit,
                            icon: const Icon(Icons.edit_outlined),
                            label: const Text('Edit profile'),
                          ),
                          OutlinedButton.icon(
                            onPressed: onSignOut,
                            icon: const Icon(Icons.logout),
                            label: const Text('Sign out'),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _verificationLabel(NgoVerificationStatus status) => switch (status) {
    NgoVerificationStatus.notApplicable => 'Not applicable',
    NgoVerificationStatus.pending => 'Pending approval',
    NgoVerificationStatus.approved => 'Verified',
    NgoVerificationStatus.rejected => 'Not approved',
  };

  String _dateLabel(DateTime date) =>
      '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
}

class _ProfileDetail extends StatelessWidget {
  const _ProfileDetail({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 140,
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
