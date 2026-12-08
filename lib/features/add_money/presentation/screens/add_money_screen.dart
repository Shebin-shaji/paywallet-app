import 'package:flutter/material.dart';
import 'package:paywallet_app/core/theme/app_colors.dart';
import 'package:paywallet_app/core/theme/app_text_styles.dart';
import 'package:paywallet_app/core/utils/validators.dart';
import 'package:paywallet_app/core/widgets/app_button.dart';
import 'package:paywallet_app/core/widgets/app_text_field.dart';

class AddMoneyScreen extends StatefulWidget {
  const AddMoneyScreen({super.key});

  @override
  State<AddMoneyScreen> createState() => _AddMoneyScreenState();
}

class _AddMoneyScreenState extends State<AddMoneyScreen> {
  final TextEditingController _amountController = TextEditingController();
  String? _error;

  @override
  void dispose() {
    _amountController.dispose();
    super.dispose();
  }

  void _onAddMoney() {
    final error = Validators.amount(_amountController.text);
    if (error != null) {
      setState(() => _error = error);
      return;
    }
    setState(() => _error = null);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Added ₹${_amountController.text.trim()} to wallet'),
        backgroundColor: AppColors.navy,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(title: const Text('Add Money')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Amount', style: AppTextStyles.fieldLabel),
            const SizedBox(height: 12),
            AppTextField(
              controller: _amountController,
              keyboardType: TextInputType.number,
              hintText: '500.00',
            ),
            if (_error != null) ...[
              const SizedBox(height: 8),
              Text(
                _error!,
                style: const TextStyle(color: AppColors.error, fontSize: 13),
              ),
            ],
            const SizedBox(height: 24),
            AppButton(label: 'Add Money', onPressed: _onAddMoney),
          ],
        ),
      ),
    );
  }
}

