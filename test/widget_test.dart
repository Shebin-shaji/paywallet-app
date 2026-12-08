import 'package:flutter_test/flutter_test.dart';
import 'package:paywallet_app/app/app.dart';

void main() {
  testWidgets('PayWalletApp renders LoginScreen initially', (tester) async {
    await tester.pumpWidget(const PayWalletApp());

    expect(find.text('PayWallet'), findsOneWidget);
    expect(find.text('Sign in to PayWallet'), findsOneWidget);
    expect(find.text('Send OTP'), findsOneWidget);
  });
}
