import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:my_serverpod_app_client/my_serverpod_app_client.dart';
import 'package:my_serverpod_app_flutter/app.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';

class _InMemoryAuthStorage implements ClientAuthSuccessStorage {
  AuthSuccess? _stored;

  @override
  Future<AuthSuccess?> get() async => _stored;

  @override
  Future<void> set(AuthSuccess? data) async {
    _stored = data;
  }
}

Client _createTestClient() {
  return Client('http://localhost:8080/')
    ..authSessionManager = FlutterAuthSessionManager(
      storage: _InMemoryAuthStorage(),
    );
}

void main() {
  testWidgets(
    'Welcome screen navigates to login (password & OTP) and registration',
    (tester) async {
      final client = _createTestClient();

      await tester.pumpWidget(
        MyServerpodApp(client: client, checkConnectionOnStart: false),
      );
      await tester.pumpAndSettle();

      expect(find.text('Sign In'), findsOneWidget);
      expect(find.text('Create Account'), findsOneWidget);
      expect(find.text('SERVER CONNECTION'), findsOneWidget);

      await tester.tap(find.text('Sign In'));
      await tester.pumpAndSettle();
      expect(find.text('Welcome back.'), findsOneWidget);

      await tester.tap(find.text('One-Time Code'));
      await tester.pumpAndSettle();
      expect(find.byKey(const ValueKey('email_otp_login')), findsOneWidget);

      await tester.ensureVisible(find.text('Create an account'));
      await tester.tap(find.text('Create an account'));
      await tester.pumpAndSettle();
      expect(find.text('Create your account.'), findsOneWidget);
    },
  );

  testWidgets('Welcome screen renders without overflow on narrow mobile', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    final client = _createTestClient();
    await tester.pumpWidget(
      MyServerpodApp(client: client, checkConnectionOnStart: false),
    );
    await tester.pumpAndSettle();

    expect(find.text('Sign In'), findsOneWidget);
    expect(find.text('Create Account'), findsOneWidget);
    expect(find.text('NOT CHECKED'), findsOneWidget);
  });

  testWidgets(
    'Authenticated home screen renders cleanly on desktop and mobile',
    (tester) async {
      final client = _createTestClient();
      await client.auth.updateSignedInUser(
        AuthSuccess(
          authStrategy: 'jwt',
          token: 'test-token',
          authUserId: UuidValue.fromString(
            '00000000-0000-4000-8000-000000000001',
          ),
          scopeNames: const {},
        ),
      );

      tester.view.physicalSize = const Size(1200, 800);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(
        MyServerpodApp(client: client, checkConnectionOnStart: false),
      );
      await tester.pumpAndSettle();

      expect(find.text('RPC ENDPOINT · greeting.hello'), findsOneWidget);
      expect(find.text('USER PROFILE'), findsOneWidget);
      expect(find.text('SESSION CONTROLS'), findsOneWidget);
      expect(find.text('Sign Out'), findsOneWidget);

      tester.view.physicalSize = const Size(390, 844);
      await tester.pumpAndSettle();

      expect(find.text('Sign Out'), findsOneWidget);
      expect(find.text('SERVER CONNECTION'), findsOneWidget);
    },
  );
}
