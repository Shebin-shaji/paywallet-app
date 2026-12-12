import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:paywallet_app/core/widgets/custom_primary_appbar.dart';
import 'package:paywallet_app/core/widgets/custom_primary_button.dart';

// TODO: fix these imports to wherever your shared widgets live.
// import 'package:your_app/widgets/custom_primary_app_bar.dart';
// import 'package:your_app/widgets/custom_primary_button.dart';

/// Design tokens sampled from the mockup.
class _C {
  static const bg = Color(0xFF000000);
  static const surface = Color(0xFF1C1C1E);
  static const border = Color(0xFF2A2A2D);
  static const muted = Color(0xFF9A9A9F);
  static const lime = Color(0xFFC4F54D);
}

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
      backgroundColor: _C.bg,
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
                  color: _C.surface,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.lock_outline_rounded,
                  size: 22,
                  color: _C.lime,
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'Enter MPIN',
                style: TextStyle(
                  fontSize: 40,
                  fontWeight: FontWeight.w400,
                  color: Colors.white,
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
                  color: _C.muted,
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
                          color: _C.surface,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(
                            color: active ? _C.lime : _C.border,
                            width: 1,
                          ),
                        ),
                        child: filled
                            ? Container(
                                width: 11,
                                height: 11,
                                decoration: const BoxDecoration(
                                  color: Colors.white,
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
