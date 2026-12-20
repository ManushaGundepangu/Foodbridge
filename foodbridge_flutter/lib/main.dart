import 'dart:async';

// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:foodbridge_client/foodbridge_client.dart'
    show
        Client,
        FoodBridgeAccountRole,
        FoodBridgeDeliveryNotification,
        FoodBridgeProfile,
        FoodBridgeUserRole;
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';

import 'client.dart';
import 'food_recovery_api.dart';
import 'recipient_food_api.dart';
import 'role_navigation.dart';
import 'screens/admin_dashboard_screen.dart';
import 'screens/auth_screen.dart';
import 'screens/food_donations_screen.dart';
import 'screens/food_recovery_screens.dart';
import 'screens/impact_screen.dart';
import 'screens/profile_details_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/recipient_food_screen.dart';
import 'screens/volunteer_delivery_screen.dart';
import 'volunteer_delivery_api.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeClient();
  runApp(const FoodBridgeApp());
}

ThemeData _buildTheme() {
  return ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: const Color(0xFF287A52),
      brightness: Brightness.light,
      surface: const Color(0xFFFCFAF6),
    ),
    scaffoldBackgroundColor: const Color(0xFFFCFAF6),
    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFFFCFAF6),
      surfaceTintColor: Colors.transparent,
    ),
    cardTheme: CardThemeData(
      color: Colors.white,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: const BorderSide(color: Color(0xFFEAE8E0)),
      ),
    ),
  );
}

class FoodBridgeApp extends StatelessWidget {
  const FoodBridgeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FoodBridge',
      theme: _buildTheme(),
      home: FoodBridgeShell(appClient: client),
    );
  }
}

class FoodBridgeShell extends StatefulWidget {
  const FoodBridgeShell({super.key, this.appClient});

  final Client? appClient;

  @override
  State<FoodBridgeShell> createState() => _FoodBridgeShellState();
}

class _FoodBridgeShellState extends State<FoodBridgeShell> {
  Client get _appClient => widget.appClient ?? client;

  int _selectedIndex = 0;
  bool _isAuthenticated = false;
  bool _isLoadingProfile = false;
  bool _isEditingProfile = false;
  FoodBridgeUserRole? _role;
  FoodBridgeProfile? _profile;
  Object? _profileLoadError;
  int _profileLoadRequest = 0;
  StreamSubscription<FoodBridgeDeliveryNotification>?
  _deliveryNotificationSubscription;
  int _deliveryNotificationGeneration = 0;

  @override
  void initState() {
    super.initState();
    _isAuthenticated = _appClient.auth.isAuthenticated;
    _isLoadingProfile = _isAuthenticated;
    _appClient.auth.authInfoListenable.addListener(_onAuthInfoChanged);
    if (_isAuthenticated) _loadAccount();
  }

  @override
  void dispose() {
    _appClient.auth.authInfoListenable.removeListener(_onAuthInfoChanged);
    _deliveryNotificationGeneration++;
    unawaited(_deliveryNotificationSubscription?.cancel());
    super.dispose();
  }

  void _selectDestination(int index) {
    setState(() => _selectedIndex = index);
  }

  void _onAuthInfoChanged() {
    final isAuthenticated = _appClient.auth.isAuthenticated;
    if (isAuthenticated == _isAuthenticated) return;

    _profileLoadRequest++;
    setState(() {
      _isAuthenticated = isAuthenticated;
      _isLoadingProfile = isAuthenticated;
      _isEditingProfile = false;
      _role = null;
      _profile = null;
      _profileLoadError = null;
      _selectedIndex = 0;
    });
    _listenForDeliveryNotifications(null, null);
    if (isAuthenticated) _loadAccount();
  }

  Future<void> _loadAccount() async {
    final request = ++_profileLoadRequest;
    try {
      final role = await _appClient.foodBridgeProfile.getCurrentRole();
      final profile = await _appClient.foodBridgeProfile.getMine();
      if (!mounted || request != _profileLoadRequest) return;
      if (profile != null && role == null) {
        throw StateError('Your saved FoodBridge role could not be determined.');
      }
      setState(() {
        _role = role;
        _profile = profile;
        _isLoadingProfile = false;
        _profileLoadError = null;
      });
      _listenForDeliveryNotifications(role, profile);
    } catch (error) {
      if (!mounted || request != _profileLoadRequest) return;
      setState(() {
        _isLoadingProfile = false;
        _profileLoadError = error;
      });
    }
  }

