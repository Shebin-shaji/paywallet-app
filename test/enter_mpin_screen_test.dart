import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:paywallet_app/features/authentication/presentation/screens/enter_mpin_screen.dart';

void main() {
  testWidgets('EnterMpinScreen renders keypad and back navigation', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(412, 915);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      const MaterialApp(
        home: EnterMpinScreen(),
      ),
    );

    expect(find.text('Enter MPIN'), findsOneWidget);
    expect(find.text('Enter your 4-digit MPIN to continue.'), findsOneWidget);
    expect(find.text('1'), findsOneWidget);
    expect(find.byIcon(Icons.backspace_outlined), findsOneWidget);
    expect(find.byIcon(Icons.arrow_back_rounded), findsOneWidget);
  });
}
