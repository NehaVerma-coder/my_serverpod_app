import 'package:flutter/material.dart';

import '../services/server_connection_service.dart';
import '../theme/app_theme.dart';
import 'drafting_backdrop.dart';

/// Compact live status badge suitable for headers and auth cards.
class ServerStatusPill extends StatelessWidget {
  const ServerStatusPill({super.key, required this.connection, this.onTap});

  final ServerConnectionService connection;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: connection,
      builder: (context, _) {
        final meta = _StatusMeta.from(connection.status);
        final label = switch (connection.status) {
          ServerConnectionStatus.connected when connection.latency != null =>
            'ONLINE · ${connection.latency!.inMilliseconds}ms',
          ServerConnectionStatus.connected => 'ONLINE',
          ServerConnectionStatus.checking => 'CHECKING...',
          ServerConnectionStatus.offline => 'OFFLINE',
          ServerConnectionStatus.idle => 'NOT CHECKED',
        };

        return Material(
          color: meta.background,
          borderRadius: BorderRadius.circular(999),
          child: InkWell(
            onTap: onTap ?? connection.checkConnection,
            borderRadius: BorderRadius.circular(999),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(999),
                border: Border.all(
                  color: meta.color.withValues(alpha: 0.25),
                  width: 1,
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _StatusDot(
                    color: meta.color,
                    pulsing:
                        connection.status == ServerConnectionStatus.checking,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    label,
                    style: AppTheme.mono(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: meta.color,
                      letterSpacing: 0.5,
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

/// Detailed Serverpod backend connection readout card.
class ServerStatusCard extends StatelessWidget {
  const ServerStatusCard({
    super.key,
    required this.connection,
    this.title = 'SERVER CONNECTION',
  });

  final ServerConnectionService connection;
  final String title;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: connection,
      builder: (context, _) {
        final meta = _StatusMeta.from(connection.status);
        final isChecking = connection.status == ServerConnectionStatus.checking;

        return EditorialCard(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  _StatusDot(color: meta.color, pulsing: isChecking),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      title,
                      style: AppTheme.mono(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: AppColors.inkMuted,
                        letterSpacing: 1.0,
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: isChecking ? null : connection.checkConnection,
                    tooltip: 'Recheck server connection',
                    icon: isChecking
                        ? const SizedBox(
                            width: 16,
                            height: 16,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Icon(Icons.refresh_rounded, size: 18),
                    style: IconButton.styleFrom(
                      foregroundColor: AppColors.spruce,
                      visualDensity: VisualDensity.compact,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                meta.headline,
                style: Theme.of(
                  context,
                ).textTheme.titleMedium?.copyWith(color: meta.color),
              ),
              const SizedBox(height: 4),
              Text(
                meta.description,
                style: Theme.of(context).textTheme.bodySmall,
              ),
              const SizedBox(height: 16),
              const Divider(),
              const SizedBox(height: 12),
              _MetadataRow(label: 'ENDPOINT', value: connection.serverUrl),
              const SizedBox(height: 8),
              _MetadataRow(
                label: 'LATENCY',
                value: connection.latency != null
                    ? '${connection.latency!.inMilliseconds} ms'
                    : '—',
              ),
              if (connection.lastChecked != null) ...[
                const SizedBox(height: 8),
                _MetadataRow(
                  label: 'CHECKED',
                  value: _formatTime(connection.lastChecked!),
                ),
              ],
              if (connection.lastError != null &&
                  connection.status == ServerConnectionStatus.offline) ...[
                const SizedBox(height: 12),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: AppColors.offlineSoft,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: AppColors.offline.withValues(alpha: 0.2),
                    ),
                  ),
                  child: Text(
                    connection.lastError!,
                    style: AppTheme.mono(
                      fontSize: 11,
                      color: AppColors.offline,
                      height: 1.4,
                    ),
                  ),
                ),
              ],
            ],
          ),
        );
      },
    );
  }

  String _formatTime(DateTime time) {
    final hh = time.hour.toString().padLeft(2, '0');
    final mm = time.minute.toString().padLeft(2, '0');
    final ss = time.second.toString().padLeft(2, '0');
    return '$hh:$mm:$ss';
  }
}

class _MetadataRow extends StatelessWidget {
  const _MetadataRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SizedBox(
          width: 78,
          child: Text(
            label,
            style: AppTheme.mono(
              fontSize: 11,
              color: AppColors.inkMuted,
              letterSpacing: 0.6,
            ),
          ),
        ),
        Expanded(
          child: SelectableText(
            value,
            style: AppTheme.mono(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: AppColors.ink,
            ),
          ),
        ),
      ],
    );
  }
}

class _StatusDot extends StatefulWidget {
  const _StatusDot({required this.color, required this.pulsing});

  final Color color;
  final bool pulsing;

  @override
  State<_StatusDot> createState() => _StatusDotState();
}

class _StatusDotState extends State<_StatusDot>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 900),
  );

  @override
  void initState() {
    super.initState();
    if (widget.pulsing) _controller.repeat(reverse: true);
  }

  @override
  void didUpdateWidget(covariant _StatusDot oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.pulsing && !_controller.isAnimating) {
      _controller.repeat(reverse: true);
    } else if (!widget.pulsing && _controller.isAnimating) {
      _controller.stop();
      _controller.value = 1;
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: widget.pulsing
          ? Tween<double>(begin: 0.3, end: 1.0).animate(_controller)
          : const AlwaysStoppedAnimation(1.0),
      child: Container(
        width: 8,
        height: 8,
        decoration: BoxDecoration(color: widget.color, shape: BoxShape.circle),
      ),
    );
  }
}

class _StatusMeta {
  const _StatusMeta({
    required this.color,
    required this.background,
    required this.headline,
    required this.description,
  });

  final Color color;
  final Color background;
  final String headline;
  final String description;

  static _StatusMeta from(ServerConnectionStatus status) {
    return switch (status) {
      ServerConnectionStatus.connected => const _StatusMeta(
        color: AppColors.online,
        background: AppColors.onlineSoft,
        headline: 'Connected to Serverpod',
        description: 'The API server responded to the greeting probe.',
      ),
      ServerConnectionStatus.checking => const _StatusMeta(
        color: AppColors.checking,
        background: AppColors.checkingSoft,
        headline: 'Checking server...',
        description: 'Sending a request to the configured development URL.',
      ),
      ServerConnectionStatus.offline => const _StatusMeta(
        color: AppColors.offline,
        background: AppColors.offlineSoft,
        headline: 'Server unreachable',
        description:
            'Start the Serverpod runner (`serverpod start`) and tap refresh.',
      ),
      ServerConnectionStatus.idle => const _StatusMeta(
        color: AppColors.inkMuted,
        background: AppColors.surfaceMuted,
        headline: 'Connection not checked',
        description: 'Tap refresh to probe the Serverpod API server.',
      ),
    };
  }
}
