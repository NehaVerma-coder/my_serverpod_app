import 'package:flutter/material.dart';
import 'package:my_serverpod_app_client/my_serverpod_app_client.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';
import 'package:serverpod_flutter/serverpod_flutter.dart';

import 'app.dart';

/// Sets up the global Serverpod client and authentication session manager
/// before launching the Flutter app.
///
/// The server URL is resolved in this order:
/// 1. `--dart-define=SERVER_URL=...` (passed automatically by `serverpod start`).
/// 2. `assets/config.json` (`apiUrl` key) when present for deployed web builds.
/// 3. Development default: `http://localhost:8080/` (or `http://10.0.2.2:8080/`
///    on Android emulators via `serverpod_flutter`'s `localhost` helper).
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final serverUrl = await getServerUrl();

  final client = Client(serverUrl)
    ..connectivityMonitor = FlutterConnectivityMonitor()
    ..authSessionManager = FlutterAuthSessionManager();

  await client.auth.initialize();

  runApp(MyServerpodApp(client: client));
}
