import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:paywallet_app/app/app.dart';
import 'package:paywallet_app/core/constants/app_constants.dart';
import 'package:paywallet_app/core/theme/app_colors.dart';
import 'package:paywallet_app/features/authentication/presentation/screens/login_screen.dart';
import 'package:paywallet_app/features/authentication/presentation/screens/splash_screen.dart';

void main() {
  testWidgets(
    'SplashScreen renders black background, animated progress bar, and transitions to LoginScreen',
    (tester) async {
      await tester.pumpWidget(const PayWalletApp());

      expect(find.byType(SplashScreen), findsOneWidget);
      expect(find.bySemanticsLabel('Loading PayWallet'), findsOneWidget);

      final scaffold = tester.widget<Scaffold>(find.byType(Scaffold));
      expect(scaffold.backgroundColor, AppColors.background);

      final image = tester.widget<Image>(find.byType(Image));
      expect(
        (image.image as AssetImage).assetName,
        AppConstants.splashImagePath,
      );

      final initialFill = tester.widget<FractionallySizedBox>(
        find.byType(FractionallySizedBox),
      );
      expect(initialFill.widthFactor, closeTo(0.08, 0.01));

      await tester.pump(const Duration(milliseconds: 1500));
      final midFill = tester.widget<FractionallySizedBox>(
        find.byType(FractionallySizedBox),
      );
      expect(midFill.widthFactor, greaterThan(0.4));
      expect(midFill.widthFactor, lessThan(0.9));
      expect(find.byType(LoginScreen), findsNothing);

      await tester.pump(const Duration(milliseconds: 1500));
      await tester.pumpAndSettle();

      expect(find.byType(SplashScreen), findsNothing);
      expect(find.byType(LoginScreen), findsOneWidget);
    },
  );
}

