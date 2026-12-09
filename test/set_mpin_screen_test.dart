import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:paywallet_app/app/routes/app_router.dart';
import 'package:paywallet_app/app/routes/route_names.dart';
import 'package:paywallet_app/features/authentication/presentation/screens/create_mpin_screen.dart';
import 'package:paywallet_app/features/authentication/presentation/screens/login_screen.dart';
import 'package:paywallet_app/features/authentication/presentation/screens/verify_otp_screen.dart';
import 'package:paywallet_app/features/wallet/presentation/screens/home_screen.dart';

void main() {
  testWidgets(
    'LoginScreen navigates to VerifyOtpScreen, SetMpinScreen, then HomeScreen',
    (tester) async {
      tester.view.physicalSize = const Size(412, 915);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(
        const MaterialApp(
          initialRoute: RouteNames.login,
          onGenerateRoute: AppRouter.onGenerateRoute,
        ),
      );

      expect(find.byType(LoginScreen), findsOneWidget);

      await tester.tap(find.text('Send OTP'));
      await tester.pumpAndSettle();

      expect(find.byType(VerifyOtpScreen), findsOneWidget);

      await tester.tap(find.text('Verify & Sign in'));
      await tester.pumpAndSettle();

      expect(find.byType(SetMpinScreen), findsOneWidget);
      expect(find.text('Set your MPIN'), findsOneWidget);

      await tester.tap(find.text('Create MPIN'));
      await tester.pumpAndSettle();

      expect(find.byType(HomeScreen), findsOneWidget);
    },
  );
}
