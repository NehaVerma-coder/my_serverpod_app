import 'package:flutter/material.dart';
import 'package:my_serverpod_app_client/my_serverpod_app_client.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';

import '../services/server_connection_service.dart';
import '../theme/app_theme.dart';
import '../widgets/drafting_backdrop.dart';
import '../widgets/server_status_badge.dart';

class RegistrationScreen extends StatelessWidget {
  const RegistrationScreen({
    super.key,
    required this.client,
    required this.connection,
    required this.onAuthenticated,
    required this.onGoToLogin,
  });

  final Client client;
  final ServerConnectionService connection;
  final VoidCallback onAuthenticated;
  final VoidCallback onGoToLogin;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: DraftingBackdrop(
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 20),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 500),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      children: [
                        IconButton(
                          onPressed: () => Navigator.of(context).maybePop(),
                          icon: const Icon(Icons.arrow_back_rounded),
                          tooltip: 'Back to welcome',
                          style: IconButton.styleFrom(
                            backgroundColor: AppColors.paperElevated,
                            side: const BorderSide(color: AppColors.hairline),
                          ),
                        ),
                        const Spacer(),
                        ServerStatusPill(connection: connection),
                      ],
                    ),
                    const SizedBox(height: 36),
                    Row(
                      children: [
                        const BrandMark(size: 32),
                        const SizedBox(width: 10),
                        Text(
                          'REGISTRATION',
                          style: AppTheme.mono(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: AppColors.signalCoral,
                            letterSpacing: 1.2,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    Text(
                      'Create your account.',
                      style: Theme.of(context).textTheme.displaySmall,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Register with email verification powered by Serverpod Auth IDP.',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 20),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 12,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.checkingSoft,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: AppColors.checking.withValues(alpha: 0.25),
                        ),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Icon(
                            Icons.terminal_rounded,
                            size: 18,
                            color: AppColors.checking,
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              'In development mode, your email verification code is logged to the running Serverpod server console.',
                              style: Theme.of(context).textTheme.bodySmall
                                  ?.copyWith(color: const Color(0xFF78350F)),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    EditorialCard(
                      padding: const EdgeInsets.all(24),
                      child: EmailSignInWidget(
                        client: client,
                        startScreen: EmailFlowScreen.startRegistration,
                        onAuthenticated: onAuthenticated,
                        onError: (error) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('Registration failed: $error'),
                              backgroundColor: AppColors.offline,
                            ),
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 20),
                    Wrap(
                      alignment: WrapAlignment.center,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Text(
                          'Already have an account?',
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                        TextButton(
                          onPressed: onGoToLogin,
                          child: const Text('Sign in'),
                        ),
                      ],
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
}
