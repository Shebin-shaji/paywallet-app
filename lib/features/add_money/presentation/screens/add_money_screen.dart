import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:paywallet_app/app/routes/route_names.dart';
import 'package:paywallet_app/core/widgets/custom_primary_button.dart';

// TODO: fix this import to wherever your button lives.
// import 'package:your_app/widgets/custom_primary_button.dart';

/// Design tokens sampled from the mockup.
class _C {
  static const bg = Color(0xFF000000);
  static const surface = Color(0xFF1C1C1E);
  static const muted = Color(0xFF8E8E93);
  static const lime = Color(0xFFC4F54D);
}

class AddMoneyScreen extends StatefulWidget {
  const AddMoneyScreen({super.key, this.initialAmount = 1000, this.onAddMoney});

  final int initialAmount;
  final ValueChanged<int>? onAddMoney;

  @override
  State<AddMoneyScreen> createState() => _AddMoneyScreenState();
}

class _AddMoneyScreenState extends State<AddMoneyScreen> {
  static const _min = 10;
  static const _max = 50000;
  static const _quick = [500, 1000, 5000, 10000];

  late final TextEditingController _ctrl = TextEditingController(
    text: _inr(widget.initialAmount),
  );

  int get _value => int.tryParse(_ctrl.text.replaceAll(',', '')) ?? 0;

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  void _pick(int v) {
    setState(() => _ctrl.text = _inr(v));
    _ctrl.selection = TextSelection.collapsed(offset: _ctrl.text.length);
  }

  void _submit() {
    Navigator.of(context).pushNamed(RouteNames.enterMpin);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _C.bg,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 26),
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
                'Add Money',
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
                'Add money to your PayWallet.',
                style: TextStyle(
                  fontSize: 14.5,
                  fontWeight: FontWeight.w400,
                  color: _C.muted,
                ),
              ),
              const SizedBox(height: 14),
              _amountCard(),
              const SizedBox(height: 14),
              _chips(),
              const SizedBox(height: 14),
              const Text(
                'Allowed range: ₹10 to ₹50,000',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                  color: _C.muted,
                ),
              ),
              const Spacer(),
              // Existing button — only the label is passed.
              CustomPrimaryButton(
                text: 'Add Money',
                onPressed: _submit,
                icon: Icons.add,
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  Widget _amountCard() {
    return Container(
      width: double.infinity,
      height: 90,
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
              color: _C.muted,
            ),
          ),
          const SizedBox(height: 2),
          TextField(
            controller: _ctrl,
            keyboardType: TextInputType.number,
            cursorColor: _C.lime,
            onChanged: (_) => setState(() {}),
            inputFormatters: [
              FilteringTextInputFormatter.digitsOnly,
              _InrFormatter(maxDigits: 5),
            ],
            style: const TextStyle(
              fontSize: 35,
              fontWeight: FontWeight.w400,
              color: Colors.white,
              letterSpacing: -0.5,
              height: 1.15,
            ),
            decoration: const InputDecoration(
              isCollapsed: true,
              border: InputBorder.none,
              prefixText: '₹',
              prefixStyle: TextStyle(
                fontSize: 35,
                fontWeight: FontWeight.w400,
                color: Colors.white,
                letterSpacing: -0.5,
                height: 1.15,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _chips() {
    return Row(
      children: [
        for (var i = 0; i < _quick.length; i++) ...[
          if (i != 0) const SizedBox(width: 8),
          Expanded(
            child: _Chip(
              label: '₹${_inr(_quick[i])}',
              selected: _value == _quick[i],
              onTap: () => _pick(_quick[i]),
            ),
          ),
        ],
      ],
    );
  }
}

class _Chip extends StatelessWidget {
  const _Chip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 38,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: selected ? _C.lime : _C.surface,
          borderRadius: BorderRadius.circular(24),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 12.5,
            fontWeight: FontWeight.w400,
            color: selected ? Colors.black : Colors.white,
          ),
        ),
      ),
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
