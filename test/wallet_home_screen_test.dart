import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:paywallet_app/app/routes/app_router.dart';
import 'package:paywallet_app/app/routes/route_names.dart';
import 'package:paywallet_app/features/add_money/presentation/screens/add_money_screen.dart';
import 'package:paywallet_app/features/authentication/presentation/screens/enter_mpin_screen.dart';
import 'package:paywallet_app/features/send_money/presentation/screens/send_money_screen.dart';
import 'package:paywallet_app/features/transactions/presentation/screens/transaction_history_screen.dart';
import 'package:paywallet_app/features/wallet/presentation/screens/home_screen.dart';

void main() {
  Future<void> enterPin(WidgetTester tester, String pin) async {
    for (final ch in pin.split('')) {
      await tester.tap(find.text(ch));
      await tester.pump();
    }
    await tester.pumpAndSettle();
  }

  testWidgets('Wallet Add Money button adds money after MPIN and updates balance', (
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

    expect(find.text('₹12,500.00'), findsOneWidget);

    await tester.tap(find.text('Add Money'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.byType(AddMoneyScreen), findsOneWidget);

    await tester.tap(find.text('₹5,000'));
    await tester.pump();
    await tester.tap(find.text('Add ₹5,000'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));

    expect(find.byType(EnterMpinScreen), findsOneWidget);
    await enterPin(tester, '1234');

    expect(find.byType(HomeScreen), findsOneWidget);
    expect(find.text('₹17,500.00'), findsOneWidget);
    expect(find.text('+ ₹5,000'), findsOneWidget);
  });

  testWidgets('Wallet Send Money button sends money after MPIN and updates balance', (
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
    await enterPin(tester, '1234');

    expect(find.byType(HomeScreen), findsOneWidget);
    expect(find.text('₹12,000.00'), findsOneWidget);
    expect(find.text('Sent to +91 91234 56780'), findsOneWidget);
  });

  testWidgets('Wallet View all button navigates to TransactionHistoryScreen', (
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

    await tester.tap(find.text('View all'));
    await tester.pumpAndSettle();

    expect(find.byType(TransactionHistoryScreen), findsOneWidget);
    expect(find.text('Transaction History'), findsOneWidget);
    expect(find.text('Received from +91 91234 56780'), findsOneWidget);
  });
}
