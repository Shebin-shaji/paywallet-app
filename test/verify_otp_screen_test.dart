// import 'package:flutter/material.dart';
// import 'package:flutter_test/flutter_test.dart';
// import 'package:paywallet_app/features/authentication/presentation/screens/login_screen.dart';
// import 'package:paywallet_app/features/authentication/presentation/screens/verify_otp_screen.dart';

// void main() {
//   testWidgets('VerifyOtpScreen renders matching theme and 6 OTP fields', (
//     tester,
//   ) async {
//     await tester.pumpWidget(
//       const MaterialApp(
//         home: VerifyOtpScreen(phone: '+91 99999 11111'),
//       ),
//     );

//     expect(find.text('PayWallet'), findsOneWidget);
//     expect(find.text('Verify OTP'), findsNWidgets(2));
//     expect(
//       find.text('Enter the 6-digit code sent to\n+91 99999 11111'),
//       findsOneWidget,
//     );
//     expect(find.text('Enter OTP'), findsOneWidget);
//     expect(find.byType(TextField), findsNWidgets(6));
//     expect(find.text('Resend in 00:30'), findsOneWidget);
//     expect(find.text('Your information is safe with us'), findsOneWidget);
//   });

//   testWidgets('VerifyOtpScreen validates incomplete OTP and verifies 6 digits', (
//     tester,
//   ) async {
//     String? verifiedCode;

//     await tester.pumpWidget(
//       MaterialApp(
//         home: VerifyOtpScreen(
//           onVerified: (code) => verifiedCode = code,
//         ),
//       ),
//     );

//     await tester.tap(find.widgetWithText(ElevatedButton, 'Verify OTP'));
//     await tester.pump();
//     expect(find.text('Please enter the 6-digit OTP'), findsOneWidget);
//     expect(verifiedCode, isNull);

//     final fields = find.byType(TextField);
//     const digits = ['1', '2', '3', '4', '5', '6'];
//     for (var i = 0; i < digits.length; i++) {
//       await tester.enterText(fields.at(i), digits[i]);
//       await tester.pump();
//     }

//     expect(find.text('Please enter the 6-digit OTP'), findsNothing);

//     await tester.tap(find.widgetWithText(ElevatedButton, 'Verify OTP'));
//     await tester.pump();
//     expect(verifiedCode, '123456');
//   });

//   testWidgets('VerifyOtpScreen supports resend after countdown expires', (
//     tester,
//   ) async {
//     await tester.pumpWidget(
//       const MaterialApp(
//         home: VerifyOtpScreen(resendDurationSeconds: 2),
//       ),
//     );

//     await tester.enterText(find.byType(TextField).first, '9');
//     await tester.pump();
//     expect(find.text('Resend in 00:02'), findsOneWidget);

//     await tester.pump(const Duration(seconds: 2));
//     expect(find.text('Resend OTP'), findsOneWidget);

//     await tester.tap(find.text('Resend OTP'));
//     await tester.pump();

//     expect(find.text('Resend in 00:02'), findsOneWidget);
//     expect(find.text('9'), findsNothing);
//   });

//   testWidgets('LoginScreen navigates to VerifyOtpScreen on Send OTP', (
//     tester,
//   ) async {
//     await tester.pumpWidget(const MaterialApp(home: LoginScreen()));

//     await tester.enterText(find.byType(TextField), '+91 91234 56789');
//     await tester.tap(find.widgetWithText(ElevatedButton, 'Send OTP'));
//     await tester.pumpAndSettle();

//     expect(find.byType(VerifyOtpScreen), findsOneWidget);
//     expect(
//       find.text('Enter the 6-digit code sent to\n+91 91234 56789'),
//       findsOneWidget,
//     );
//     expect(find.byIcon(Icons.arrow_back_rounded), findsOneWidget);
//   });
// }
