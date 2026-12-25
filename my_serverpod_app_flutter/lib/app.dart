import 'package:flutter/material.dart';
import 'package:my_serverpod_app_client/my_serverpod_app_client.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';

import 'screens/home_screen.dart';
import 'screens/login_screen.dart';
import 'screens/registration_screen.dart';
import 'screens/welcome_screen.dart';
import 'services/server_connection_service.dart';
import 'theme/app_theme.dart';

class MyServerpodApp extends StatefulWidget {
  const MyServerpodApp({
    super.key,
    required this.client,
    this.checkConnectionOnStart = true,
  });

  final Client client;
  final bool checkConnectionOnStart;

  @override
  State<MyServerpodApp> createState() => _MyServerpodAppState();
}

class _MyServerpodAppState extends State<MyServerpodApp> {
  final _navigatorKey = GlobalKey<NavigatorState>();
  late final ServerConnectionService _connection = ServerConnectionService(
    widget.client,
  );

  @override
  void initState() {
    super.initState();
    if (widget.checkConnectionOnStart) {
      _connection.checkConnection();
    }
  }

  @override
  void dispose() {
    _connection.dispose();
    super.dispose();
  }

  void _openLogin({bool replace = false}) {
    final route = MaterialPageRoute<void>(
      builder: (_) => LoginScreen(
        client: widget.client,
        connection: _connection,
        onAuthenticated: _popToRoot,
        onGoToRegister: () => _openRegister(replace: true),
      ),
    );
    if (replace) {
      _navigatorKey.currentState?.pushReplacement(route);
    } else {
      _navigatorKey.currentState?.push(route);
    }
  }

  void _openRegister({bool replace = false}) {
    final route = MaterialPageRoute<void>(
      builder: (_) => RegistrationScreen(
        client: widget.client,
        connection: _connection,
        onAuthenticated: _popToRoot,
        onGoToLogin: () => _openLogin(replace: true),
      ),
    );
    if (replace) {
      _navigatorKey.currentState?.pushReplacement(route);
    } else {
      _navigatorKey.currentState?.push(route);
    }
  }

  void _popToRoot() {
    _navigatorKey.currentState?.popUntil((route) => route.isFirst);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'my_serverpod_app',
      debugShowCheckedModeBanner: false,
      navigatorKey: _navigatorKey,
      theme: AppTheme.build(),
      home: ValueListenableBuilder<AuthSuccess?>(
        valueListenable: widget.client.auth.authInfoListenable,
        builder: (context, authInfo, _) {
          return AnimatedSwitcher(
            duration: const Duration(milliseconds: 280),
            child: authInfo != null
                ? HomeScreen(
                    key: const ValueKey('home'),
                    client: widget.client,
                    connection: _connection,
                  )
                : WelcomeScreen(
                    key: const ValueKey('welcome'),
                    connection: _connection,
                    onSignIn: _openLogin,
                    onRegister: _openRegister,
                  ),
          );
        },
      ),
    );
  }
}
