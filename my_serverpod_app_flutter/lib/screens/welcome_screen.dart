import 'package:flutter/material.dart';

import '../services/server_connection_service.dart';
import '../theme/app_theme.dart';
import '../widgets/drafting_backdrop.dart';
import '../widgets/server_status_badge.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({
    super.key,
    required this.connection,
    required this.onSignIn,
    required this.onRegister,
  });

  final ServerConnectionService connection;
  final VoidCallback onSignIn;
  final VoidCallback onRegister;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: DraftingBackdrop(
        child: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              final isWide = constraints.maxWidth >= 900;

              return SingleChildScrollView(
                padding: EdgeInsets.symmetric(
                  horizontal: isWide ? 48 : 22,
                  vertical: 20,
                ),
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 1120),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        _TopBar(connection: connection),
                        SizedBox(height: isWide ? 48 : 24),
                        if (isWide)
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                flex: 7,
                                child: _HeroSection(
                                  onSignIn: onSignIn,
                                  onRegister: onRegister,
                                ),
                              ),
                              const SizedBox(width: 48),
                              Expanded(
                                flex: 5,
                                child: _RightPanel(connection: connection),
                              ),
                            ],
                          )
                        else ...[
                          _HeroSection(
                            onSignIn: onSignIn,
                            onRegister: onRegister,
                          ),
                          const SizedBox(height: 32),
                          _RightPanel(connection: connection),
                        ],
                        const SizedBox(height: 48),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

class _TopBar extends StatelessWidget {
  const _TopBar({required this.connection});

  final ServerConnectionService connection;

  @override
  Widget build(BuildContext context) {
    final brand = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        const BrandMark(size: 36),
        const SizedBox(width: 12),
        Flexible(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'my_serverpod_app',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(
                  context,
                ).textTheme.titleMedium?.copyWith(letterSpacing: -0.2),
              ),
              Text(
                'SERVERPOD 4.2.0 · FULL-STACK',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTheme.mono(
                  fontSize: 10,
                  color: AppColors.inkMuted,
                  letterSpacing: 1.0,
                ),
              ),
            ],
          ),
        ),
      ],
    );

    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth < 460) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              brand,
              const SizedBox(height: 12),
              ServerStatusPill(connection: connection),
            ],
          );
        }
        return Row(
          children: [
            Expanded(child: brand),
            const SizedBox(width: 12),
            ServerStatusPill(connection: connection),
          ],
        );
      },
    );
  }
}

class _HeroSection extends StatelessWidget {
  const _HeroSection({required this.onSignIn, required this.onRegister});

  final VoidCallback onSignIn;
  final VoidCallback onRegister;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: const Duration(milliseconds: 520),
      curve: Curves.easeOutCubic,
      builder: (context, value, child) {
        return Opacity(
          opacity: value,
          child: Transform.translate(
            offset: Offset(0, 18 * (1 - value)),
            child: child,
          ),
        );
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              color: AppColors.spruceSoft,
              borderRadius: BorderRadius.circular(6),
              border: Border.all(
                color: AppColors.spruce.withValues(alpha: 0.18),
              ),
            ),
            child: Text(
              'WORKSPACE READY · AUTH ENABLED',
              style: AppTheme.mono(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: AppColors.spruce,
                letterSpacing: 0.8,
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Your backend and\nFlutter app, cleanly\nwired together.',
            style: textTheme.displayLarge?.copyWith(
              fontSize: MediaQuery.sizeOf(context).width >= 900 ? 52 : 34,
              height: 1.05,
            ),
          ),
          const SizedBox(height: 16),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 480),
            child: Text(
              'Built on Serverpod 4.2.0 with JWT sessions, email & one-time code authentication, and live RPC connectivity to your local development server.',
              style: textTheme.bodyLarge?.copyWith(
                color: AppColors.inkSecondary,
                height: 1.5,
              ),
            ),
          ),
          const SizedBox(height: 24),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              FilledButton.icon(
                onPressed: onSignIn,
                icon: const Icon(Icons.login_rounded, size: 18),
                label: const Text('Sign In'),
              ),
              OutlinedButton.icon(
                onPressed: onRegister,
                icon: const Icon(Icons.person_add_alt_1_rounded, size: 18),
                label: const Text('Create Account'),
              ),
            ],
          ),
          const SizedBox(height: 40),
          const Divider(),
          const SizedBox(height: 20),
          Wrap(
            spacing: 28,
            runSpacing: 16,
            children: const [
              _FeatureSpec(
                index: '01',
                label: 'AUTH MODULE',
                detail: 'Email + OTP & JWT refresh',
              ),
              _FeatureSpec(
                index: '02',
                label: 'DATABASE',
                detail: 'Embedded PostgreSQL',
              ),
              _FeatureSpec(
                index: '03',
                label: 'CLIENT RPC',
                detail: 'Generated type-safe client',
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _FeatureSpec extends StatelessWidget {
  const _FeatureSpec({
    required this.index,
    required this.label,
    required this.detail,
  });

  final String index;
  final String label;
  final String detail;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          index,
          style: AppTheme.mono(
            fontSize: 11,
            fontWeight: FontWeight.w600,
            color: AppColors.signalCoral,
          ),
        ),
        const SizedBox(width: 8),
        Flexible(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: AppTheme.mono(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: AppColors.ink,
                  letterSpacing: 0.7,
                ),
              ),
              const SizedBox(height: 2),
              Text(detail, style: Theme.of(context).textTheme.bodySmall),
            ],
          ),
        ),
      ],
    );
  }
}

class _RightPanel extends StatelessWidget {
  const _RightPanel({required this.connection});

  final ServerConnectionService connection;

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: const Duration(milliseconds: 650),
      curve: Curves.easeOutCubic,
      builder: (context, value, child) {
        return Opacity(
          opacity: value,
          child: Transform.translate(
            offset: Offset(0, 24 * (1 - value)),
            child: child,
          ),
        );
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ServerStatusCard(connection: connection),
          const SizedBox(height: 16),
          EditorialCard(
            padding: const EdgeInsets.all(20),
            backgroundColor: AppColors.spruce,
            borderColor: AppColors.spruce,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'LOCAL DEVELOPMENT',
                  style: AppTheme.mono(
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFF9AC9C0),
                    letterSpacing: 1.0,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  'Verification codes are printed directly in your Serverpod server console during development.',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColors.paperElevated,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 14),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.24),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    'cd my_serverpod_app_server\nserverpod start',
                    style: AppTheme.mono(
                      fontSize: 12,
                      color: const Color(0xFFE7F3F0),
                      height: 1.5,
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
