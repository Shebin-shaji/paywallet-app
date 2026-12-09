import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:paywallet_app/app/app.dart';
import 'package:paywallet_app/core/constants/app_constants.dart';
import 'package:paywallet_app/features/authentication/presentation/screens/login_screen.dart';
import 'package:paywallet_app/features/authentication/presentation/screens/splash_screen.dart';

void main() {
  testWidgets(
    'PayWalletApp shows SplashScreen with loader for 3 seconds then LoginScreen',
    (tester) async {
      await tester.pumpWidget(const PayWalletApp());

      expect(find.byType(SplashScreen), findsOneWidget);
      expect(find.bySemanticsLabel('Loading PayWallet'), findsOneWidget);
      final image = tester.widget<Image>(find.byType(Image));
      expect(
        (image.image as AssetImage).assetName,
        AppConstants.splashImagePath,
      );
      expect(find.byType(LoginScreen), findsNothing);

      await tester.pump(const Duration(seconds: 2));
      expect(find.byType(SplashScreen), findsOneWidget);
      expect(find.byType(LoginScreen), findsNothing);

      await tester.pump(const Duration(seconds: 1));
      await tester.pumpAndSettle();

      expect(find.byType(SplashScreen), findsNothing);
      expect(find.byType(LoginScreen), findsOneWidget);
      expect(find.text('Sign in to PayWallet'), findsOneWidget);
      expect(find.text('Send OTP'), findsOneWidget);
    },
  );
}
