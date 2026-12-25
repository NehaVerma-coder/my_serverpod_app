import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:my_serverpod_app_client/my_serverpod_app_client.dart';

/// Connectivity status of the configured Serverpod backend.
enum ServerConnectionStatus { idle, checking, connected, offline }

/// Checks and tracks connectivity to the Serverpod server using the existing
/// `greeting.hello` endpoint (no custom server endpoints required).
class ServerConnectionService extends ChangeNotifier {
  ServerConnectionService(this.client);

  final Client client;

  ServerConnectionStatus _status = ServerConnectionStatus.idle;
  Duration? _latency;
  DateTime? _lastChecked;
  String? _lastError;
  String? _lastMessage;

  ServerConnectionStatus get status => _status;
  Duration? get latency => _latency;
  DateTime? get lastChecked => _lastChecked;
  String? get lastError => _lastError;
  String? get lastMessage => _lastMessage;
  String get serverUrl => client.host;

  /// Probes `client.greeting.hello` and updates status, latency, and error.
  Future<void> checkConnection() async {
    if (_status == ServerConnectionStatus.checking) return;

    _status = ServerConnectionStatus.checking;
    _lastError = null;
    notifyListeners();

    final stopwatch = Stopwatch()..start();
    try {
      final response = await client.greeting
          .hello('health check')
          .timeout(const Duration(seconds: 5));
      stopwatch.stop();
      _status = ServerConnectionStatus.connected;
      _latency = stopwatch.elapsed;
      _lastMessage = response.message;
      _lastChecked = DateTime.now();
    } catch (error) {
      stopwatch.stop();
      _status = ServerConnectionStatus.offline;
      _latency = null;
      _lastMessage = null;
      _lastError = _formatError(error);
      _lastChecked = DateTime.now();
    }
    notifyListeners();
  }

  String _formatError(Object error) {
    final text = error.toString();
    if (error is TimeoutException) {
      return 'Timed out waiting for response from ${client.host}';
    }
    if (text.length > 140) {
      return '${text.substring(0, 140)}...';
    }
    return text;
  }
}
