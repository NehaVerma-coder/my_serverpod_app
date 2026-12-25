import 'package:flutter/material.dart';
import 'package:my_serverpod_app_client/my_serverpod_app_client.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';

import '../services/server_connection_service.dart';
import '../theme/app_theme.dart';
import '../widgets/drafting_backdrop.dart';
import '../widgets/server_status_badge.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key, required this.client, required this.connection});

  final Client client;
  final ServerConnectionService connection;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _nameController = TextEditingController(text: 'Serverpod');

  UserProfileModel? _profile;
  bool _loadingProfile = true;
  String? _profileError;

  Greeting? _greeting;
  bool _sendingGreeting = false;
  String? _greetingError;

  bool _signingOut = false;

  @override
  void initState() {
    super.initState();
    _loadProfile();
    if (widget.connection.status == ServerConnectionStatus.idle) {
      widget.connection.checkConnection();
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  Future<void> _loadProfile() async {
    setState(() {
      _loadingProfile = true;
      _profileError = null;
    });
    try {
      final profile = await widget
          .client
          .modules
          .serverpod_auth_core
          .userProfileInfo
          .get();
      if (!mounted) return;
      setState(() {
        _profile = profile;
        _loadingProfile = false;
        if ((profile.fullName ?? profile.userName)?.isNotEmpty == true) {
          _nameController.text = profile.fullName ?? profile.userName!;
        }
      });
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _profileError = error.toString();
        _loadingProfile = false;
      });
    }
  }

  Future<void> _sendGreeting() async {
    final name = _nameController.text.trim();
    if (name.isEmpty) return;
    setState(() {
      _sendingGreeting = true;
      _greetingError = null;
    });
    try {
      final result = await widget.client.greeting.hello(name);
      if (!mounted) return;
      setState(() {
        _greeting = result;
        _sendingGreeting = false;
      });
      await widget.connection.checkConnection();
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _greetingError = error.toString();
        _sendingGreeting = false;
      });
    }
  }

  Future<void> _signOut({bool allDevices = false}) async {
    setState(() => _signingOut = true);
    try {
      if (allDevices) {
        await widget.client.auth.signOutAllDevices();
      } else {
        await widget.client.auth.signOutDevice();
      }
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Sign out failed: $error'),
          backgroundColor: AppColors.offline,
        ),
      );
    } finally {
      if (mounted) setState(() => _signingOut = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final authInfo = widget.client.auth.authInfo;
    final displayIdentity =
        _profile?.fullName ??
        _profile?.userName ??
        _profile?.email ??
        'Authenticated user';

    return Scaffold(
      body: DraftingBackdrop(
        child: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              final isWide = constraints.maxWidth >= 860;
              return SingleChildScrollView(
                padding: EdgeInsets.symmetric(
                  horizontal: isWide ? 48 : 22,
                  vertical: 20,
                ),
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 1080),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        _buildHeader(context, isWide: isWide),
                        const SizedBox(height: 40),
                        Text(
                          'Hello, $displayIdentity.',
                          style: Theme.of(context).textTheme.displaySmall,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Your session is active and authenticated via Serverpod JWT tokens.',
                          style: Theme.of(context).textTheme.bodyLarge
                              ?.copyWith(color: AppColors.inkSecondary),
                        ),
                        const SizedBox(height: 28),
                        if (isWide)
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                flex: 7,
                                child: Column(
                                  children: [
                                    _buildGreetingCard(context),
                                    const SizedBox(height: 16),
                                    _buildProfileCard(
                                      context,
                                      authInfo?.authUserId.toString(),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 24),
                              Expanded(
                                flex: 5,
                                child: Column(
                                  children: [
                                    ServerStatusCard(
                                      connection: widget.connection,
                                    ),
                                    const SizedBox(height: 16),
                                    _buildSessionCard(context),
                                  ],
                                ),
                              ),
                            ],
                          )
                        else ...[
                          _buildGreetingCard(context),
                          const SizedBox(height: 16),
                          ServerStatusCard(connection: widget.connection),
                          const SizedBox(height: 16),
                          _buildProfileCard(
                            context,
                            authInfo?.authUserId.toString(),
                          ),
                          const SizedBox(height: 16),
                          _buildSessionCard(context),
                        ],
                        const SizedBox(height: 40),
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

  Widget _buildHeader(BuildContext context, {required bool isWide}) {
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
                style: Theme.of(context).textTheme.titleMedium,
              ),
              Text(
                'SIGNED IN WORKSPACE',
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

    final signOutButton = OutlinedButton.icon(
      onPressed: _signingOut ? null : _signOut,
      icon: _signingOut
          ? const SizedBox(
              width: 15,
              height: 15,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          : const Icon(Icons.logout_rounded, size: 17),
      label: const Text('Sign Out'),
      style: OutlinedButton.styleFrom(
        minimumSize: const Size(0, 40),
        padding: const EdgeInsets.symmetric(horizontal: 14),
      ),
    );

    if (isWide) {
      return Row(
        children: [
          Expanded(child: brand),
          const SizedBox(width: 12),
          ServerStatusPill(connection: widget.connection),
          const SizedBox(width: 10),
          signOutButton,
        ],
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        brand,
        const SizedBox(height: 14),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          crossAxisAlignment: WrapCrossAlignment.center,
          alignment: WrapAlignment.spaceBetween,
          children: [
            ServerStatusPill(connection: widget.connection),
            signOutButton,
          ],
        ),
      ],
    );
  }

  Widget _buildGreetingCard(BuildContext context) {
    return EditorialCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'RPC ENDPOINT · greeting.hello',
            style: AppTheme.mono(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: AppColors.spruce,
              letterSpacing: 1.0,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            'Call the server',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 4),
          Text(
            'Send a test request to the existing GreetingEndpoint and inspect the typed response.',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 18),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _nameController,
                  decoration: const InputDecoration(
                    labelText: 'Name',
                    hintText: 'Enter a name to greet',
                  ),
                  onSubmitted: (_) => _sendGreeting(),
                ),
              ),
              const SizedBox(width: 12),
              FilledButton(
                onPressed: _sendingGreeting ? null : _sendGreeting,
                child: _sendingGreeting
                    ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : const Text('Send'),
              ),
            ],
          ),
          if (_greeting != null) ...[
            const SizedBox(height: 16),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppColors.onlineSoft,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                  color: AppColors.online.withValues(alpha: 0.25),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    _greeting!.message,
                    style: Theme.of(
                      context,
                    ).textTheme.titleMedium?.copyWith(color: AppColors.online),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'author: ${_greeting!.author} · ${_greeting!.timestamp.toIso8601String()}',
                    style: AppTheme.mono(
                      fontSize: 11,
                      color: AppColors.inkSecondary,
                    ),
                  ),
                ],
              ),
            ),
          ],
          if (_greetingError != null) ...[
            const SizedBox(height: 16),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.offlineSoft,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                _greetingError!,
                style: AppTheme.mono(fontSize: 11, color: AppColors.offline),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildProfileCard(BuildContext context, String? authUserId) {
    return EditorialCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'USER PROFILE',
                  style: AppTheme.mono(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: AppColors.inkMuted,
                    letterSpacing: 1.0,
                  ),
                ),
              ),
              IconButton(
                onPressed: _loadingProfile ? null : _loadProfile,
                tooltip: 'Refresh profile',
                icon: const Icon(Icons.refresh_rounded, size: 18),
                style: IconButton.styleFrom(
                  visualDensity: VisualDensity.compact,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          if (_loadingProfile)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 12),
              child: LinearProgressIndicator(),
            )
          else ...[
            _ProfileLine(label: 'EMAIL', value: _profile?.email ?? '—'),
            const SizedBox(height: 8),
            _ProfileLine(
              label: 'USER NAME',
              value: _profile?.userName ?? _profile?.fullName ?? '—',
            ),
            const SizedBox(height: 8),
            _ProfileLine(
              label: 'USER ID',
              value: _profile?.authUserId.toString() ?? authUserId ?? '—',
            ),
            if (_profileError != null) ...[
              const SizedBox(height: 10),
              Text(
                'Could not fetch profile: $_profileError',
                style: AppTheme.mono(fontSize: 11, color: AppColors.offline),
              ),
            ],
          ],
        ],
      ),
    );
  }

  Widget _buildSessionCard(BuildContext context) {
    return EditorialCard(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'SESSION CONTROLS',
            style: AppTheme.mono(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: AppColors.inkMuted,
              letterSpacing: 1.0,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'Manage your active Serverpod authentication session.',
            style: Theme.of(context).textTheme.bodySmall,
          ),
          const SizedBox(height: 16),
          OutlinedButton.icon(
            onPressed: _signingOut ? null : () => _signOut(allDevices: false),
            icon: const Icon(Icons.logout_rounded, size: 17),
            label: const Text('Sign Out This Device'),
          ),
          const SizedBox(height: 10),
          OutlinedButton.icon(
            onPressed: _signingOut ? null : () => _signOut(allDevices: true),
            icon: const Icon(Icons.devices_rounded, size: 17),
            label: const Text('Sign Out All Devices'),
            style: OutlinedButton.styleFrom(
              foregroundColor: AppColors.offline,
              side: BorderSide(color: AppColors.offline.withValues(alpha: 0.4)),
            ),
          ),
        ],
      ),
    );
  }
}

class _ProfileLine extends StatelessWidget {
  const _ProfileLine({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SizedBox(
          width: 92,
          child: Text(
            label,
            style: AppTheme.mono(fontSize: 11, color: AppColors.inkMuted),
          ),
        ),
        Expanded(
          child: SelectableText(
            value,
            style: AppTheme.mono(fontSize: 12, color: AppColors.ink),
          ),
        ),
      ],
    );
  }
}
