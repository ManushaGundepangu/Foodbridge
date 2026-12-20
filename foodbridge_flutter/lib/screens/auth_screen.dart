import 'package:flutter/foundation.dart' show kDebugMode;
import 'package:flutter/material.dart';
import 'package:foodbridge_client/foodbridge_client.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';

class FoodBridgeAuthScreen extends StatelessWidget {
  const FoodBridgeAuthScreen({
    super.key,
    required this.appClient,
    this.startScreen = EmailFlowScreen.login,
  });

  final Client appClient;
  final EmailFlowScreen startScreen;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 480),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          color: const Color(0xFFE6F1E9),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: const Icon(
                          Icons.eco,
                          color: Color(0xFF287A52),
                          size: 25,
                        ),
                      ),
                      const SizedBox(width: 11),
                      Text(
                        'FoodBridge',
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          color: const Color(0xFF26372E),
                          fontWeight: FontWeight.w700,
                          letterSpacing: -0.5,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 34),
                  Text(
                    'Welcome to FoodBridge',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      color: const Color(0xFF26372E),
                      fontWeight: FontWeight.w700,
                      letterSpacing: -0.6,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Sign in or create an account to join your local food-sharing community.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: colors.onSurfaceVariant,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 24),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: SignInLocalizationProvider(
                        email: EmailSignInTexts.defaults.copyWith(
                          dontHaveAnAccount: 'New here?',
                          alreadyHaveAnAccount: 'Member?',
                        ),
                        child: EmailSignInWidget(
                          key: ValueKey(startScreen),
                          client: appClient,
                          startScreen: startScreen,
                          onError: (error) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('Authentication failed: $error'),
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'New accounts verify their email before choosing a FoodBridge role.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: colors.onSurfaceVariant,
                      fontSize: 12,
                    ),
                  ),
                  if (kDebugMode) ...[
                    const SizedBox(height: 8),
                    Text(
                      'In local development, verification codes appear in '
                      'Serverpod App Studio under Logs → Show Logs.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: colors.onSurfaceVariant,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
