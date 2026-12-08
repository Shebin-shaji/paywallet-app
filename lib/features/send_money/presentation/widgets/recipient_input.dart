import 'package:flutter/material.dart';
import 'package:paywallet_app/core/widgets/app_text_field.dart';

class RecipientInput extends StatelessWidget {
  const RecipientInput({super.key, this.controller});

  final TextEditingController? controller;

  @override
  Widget build(BuildContext context) {
    return AppTextField(
      controller: controller,
      keyboardType: TextInputType.phone,
      hintText: '+91 98765 43210',
    );
  }
}

