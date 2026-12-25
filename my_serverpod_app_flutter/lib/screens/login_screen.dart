import 'package:flutter/material.dart';
import 'package:my_serverpod_app_client/my_serverpod_app_client.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';

import '../services/server_connection_service.dart';
import '../theme/app_theme.dart';
import '../widgets/drafting_backdrop.dart';
import '../widgets/server_status_badge.dart';

enum _LoginMethod { password, otp }

class LoginScreen extends StatefulWidget {
  const LoginScreen({
    super.key,
    required this.client,
    required this.connection,
    required this.onAuthenticated,
    required this.onGoToRegister,
  });

  final Client client;
  final ServerConnectionService connection;
  final VoidCallback onAuthenticated;
  final VoidCallback onGoToRegister;

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  _LoginMethod _method = _LoginMethod.password;

  void _handleError(Object error) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Sign in failed: $error'),
        backgroundColor: AppColors.offline,
      ),
    );
  }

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
                        ServerStatusPill(connection: widget.connection),
                      ],
                    ),
                    const SizedBox(height: 36),
                    Row(
                      children: [
                        const BrandMark(size: 32),
                        const SizedBox(width: 10),
                        Text(
                          'SIGN IN',
                          style: AppTheme.mono(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: AppColors.spruce,
                            letterSpacing: 1.2,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    Text(
                      'Welcome back.',
                      style: Theme.of(context).textTheme.displaySmall,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Authenticate against the Serverpod email identity provider.',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 24),
                    SegmentedButton<_LoginMethod>(
                      segments: const [
                        ButtonSegment(
                          value: _LoginMethod.password,
                          label: Text(
                            'Password',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          icon: Icon(Icons.password_rounded, size: 17),
                        ),
                        ButtonSegment(
                          value: _LoginMethod.otp,
                          label: Text(
                            'One-Time Code',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          icon: Icon(Icons.mark_email_read_outlined, size: 17),
                        ),
                      ],
                      selected: {_method},
                      onSelectionChanged: (selection) {
                        setState(() => _method = selection.first);
                      },
                      style: SegmentedButton.styleFrom(
                        selectedBackgroundColor: AppColors.spruce,
                        selectedForegroundColor: AppColors.paperElevated,
                        side: const BorderSide(color: AppColors.hairlineStrong),
                      ),
                    ),
                    const SizedBox(height: 20),
                    EditorialCard(
                      padding: const EdgeInsets.all(24),
                      child: AnimatedSwitcher(
                        duration: const Duration(milliseconds: 220),
                        child: _method == _LoginMethod.password
                            ? EmailSignInWidget(
                                key: const ValueKey('email_password_login'),
                                client: widget.client,
                                startScreen: EmailFlowScreen.login,
                                onAuthenticated: widget.onAuthenticated,
                                onError: _handleError,
                              )
                            : EmailOtpSignInWidget(
                                key: const ValueKey('email_otp_login'),
                                client: widget.client,
                                allowPasswordSignIn: true,
                                onAuthenticated: widget.onAuthenticated,
                                onError: _handleError,
                              ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    Wrap(
                      alignment: WrapAlignment.center,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Text(
                          'New here?',
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                        TextButton(
                          onPressed: widget.onGoToRegister,
                          child: const Text('Create an account'),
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
