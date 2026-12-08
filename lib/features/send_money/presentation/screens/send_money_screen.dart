import 'package:flutter/material.dart';
import 'package:paywallet_app/core/theme/app_colors.dart';
import 'package:paywallet_app/core/theme/app_text_styles.dart';
import 'package:paywallet_app/core/utils/validators.dart';
import 'package:paywallet_app/core/widgets/app_button.dart';
import 'package:paywallet_app/core/widgets/app_text_field.dart';
import 'package:paywallet_app/features/send_money/presentation/screens/transfer_confirmation_screen.dart';
import 'package:paywallet_app/features/send_money/presentation/widgets/recipient_input.dart';

class SendMoneyScreen extends StatefulWidget {
  const SendMoneyScreen({super.key});

  @override
  State<SendMoneyScreen> createState() => _SendMoneyScreenState();
}

class _SendMoneyScreenState extends State<SendMoneyScreen> {
  final TextEditingController _recipientController = TextEditingController();
  final TextEditingController _amountController = TextEditingController();
  String? _error;

  @override
  void dispose() {
    _recipientController.dispose();
    _amountController.dispose();
    super.dispose();
  }

  void _continue() {
    final recipientError = Validators.phoneNumber(_recipientController.text);
    final amountError = Validators.amount(_amountController.text);
    if (recipientError != null || amountError != null) {
      setState(() => _error = recipientError ?? amountError);
      return;
    }

    setState(() => _error = null);
    final amount = double.parse(_amountController.text.trim());
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => TransferConfirmationScreen(
          recipient: _recipientController.text.trim(),
          amount: amount,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(title: const Text('Send Money')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Recipient', style: AppTextStyles.fieldLabel),
            const SizedBox(height: 10),
            RecipientInput(controller: _recipientController),
            const SizedBox(height: 18),
            const Text('Amount', style: AppTextStyles.fieldLabel),
            const SizedBox(height: 10),
            AppTextField(
              controller: _amountController,
              keyboardType: TextInputType.number,
              hintText: '250.00',
            ),
            if (_error != null) ...[
              const SizedBox(height: 8),
              Text(
                _error!,
                style: const TextStyle(color: AppColors.error, fontSize: 13),
              ),
            ],
            const SizedBox(height: 24),
            AppButton(label: 'Continue', onPressed: _continue),
          ],
        ),
      ),
    );
  }
}

