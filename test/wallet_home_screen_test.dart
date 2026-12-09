import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:paywallet_app/app/routes/app_router.dart';
import 'package:paywallet_app/app/routes/route_names.dart';
import 'package:paywallet_app/features/add_money/presentation/screens/add_money_screen.dart';
import 'package:paywallet_app/features/authentication/presentation/screens/enter_mpin_screen.dart';
import 'package:paywallet_app/features/authentication/presentation/screens/login_screen.dart';
import 'package:paywallet_app/features/send_money/presentation/screens/send_money_screen.dart';
import 'package:paywallet_app/features/transactions/presentation/screens/transaction_history_screen.dart';
import 'package:paywallet_app/features/wallet/presentation/screens/home_screen.dart';

void main() {
  testWidgets('Wallet Add Money navigates to AddMoneyScreen then EnterMpinScreen', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(412, 915);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      const MaterialApp(
        initialRoute: RouteNames.home,
        onGenerateRoute: AppRouter.onGenerateRoute,
      ),
    );

    expect(find.byType(HomeScreen), findsOneWidget);
    expect(find.text('₹12,500.00'), findsOneWidget);

    await tester.tap(find.text('Add Money'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.byType(AddMoneyScreen), findsOneWidget);

    await tester.tap(find.text('Add ₹1,000'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.byType(EnterMpinScreen), findsOneWidget);

    await tester.tap(
      find.descendant(
        of: find.byType(EnterMpinScreen),
        matching: find.byIcon(Icons.arrow_back_rounded),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.byType(AddMoneyScreen), findsOneWidget);
  });

  testWidgets('Wallet Send Money navigates to SendMoneyScreen then EnterMpinScreen', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(412, 915);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      const MaterialApp(
        initialRoute: RouteNames.home,
        onGenerateRoute: AppRouter.onGenerateRoute,
      ),
    );

    await tester.tap(find.text('Send Money'));
    await tester.pumpAndSettle();
    expect(find.byType(SendMoneyScreen), findsOneWidget);

    await tester.tap(find.widgetWithText(GestureDetector, 'Send Money'));
    await tester.pumpAndSettle();
    expect(find.byType(EnterMpinScreen), findsOneWidget);
  });

  testWidgets('Wallet View all and Sign out navigate properly', (tester) async {
    tester.view.physicalSize = const Size(412, 915);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      const MaterialApp(
        initialRoute: RouteNames.home,
        onGenerateRoute: AppRouter.onGenerateRoute,
      ),
    );

    await tester.tap(find.text('View all'));
    await tester.pumpAndSettle();
    expect(find.byType(TransactionHistoryScreen), findsOneWidget);

    await tester.tap(find.byIcon(Icons.arrow_back_rounded));
    await tester.pumpAndSettle();
    expect(find.byType(HomeScreen), findsOneWidget);

    await tester.tap(find.text('Sign out'));
    await tester.pumpAndSettle();
    expect(find.byType(LoginScreen), findsOneWidget);
  });
}
