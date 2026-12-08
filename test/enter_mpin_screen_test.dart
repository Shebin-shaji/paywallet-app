import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:paywallet_app/features/authentication/presentation/screens/enter_mpin_screen.dart';

void main() {
  testWidgets('EnterMpinScreen renders keypad, error banner, and triggers onCompleted', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(412, 915);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    String? completedPin;

    await tester.pumpWidget(
      MaterialApp(
        home: EnterMpinScreen(
          initialPin: '',
          triesLeft: 1,
          onCompleted: (pin) => completedPin = pin,
        ),
      ),
    );

    expect(find.text('Enter MPIN'), findsOneWidget);
    expect(find.text('Enter your 4-digit MPIN to continue.'), findsOneWidget);
    expect(find.textContaining('Wrong MPIN.'), findsOneWidget);

    await tester.tap(find.text('1'));
    await tester.tap(find.text('2'));
    await tester.tap(find.text('3'));
    await tester.tap(find.byIcon(Icons.backspace_outlined));
    await tester.tap(find.text('5'));
    await tester.tap(find.text('6'));
    await tester.pump();

    expect(completedPin, '1256');
  });
}