  void _listenForDeliveryNotifications(
    FoodBridgeUserRole? role,
    FoodBridgeProfile? profile,
  ) {
    final generation = ++_deliveryNotificationGeneration;
    unawaited(_deliveryNotificationSubscription?.cancel());
    _deliveryNotificationSubscription = null;
    if (profile == null ||
        (role != FoodBridgeUserRole.donor &&
            role != FoodBridgeUserRole.recipient)) {
      return;
    }

    _deliveryNotificationSubscription = _appClient.foodDonation
        .listenForMyDeliveryNotifications()
        .listen(
          (notification) {
            if (!mounted || generation != _deliveryNotificationGeneration) {
              return;
            }
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  '${notification.title}: ${notification.message}',
                ),
              ),
            );
          },
          onError: (Object error, StackTrace _) {
            if (!mounted || generation != _deliveryNotificationGeneration) {
              return;
            }
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('Delivery notifications unavailable: $error'),
              ),
            );
          },
        );
  }

  Future<void> _signOut() async {
    try {
      await _appClient.auth.signOutDevice();
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Could not sign out: $error')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    if (!_isAuthenticated) {
      return FoodBridgeAuthScreen(appClient: _appClient);
    }

    if (_isLoadingProfile) {
      return const _AccountLoadingScreen();
    }

    if (_profileLoadError != null) {
      return _ProfileLoadErrorScreen(
        error: _profileLoadError!,
        onRetry: _loadAccount,
        onSignOut: _signOut,
      );
    }

    final profile = _profile;
    final role = _role;
    if (role == null || (profile == null && role != FoodBridgeUserRole.admin)) {
      return FoodBridgeProfileDetailsScreen(
        appClient: _appClient,
        onSaved: _onProfileSaved,
        onSignOut: _signOut,
      );
    }

    if (_isEditingProfile && profile != null) {
      return FoodBridgeProfileDetailsScreen(
        appClient: _appClient,
        profile: profile,
        onCancel: () => setState(() => _isEditingProfile = false),
        onSaved: _onProfileSaved,
      );
    }

    return _buildNavigationShell(context, role, profile);
  }

  void _onProfileSaved(FoodBridgeProfile profile) {
    setState(() {
      _profile = profile;
      if (_role != FoodBridgeUserRole.admin) {
        if (_role != FoodBridgeUserRole.partner) {
          _role = switch (profile.accountRole) {
            FoodBridgeAccountRole.donor => FoodBridgeUserRole.donor,
            FoodBridgeAccountRole.recipient => FoodBridgeUserRole.recipient,
            FoodBridgeAccountRole.volunteer => FoodBridgeUserRole.volunteer,
          };
        }
      }
      _isEditingProfile = false;
      _selectedIndex = 0;
    });
    _listenForDeliveryNotifications(_role, profile);
  }

  Widget _buildNavigationShell(
    BuildContext context,
    FoodBridgeUserRole role,
    FoodBridgeProfile? profile,
  ) {
    final destinations = foodBridgeDestinationsForRole(role);
    if (_selectedIndex >= destinations.length) _selectedIndex = 0;
    final selectedDestination = destinations[_selectedIndex];

    return LayoutBuilder(
      builder: (context, constraints) {
        final isWide = constraints.maxWidth >= 900;
        final page = switch (selectedDestination.page) {
          FoodBridgeDestinationPage.home => _HomePage(
            role: role,
            onNavigate: _selectDestination,
          ),
          FoodBridgeDestinationPage.donateFood => FoodDonationsScreen(
            appClient: _appClient,
          ),
          FoodBridgeDestinationPage.findFood => RecipientFoodDiscoveryScreen(
            api: ServerpodRecipientFoodApi(_appClient),
            recoveryApi: ServerpodFoodRecoveryApi(_appClient),
          ),
          FoodBridgeDestinationPage.recoveryOffers => FoodRecoveryPartnerScreen(
            api: ServerpodFoodRecoveryApi(_appClient),
          ),
          FoodBridgeDestinationPage.deliveries => VolunteerDeliveryScreen(
            api: ServerpodVolunteerDeliveryApi(_appClient),
          ),
          FoodBridgeDestinationPage.impact => FoodBridgeImpactScreen(
            loadStatistics: () =>
                _appClient.foodBridgeStatistics.getImpactStatistics(),
          ),
          FoodBridgeDestinationPage.profile =>
            profile == null
                ? _AdminAccountPage(onSignOut: _signOut)
                : FoodBridgeProfileScreen(
                    profile: profile,
                    onEdit: () => setState(() => _isEditingProfile = true),
                    onSignOut: _signOut,
                  ),
          FoodBridgeDestinationPage.admin => FoodBridgeAdminDashboardScreen(
            appClient: _appClient,
          ),
        };
        final profileIndex = destinations.indexWhere(
          (destination) =>
              destination.page == FoodBridgeDestinationPage.profile,
        );

        return Scaffold(
          appBar: isWide
              ? null
              : AppBar(
                  title: const _BrandLockup(),
                  actions: role == FoodBridgeUserRole.admin
                      ? [
                          TextButton(
                            onPressed: _signOut,
                            child: const Text('Sign out'),
                          ),
                          const SizedBox(width: 8),
                        ]
                      : profileIndex < 0
                      ? null
                      : [
                          IconButton(
                            tooltip: 'Profile',
                            onPressed: () => _selectDestination(profileIndex),
                            icon: const Icon(Icons.person_outline),
                          ),
                          const SizedBox(width: 8),
                        ],
                ),
          body: isWide
              ? Row(
                  children: [
                    _DesktopNavigation(
                      destinations: destinations,
                      selectedIndex: _selectedIndex,
                      onDestinationSelected: _selectDestination,
                    ),
                    Expanded(
                      child: Column(
                        children: [
                          const _DesktopHeader(),
                          Expanded(child: page),
                        ],
                      ),
                    ),
                  ],
                )
              : page,
          bottomNavigationBar: isWide
              ? null
              : NavigationBar(
                  selectedIndex: _selectedIndex,
                  onDestinationSelected: _selectDestination,
                  destinations: [
                    for (final destination in destinations)
                      NavigationDestination(
                        icon: Icon(destination.icon),
                        selectedIcon: Icon(destination.selectedIcon),
                        label: destination.label,
                      ),
                  ],
                ),
        );
      },
    );
  }
}

