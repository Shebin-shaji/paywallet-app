import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:paywallet_app/app/routes/route_names.dart';
import 'package:paywallet_app/core/theme/app_colors.dart';
import 'package:paywallet_app/core/widgets/custom_primary_appbar.dart';
import 'package:paywallet_app/core/widgets/custom_primary_button.dart';

class SetMpinScreen extends StatefulWidget {
  const SetMpinScreen({super.key});

  @override
  State<SetMpinScreen> createState() => _SetMpinScreenState();
}

class _SetMpinScreenState extends State<SetMpinScreen> {
  final _pin = TextEditingController();
  final _confirm = TextEditingController();
  final _pinFocus = FocusNode();
  final _confirmFocus = FocusNode();

  @override
  void initState() {
    super.initState();
    // Jump to "Confirm MPIN" once the first 4 digits are in.
    _pin.addListener(() {
      if (_pin.text.length == 4) _confirmFocus.requestFocus();
    });
  }

  @override
  void dispose() {
    _pin.dispose();
    _confirm.dispose();
    _pinFocus.dispose();
    _confirmFocus.dispose();
    super.dispose();
  }

  void _create() {
    Navigator.of(context)
        .pushNamedAndRemoveUntil(RouteNames.home, (_) => false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const CustomPrimaryAppbar(),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(24, 32, 24, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Set your MPIN',
                    style: TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 40,
                      height: 1.15,
                      fontWeight: FontWeight.w400,
                      letterSpacing: -.5,
                    ),
                  ),
                  const SizedBox(height: 22),
                  const Text(
                    'Create a 4-digit MPIN to keep your wallet secure.',
                    style: TextStyle(color: AppColors.textMuted, fontSize: 15, height: 1.3),
                  ),
                  const SizedBox(height: 24),
                  const _Label('Enter MPIN'),
                  const SizedBox(height: 12),
                  _PinRow(controller: _pin, focus: _pinFocus),
                  const SizedBox(height: 16),
                  const _Label('Confirm MPIN'),
                  const SizedBox(height: 12),
                  _PinRow(controller: _confirm, focus: _confirmFocus),
                  const SizedBox(height: 20),
                  const _InfoCard(),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
            child: CustomPrimaryButton(text: 'Create MPIN', onPressed: _create),
          ),
        ],
      ),
    );
  }
}

class _Label extends StatelessWidget {
  final String text;
  const _Label(this.text);

  @override
  Widget build(BuildContext context) => Text(
    text,
    style: const TextStyle(
      color: AppColors.textPrimary,
      fontSize: 13,
      fontWeight: FontWeight.w500,
    ),
  );
}

// One hidden field drives the four boxes; entered digits show as dots.
class _PinRow extends StatelessWidget {
  final TextEditingController controller;
  final FocusNode focus;
  const _PinRow({required this.controller, required this.focus});

  static const _len = 4;

  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: focus.requestFocus,
    child: Stack(
      children: [
        Positioned.fill(
          child: Opacity(
            opacity: 0,
            child: TextField(
              controller: controller,
              focusNode: focus,
              keyboardType: TextInputType.number,
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
                LengthLimitingTextInputFormatter(_len),
              ],
            ),
          ),
        ),
        IgnorePointer(
          child: ListenableBuilder(
            listenable: Listenable.merge([controller, focus]),
            builder: (_, __) {
              final n = controller.text.length;
              final active = n >= _len ? _len - 1 : n;
              return Row(
                children: List.generate(_len, (i) {
                  final isActive = focus.hasFocus && i == active;
                  return Expanded(
                    child: Padding(
                      padding: EdgeInsets.only(right: i == _len - 1 ? 0 : 8),
                      child: Container(
                        height: 56,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: AppColors.surface,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(
                            color: isActive ? AppColors.primary : AppColors.border,
                            width: 1,
                          ),
                        ),
                        child: i < n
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
        ),
      ],
    ),
  );
}

class _InfoCard extends StatelessWidget {
  const _InfoCard();

  @override
  Widget build(BuildContext context) => Container(
    width: double.infinity,
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: AppColors.surfaceElevated,
      borderRadius: BorderRadius.circular(22),
    ),
    child: const Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.only(top: 2),
          child: Icon(Icons.lock_outline_rounded, size: 18, color: AppColors.primary),
        ),
        SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Unlocking PayWallet',
                style: TextStyle(
                  color: AppColors.primary,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: 4),
              Text(
                'We’ll ask for your MPIN again when you return to the app.',
                style: TextStyle(color: AppColors.textMuted, fontSize: 11.5, height: 1.35),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}
