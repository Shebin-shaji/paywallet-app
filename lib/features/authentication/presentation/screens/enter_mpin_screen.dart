import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:paywallet_app/core/theme/app_colors.dart';
import 'package:paywallet_app/core/widgets/custom_primary_appbar.dart';
import 'package:paywallet_app/core/widgets/custom_primary_button.dart';

class EnterMpinScreen extends StatefulWidget {
  const EnterMpinScreen({super.key, this.initialPin = '123', this.onConfirm});

  /// Pre-filled so the screen matches the mockup (3 dots, 4th box active).
  /// Pass '' for an empty form.
  final String initialPin;
  final ValueChanged<String>? onConfirm;

  @override
  State<EnterMpinScreen> createState() => _EnterMpinScreenState();
}

class _EnterMpinScreenState extends State<EnterMpinScreen> {
  static const _len = 4;

  late final TextEditingController _ctrl = TextEditingController(
    text: widget.initialPin,
  )..selection = TextSelection.collapsed(offset: widget.initialPin.length);
  final FocusNode _focus = FocusNode();

  @override
  void dispose() {
    _ctrl.dispose();
    _focus.dispose();
    super.dispose();
  }

  void _confirm() {
    if (_ctrl.text.length == _len) widget.onConfirm?.call(_ctrl.text);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      // Existing app bar — only the title is passed.
      appBar: CustomPrimaryAppbar(),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25),
          child: Column(
            children: [
              const SizedBox(height: 36),
              Container(
                width: 64,
                height: 64,
                decoration: const BoxDecoration(
                  color: AppColors.surface,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.lock_outline_rounded,
                  size: 22,
                  color: AppColors.primary,
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'Enter MPIN',
                style: TextStyle(
                  fontSize: 40,
                  fontWeight: FontWeight.w400,
                  color: AppColors.textPrimary,
                  letterSpacing: -0.6,
                  height: 1.2,
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                'Enter your 4-digit MPIN to continue.',
                style: TextStyle(
                  fontSize: 13.5,
                  fontWeight: FontWeight.w400,
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(height: 22),
              _pinBoxes(),
              const Spacer(),
              // Existing button — only the label is passed.
              CustomPrimaryButton(text: 'Confirm Pin', onPressed: _confirm),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  Widget _pinBoxes() {
    return SizedBox(
      height: 58,
      child: Stack(
        children: [
          ListenableBuilder(
            listenable: Listenable.merge([_ctrl, _focus]),
            builder: (_, __) {
              final len = _ctrl.text.length;
              return Row(
                children: List.generate(_len, (i) {
                  final filled = i < len;
                  final active = _focus.hasFocus && i == len && len < _len;
                  return Expanded(
                    child: Padding(
                      padding: EdgeInsets.only(left: i == 0 ? 0 : 8),
                      child: Container(
                        height: 58,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: AppColors.surface,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(
                            color: active ? AppColors.primary : AppColors.border,
                            width: 1,
                          ),
                        ),
                        child: filled
                            ? Container(
                                width: 11,
                                height: 11,
                                decoration: const BoxDecoration(
                                  color: AppColors.textPrimary,
                                  shape: BoxShape.circle,
                                ),
                              )
                            : null,
                      ),
                    ),
                  );
                }),
              );
            },
          ),
          // Invisible field that captures the keyboard input.
          Positioned.fill(
            child: Opacity(
              opacity: 0,
              child: TextField(
                controller: _ctrl,
                focusNode: _focus,
                autofocus: true,
                keyboardType: TextInputType.number,
                maxLength: _len,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                showCursor: false,
                enableInteractiveSelection: false,
                decoration: const InputDecoration(
                  counterText: '',
                  border: InputBorder.none,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
