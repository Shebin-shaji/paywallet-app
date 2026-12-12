import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:paywallet_app/core/widgets/custom_primary_button.dart';

// TODO: fix this import to wherever your button lives.
// import 'package:your_app/widgets/custom_primary_button.dart';

/// Design tokens sampled from the mockup.
class _C {
  static const bg = Color(0xFF000000);
  static const surface = Color(0xFF1C1C1E);
  static const muted = Color(0xFF9A9A9F);
  static const label = Color(0xFFA5A5AA);
  static const contactBg = Color(0xFF2E2552);
  static const contactIcon = Color(0xFFC9BCFF);
}

class SendMoneyScreen extends StatefulWidget {
  const SendMoneyScreen({
    super.key,
    this.initialPhone = '91234 56780',
    this.initialAmount = 500,
    this.onConfirm,
    this.onContactTap,
    this.onCountryTap,
  });

  final String initialPhone;
  final int initialAmount;
  final void Function(String countryCode, String phone, int amount)? onConfirm;
  final VoidCallback? onContactTap;
  final VoidCallback? onCountryTap;

  @override
  State<SendMoneyScreen> createState() => _SendMoneyScreenState();
}

class _SendMoneyScreenState extends State<SendMoneyScreen> {
  late final TextEditingController _phoneCtrl = TextEditingController(
    text: widget.initialPhone,
  );
  late final TextEditingController _amountCtrl = TextEditingController(
    text: _inr(widget.initialAmount),
  );

  String get _phoneDigits => _phoneCtrl.text.replaceAll(' ', '');
  int get _amount => int.tryParse(_amountCtrl.text.replaceAll(',', '')) ?? 0;

  @override
  void dispose() {
    _phoneCtrl.dispose();
    _amountCtrl.dispose();
    super.dispose();
  }

  void _confirm() {
    if (_phoneDigits.length != 10 || _amount <= 0) return;
    widget.onConfirm?.call('+91', _phoneDigits, _amount);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _C.bg,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 27),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 12),
              GestureDetector(
                onTap: () => Navigator.maybePop(context),
                child: Container(
                  width: 38,
                  height: 38,
                  decoration: const BoxDecoration(
                    color: _C.surface,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.arrow_back_rounded,
                    color: Colors.white,
                    size: 18,
                  ),
                ),
              ),
              const SizedBox(height: 14),
              const Text(
                'Send Money',
                style: TextStyle(
                  fontSize: 36,
                  fontWeight: FontWeight.w400,
                  color: Colors.white,
                  letterSpacing: -0.5,
                  height: 1.2,
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                'Send money instantly to a PayWallet user.',
                style: TextStyle(
                  fontSize: 14.5,
                  fontWeight: FontWeight.w400,
                  color: _C.muted,
                ),
              ),
              const SizedBox(height: 20),
              _phoneCard(),
              const SizedBox(height: 14),
              _amountCard(),
              const Spacer(),
              // Existing button — only the label is passed.
              CustomPrimaryButton(text: 'Confirm & Send', onPressed: _confirm),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  Widget _phoneCard() {
    return Container(
      width: double.infinity,
      height: 80,
      padding: const EdgeInsets.fromLTRB(16, 0, 14, 0),
      decoration: BoxDecoration(
        color: _C.surface,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text(
            'Recipient phone number',
            style: TextStyle(
              fontSize: 12.5,
              fontWeight: FontWeight.w400,
              color: _C.label,
            ),
          ),
          const SizedBox(height: 6),
          Row(
            children: [
              GestureDetector(
                onTap: widget.onCountryTap,
                behavior: HitTestBehavior.opaque,
                child: const Row(
                  children: [
                    _IndiaFlag(),
                    SizedBox(width: 8),
                    Text(
                      '+91',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w400,
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(width: 6),
                    Icon(
                      Icons.keyboard_arrow_down_rounded,
                      size: 16,
                      color: _C.muted,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: TextField(
                  controller: _phoneCtrl,
                  keyboardType: TextInputType.phone,
                  cursorColor: Colors.white,
                  inputFormatters: [_PhoneFormatter()],
                  style: const TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.w400,
                    color: Colors.white,
                  ),
                  decoration: const InputDecoration(
                    isCollapsed: true,
                    border: InputBorder.none,
                  ),
                ),
              ),
              GestureDetector(
                onTap: widget.onContactTap,
                child: Container(
                  width: 34,
                  height: 34,
                  decoration: const BoxDecoration(
                    color: _C.contactBg,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.person_outline_rounded,
                    size: 17,
                    color: _C.contactIcon,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _amountCard() {
    const valueStyle = TextStyle(
      fontSize: 35,
      fontWeight: FontWeight.w400,
      color: Colors.white,
      letterSpacing: -0.5,
      height: 1.15,
    );

    return Container(
      width: double.infinity,
      height: 92,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: _C.surface,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text(
            'Amount',
            style: TextStyle(
              fontSize: 12.5,
              fontWeight: FontWeight.w400,
              color: _C.label,
            ),
          ),
          const SizedBox(height: 4),
          TextField(
            controller: _amountCtrl,
            keyboardType: TextInputType.number,
            cursorColor: Colors.white,
            inputFormatters: [
              FilteringTextInputFormatter.digitsOnly,
              _InrFormatter(maxDigits: 6),
            ],
            style: valueStyle,
            decoration: const InputDecoration(
              isCollapsed: true,
              border: InputBorder.none,
              prefixText: '₹',
              prefixStyle: valueStyle,
            ),
          ),
        ],
      ),
    );
  }
}

/// Tiny India flag drawn in code (no asset needed).
class _IndiaFlag extends StatelessWidget {
  const _IndiaFlag();

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(2),
      child: SizedBox(
        width: 14,
        height: 10,
        child: Stack(
          alignment: Alignment.center,
          children: [
            Column(
              children: [
                Expanded(child: Container(color: const Color(0xFFFF9933))),
                Expanded(child: Container(color: Colors.white)),
                Expanded(child: Container(color: const Color(0xFF138808))),
              ],
            ),
            Container(
              width: 3,
              height: 3,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Color(0xFF000080),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// 10 digits, formatted as "XXXXX XXXXX".
class _PhoneFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    var d = newValue.text.replaceAll(RegExp(r'[^0-9]'), '');
    if (d.length > 10) d = d.substring(0, 10);
    final text = d.length > 5 ? '${d.substring(0, 5)} ${d.substring(5)}' : d;
    return TextEditingValue(
      text: text,
      selection: TextSelection.collapsed(offset: text.length),
    );
  }
}

/// Keeps digits only, caps the length and re-inserts Indian grouping.
class _InrFormatter extends TextInputFormatter {
  _InrFormatter({required this.maxDigits});
  final int maxDigits;

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    var digits = newValue.text.replaceAll(RegExp(r'[^0-9]'), '');
    if (digits.length > maxDigits) digits = digits.substring(0, maxDigits);
    final text = digits.isEmpty ? '' : _inr(int.parse(digits));
    return TextEditingValue(
      text: text,
      selection: TextSelection.collapsed(offset: text.length),
    );
  }
}

/// Indian digit grouping: 1,00,000.
String _inr(int n) {
  final s = n.abs().toString();
  if (s.length <= 3) return s;
  final last3 = s.substring(s.length - 3);
  var rest = s.substring(0, s.length - 3);
  final parts = <String>[];
  while (rest.length > 2) {
    parts.insert(0, rest.substring(rest.length - 2));
    rest = rest.substring(0, rest.length - 2);
  }
  if (rest.isNotEmpty) parts.insert(0, rest);
  return '${parts.join(',')},$last3';
}