class _AccountLoadingScreen extends StatelessWidget {
  const _AccountLoadingScreen();

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircularProgressIndicator(),
            SizedBox(height: 16),
            Text('Loading your FoodBridge profile…'),
          ],
        ),
      ),
    );
  }
}

class _ProfileLoadErrorScreen extends StatelessWidget {
  const _ProfileLoadErrorScreen({
    required this.error,
    required this.onRetry,
    required this.onSignOut,
  });

  final Object error;
  final VoidCallback onRetry;
  final VoidCallback onSignOut;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 480),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.cloud_off_outlined, size: 40),
                const SizedBox(height: 16),
                const Text(
                  'We couldn’t load your profile.',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 8),
                Text(
                  '$error',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 18),
                Wrap(
                  spacing: 12,
                  children: [
                    FilledButton(
                      onPressed: onRetry,
                      child: const Text('Try again'),
                    ),
                    TextButton(
                      onPressed: onSignOut,
                      child: const Text('Sign out'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _AdminAccountPage extends StatelessWidget {
  const _AdminAccountPage({required this.onSignOut});

  final VoidCallback onSignOut;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480),
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.admin_panel_settings_outlined, size: 40),
                  const SizedBox(height: 12),
                  Text(
                    'Administrator account',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'This account is authorized by the FoodBridge server. No donor or recipient profile is required.',
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  OutlinedButton.icon(
                    onPressed: onSignOut,
                    icon: const Icon(Icons.logout),
                    label: const Text('Sign out'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _BrandLockup extends StatelessWidget {
  const _BrandLockup();

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 38,
          height: 38,
          decoration: BoxDecoration(
            color: const Color(0xFFE6F1E9),
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Icon(Icons.eco, color: Color(0xFF287A52), size: 22),
        ),
        const SizedBox(width: 10),
        const Text(
          'FoodBridge',
          style: TextStyle(
            color: Color(0xFF26372E),
            fontSize: 19,
            fontWeight: FontWeight.w700,
            letterSpacing: -0.5,
          ),
        ),
      ],
    );
  }
}

class _DesktopNavigation extends StatelessWidget {
  const _DesktopNavigation({
    required this.destinations,
    required this.selectedIndex,
    required this.onDestinationSelected,
  });

  final List<FoodBridgeDestination> destinations;
  final int selectedIndex;
  final ValueChanged<int> onDestinationSelected;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 248,
      padding: const EdgeInsets.fromLTRB(20, 28, 16, 20),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(right: BorderSide(color: Color(0xFFEAE8E0))),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.only(left: 4, bottom: 40),
            child: _BrandLockup(),
          ),
          for (var index = 0; index < destinations.length; index++)
            _NavigationItem(
              destination: destinations[index],
              selected: index == selectedIndex,
              onTap: () => onDestinationSelected(index),
            ),
          const Spacer(),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFFF4F2EB),
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.favorite_border, color: Color(0xFF287A52), size: 20),
                SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'Good food brings us closer.',
                    style: TextStyle(
                      color: Color(0xFF56645B),
                      fontSize: 13,
                      height: 1.4,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _NavigationItem extends StatelessWidget {
  const _NavigationItem({
    required this.destination,
    required this.selected,
    required this.onTap,
  });

  final FoodBridgeDestination destination;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Material(
        color: selected ? const Color(0xFFE8F2EB) : Colors.transparent,
        borderRadius: BorderRadius.circular(12),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
            child: Row(
              children: [
                Icon(
                  selected ? destination.selectedIcon : destination.icon,
                  size: 21,
                  color: selected
                      ? const Color(0xFF287A52)
                      : const Color(0xFF707A72),
                ),
                const SizedBox(width: 13),
                Text(
                  destination.label,
                  style: TextStyle(
                    color: selected
                        ? const Color(0xFF246744)
                        : const Color(0xFF56645B),
                    fontSize: 14,
                    fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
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

class _DesktopHeader extends StatelessWidget {
  const _DesktopHeader();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 76,
      padding: const EdgeInsets.symmetric(horizontal: 40),
      decoration: const BoxDecoration(
        color: Color(0xFFFCFAF6),
        border: Border(bottom: BorderSide(color: Color(0xFFEAE8E0))),
      ),
      child: const Row(
        children: [
          Text(
            'A little more good, shared.',
            style: TextStyle(
              color: Color(0xFF69756C),
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}

class _HomePage extends StatelessWidget {
  const _HomePage({required this.role, required this.onNavigate});

  final FoodBridgeUserRole role;
  final ValueChanged<int> onNavigate;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 36),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1080),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'GOOD FOOD. GOOD NEIGHBOURS.',
                style: TextStyle(
                  color: Color(0xFF548263),
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.5,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                switch (role) {
                  FoodBridgeUserRole.donor => 'Your donor dashboard',
                  FoodBridgeUserRole.recipient => 'Your recipient dashboard',
                  FoodBridgeUserRole.volunteer => 'Your volunteer dashboard',
                  FoodBridgeUserRole.partner => 'Your partner dashboard',
                  FoodBridgeUserRole.admin => 'Your admin dashboard',
                },
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  color: const Color(0xFF26372E),
                  fontWeight: FontWeight.w700,
                  letterSpacing: -1,
                  height: 1.16,
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                'A community where surplus food can find a table and a neighbour.',
                style: TextStyle(
                  color: Color(0xFF69756C),
                  fontSize: 15,
                  height: 1.55,
                ),
              ),
              const SizedBox(height: 26),
              _WelcomeCard(role: role, onNavigate: onNavigate),
              const SizedBox(height: 30),
              const Text(
                'A simple way to make a difference',
                style: TextStyle(
                  color: Color(0xFF26372E),
                  fontSize: 19,
                  fontWeight: FontWeight.w700,
                  letterSpacing: -0.4,
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                'Start wherever you are. Every little act of sharing matters.',
                style: TextStyle(color: Color(0xFF69756C), fontSize: 14),
              ),
              const SizedBox(height: 16),
              LayoutBuilder(
                builder: (context, constraints) {
                  final isCompact = constraints.maxWidth < 620;
                  final actionCard = switch (role) {
                    FoodBridgeUserRole.donor => _ActionCard(
                      icon: Icons.volunteer_activism_outlined,
                      iconColor: const Color(0xFF287A52),
                      iconBackground: const Color(0xFFE8F2EB),
                      title: 'Share what you can',
                      description:
                          'Have good food to spare? Help it reach someone nearby.',
                      action: 'Explore donating',
                      onTap: () => onNavigate(1),
                    ),
                    FoodBridgeUserRole.volunteer => _ActionCard(
                      icon: Icons.local_shipping_outlined,
                      iconColor: const Color(0xFF287A52),
                      iconBackground: const Color(0xFFE8F2EB),
                      title: 'Deliver assigned food',
                      description:
                          'Confirm a delivery with the recipient’s code.',
                      action: 'View deliveries',
                      onTap: () => onNavigate(1),
                    ),
                    FoodBridgeUserRole.recipient ||
                    FoodBridgeUserRole.partner ||
                    FoodBridgeUserRole.admin => _ActionCard(
                      icon: Icons.shopping_basket_outlined,
                      iconColor: const Color(0xFF9A6B32),
                      iconBackground: const Color(0xFFF5EEDF),
                      title: 'Find a helping hand',
                      description:
                          'Explore how FoodBridge can help connect neighbours.',
                      action: 'Explore finding food',
                      onTap: () => onNavigate(1),
                    ),
                  };
                  final cards = [
                    actionCard,
                    _ActionCard(
                      icon: Icons.eco_outlined,
                      iconColor: const Color(0xFF287A52),
                      iconBackground: const Color(0xFFE8F2EB),
                      title: 'See the difference',
                      description:
                          'Learn how sharing surplus food can strengthen a community.',
                      action: 'Explore impact',
                      onTap: () => onNavigate(2),
                    ),
                  ];

                  if (isCompact) {
                    return Column(
                      children: [
                        for (final card in cards) ...[
                          card,
                          if (card != cards.last) const SizedBox(height: 12),
                        ],
                      ],
                    );
                  }
                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(child: cards[0]),
                      const SizedBox(width: 16),
                      Expanded(child: cards[1]),
                    ],
                  );
                },
              ),
              const SizedBox(height: 20),
              const _CommunityNote(),
            ],
          ),
        ),
      ),
    );
  }
}

class _WelcomeCard extends StatelessWidget {
  const _WelcomeCard({required this.role, required this.onNavigate});

  final FoodBridgeUserRole role;
  final ValueChanged<int> onNavigate;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(26),
      decoration: BoxDecoration(
        color: const Color(0xFF287A52),
        borderRadius: BorderRadius.circular(24),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final isCompact = constraints.maxWidth < 560;
          final copy = Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 11,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(30),
                ),
                child: const Text(
                  'A SHARED TABLE FOR EVERYONE',
                  style: TextStyle(
                    color: Color(0xFFE2F0E6),
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1.1,
                  ),
                ),
              ),
              const SizedBox(height: 17),
              const Text(
                'Food is too good\nto go to waste.',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 30,
                  fontWeight: FontWeight.w700,
                  height: 1.14,
                  letterSpacing: -0.7,
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                'Together, we can make sharing food feel simple, local and human.',
                style: TextStyle(
                  color: Color(0xFFE3F0E6),
                  fontSize: 14,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 20),
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: [
                  FilledButton.icon(
                    onPressed: () => onNavigate(1),
                    icon: Icon(
                      switch (role) {
                        FoodBridgeUserRole.donor => Icons.volunteer_activism,
                        FoodBridgeUserRole.volunteer =>
                          Icons.local_shipping_outlined,
                        _ => Icons.search,
                      },
                      size: 18,
                    ),
                    label: Text(
                      switch (role) {
                        FoodBridgeUserRole.donor => 'Donate food',
                        FoodBridgeUserRole.volunteer => 'View deliveries',
                        _ => 'Find food',
                      },
                    ),
                    style: FilledButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: const Color(0xFF246744),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 17,
                        vertical: 13,
                      ),
                    ),
                  ),
                  OutlinedButton.icon(
                    onPressed: () => onNavigate(2),
                    icon: const Icon(Icons.eco_outlined, size: 18),
                    label: const Text('Explore impact'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.white,
                      side: const BorderSide(color: Color(0xFFB8D7C2)),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 17,
                        vertical: 13,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          );

          if (isCompact) return copy;
          return Row(
            children: [
              Expanded(flex: 3, child: copy),
              const SizedBox(width: 20),
              const Expanded(child: _HeroIllustration()),
            ],
          );
        },
      ),
    );
  }
}

