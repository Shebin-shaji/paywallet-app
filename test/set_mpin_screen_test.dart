import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:paywallet_app/app/di/injection.dart';
import 'package:paywallet_app/app/routes/app_router.dart';
import 'package:paywallet_app/app/routes/route_names.dart';
import 'package:paywallet_app/features/authentication/presentation/screens/create_mpin_screen.dart';
import 'package:paywallet_app/features/authentication/presentation/screens/verify_otp_screen.dart';
import 'package:paywallet_app/features/wallet/presentation/screens/home_screen.dart';

void main() {
  testWidgets('VerifyOtpScreen navigates to SetMpinScreen then HomeScreen', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(412, 915);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      const MaterialApp(
        initialRoute: RouteNames.verifyOtp,
        onGenerateRoute: AppRouter.onGenerateRoute,
      ),
    );

    expect(find.byType(VerifyOtpScreen), findsOneWidget);

    await tester.tap(find.text('Verify & Sign in'));
    await tester.pumpAndSettle();

    expect(find.byType(SetMpinScreen), findsOneWidget);
    expect(find.text('Set your MPIN'), findsOneWidget);

    await tester.tap(find.text('Create MPIN'));
    await tester.pumpAndSettle();

    expect(find.byType(HomeScreen), findsOneWidget);
    expect(Injection.currentMpin, '1234');
  });

  testWidgets('SetMpinScreen validates mismatch and updates created MPIN', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(412, 915);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    String? createdPin;
    bool? createdBiometric;

    await tester.pumpWidget(
      MaterialApp(
        home: SetMpinScreen(
          initialPin: '',
          onCreate: (pin, biometric) {
            createdPin = pin;
            createdBiometric = biometric;
          },
        ),
      ),
    );

    final fields = find.byType(TextField);
    await tester.enterText(fields.at(0), '5678');
    await tester.enterText(fields.at(1), '1111');
    await tester.tap(find.text('Create MPIN'));
    await tester.pump();

    expect(find.text('MPINs do not match. Please try again.'), findsOneWidget);
    expect(createdPin, isNull);

    await tester.enterText(fields.at(1), '5678');
    await tester.tap(find.byType(CupertinoSwitch));
    await tester.tap(find.text('Create MPIN'));
    await tester.pump();

    expect(createdPin, '5678');
    expect(createdBiometric, isFalse);
    expect(Injection.currentMpin, '5678');

    // Reset default PIN for subsequent tests.
    Injection.currentMpin = '1234';
  });
}