class _HeroIllustration extends StatelessWidget {
  const _HeroIllustration();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        width: 210,
        height: 190,
        child: Stack(
          alignment: Alignment.center,
          children: [
            Container(
              width: 172,
              height: 172,
              decoration: const BoxDecoration(
                color: Color(0xFF36865F),
                shape: BoxShape.circle,
              ),
            ),
            Container(
              width: 126,
              height: 126,
              decoration: const BoxDecoration(
                color: Color(0xFF4F9B70),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.ramen_dining,
                color: Color(0xFFFFF8E9),
                size: 68,
              ),
            ),
            Positioned(
              top: 16,
              right: 24,
              child: _floatingIcon(Icons.spa, const Color(0xFFD8E8B5)),
            ),
            Positioned(
              bottom: 16,
              left: 18,
              child: _floatingIcon(
                Icons.favorite,
                const Color(0xFFF3D7B5),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _floatingIcon(IconData icon, Color color) {
    return Container(
      width: 42,
      height: 42,
      decoration: const BoxDecoration(
        color: Color(0xFF287A52),
        shape: BoxShape.circle,
      ),
      child: Icon(icon, color: color, size: 21),
    );
  }
}

class _ActionCard extends StatelessWidget {
  const _ActionCard({
    required this.icon,
    required this.iconColor,
    required this.iconBackground,
    required this.title,
    required this.description,
    required this.action,
    required this.onTap,
  });

  final IconData icon;
  final Color iconColor;
  final Color iconBackground;
  final String title;
  final String description;
  final String action;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                color: iconBackground,
                borderRadius: BorderRadius.circular(13),
              ),
              child: Icon(icon, color: iconColor, size: 22),
            ),
            const SizedBox(height: 14),
            Text(
              title,
              style: const TextStyle(
                color: Color(0xFF26372E),
                fontSize: 16,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              description,
              style: const TextStyle(
                color: Color(0xFF69756C),
                fontSize: 13,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 14),
            TextButton.icon(
              onPressed: onTap,
              style: TextButton.styleFrom(
                padding: EdgeInsets.zero,
                foregroundColor: const Color(0xFF287A52),
              ),
              iconAlignment: IconAlignment.end,
              icon: const Icon(Icons.arrow_forward, size: 17),
              label: Text(action),
            ),
          ],
        ),
      ),
    );
  }
}

class _CommunityNote extends StatelessWidget {
  const _CommunityNote();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
      decoration: BoxDecoration(
        color: const Color(0xFFF3F1E9),
        borderRadius: BorderRadius.circular(16),
      ),
      child: const Row(
        children: [
          Icon(Icons.wb_sunny_outlined, color: Color(0xFF9A6B32), size: 21),
          SizedBox(width: 12),
          Expanded(
            child: Text(
              'Small acts of sharing can make a neighbourhood feel like home.',
              style: TextStyle(
                color: Color(0xFF56645B),
                fontSize: 13,
                height: 1.45,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
