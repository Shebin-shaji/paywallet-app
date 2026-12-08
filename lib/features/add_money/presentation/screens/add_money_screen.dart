import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:paywallet_app/app/di/injection.dart';
import 'package:paywallet_app/features/authentication/presentation/screens/enter_mpin_screen.dart';

// ── Design tokens ───────────────────────────────────────────────
const _navy = Color(0xFF1B2A5E);
const _ink = Color(0xFF0F1B3D);
const _grey = Color(0xFF5F6780);
const _border = Color(0xFFDCE1EE);
const _infoBg = Color(0xFFEDF1FA);
const _testBg = Color(0xFFE2EBFB);
const _green = Color(0xFF1E8E4E);
const _greenBg = Color(0xFFDFF3E6);
const _red = Color(0xFFD64545);
const _redBg = Color(0xFFFCE2E2);
const _slate = Color(0xFF4A5470);
const _slateBg = Color(0xFFE6E9F2);

class AddMoneyScreen extends StatefulWidget {
  const AddMoneyScreen({super.key});

  @override
  State<AddMoneyScreen> createState() => _AddMoneyScreenState();
}

class _AddMoneyScreenState extends State<AddMoneyScreen> {
  static const _quick = [500, 1000, 5000, 10000];
  final _amount = TextEditingController(text: '1,000');
  String? _error;

  int get _value => int.tryParse(_amount.text.replaceAll(',', '')) ?? 0;

  void _pick(int v) => setState(() {
    _amount.text = _CommaFormatter.format(v.toString());
    _error = null;
  });

  Future<void> _submitAddMoney() async {
    final amount = _value;
    if (amount < 10 || amount > 50000) {
      setState(() => _error = 'Enter an amount between ₹10 and ₹50,000.');
      return;
    }

    setState(() => _error = null);
    final verified = await Navigator.of(context).push<bool>(
      MaterialPageRoute<bool>(
        builder: (_) => EnterMpinScreen(
          initialPin: '',
          triesLeft: 3,
          expectedPin: Injection.currentMpin,
        ),
      ),
    );

    if (verified == true && mounted) {
      Navigator.of(context).pop<int>(amount);
    }
  }

  @override
  void dispose() {
    _amount.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.white, Color(0xFFF3F5FC)],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const _TopBar(),
                const SizedBox(height: 14),
                const _InfoBar(
                  text: 'Allowed range: ₹10 to ₹50,000',
                  bg: _infoBg,
                  size: 11,
                  height: 32,
                ),
                const SizedBox(height: 18),
                const Padding(
                  padding: EdgeInsets.only(left: 2),
                  child: Text(
                    'Amount',
                    style: TextStyle(
                      color: _ink,
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                _amountField(),
                if (_error != null) ...[
                  const SizedBox(height: 8),
                  Text(
                    _error!,
                    style: const TextStyle(
                      color: _red,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
                const SizedBox(height: 14),
                _quickChips(),
                const SizedBox(height: 16),
                _addButton(),
                const SizedBox(height: 18),
                const _TestCard(),
                const SizedBox(height: 12),
                const _VerifyingCard(),
                const SizedBox(height: 14),
                const _InfoBar(
                  text: 'Your wallet balance increases only after a confirmed success.',
                  bg: _infoBg,
                  size: 11.5,
                  height: 48,
                  iconColor: _ink,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _amountField() => Container(
    height: 44,
    padding: const EdgeInsets.symmetric(horizontal: 14),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(10),
      border: Border.all(color: _border, width: 1.2),
      boxShadow: [
        BoxShadow(
          color: _navy.withValues(alpha: .05),
          blurRadius: 10,
          offset: const Offset(0, 3),
        ),
      ],
    ),
    child: Row(
      children: [
        const Text(
          '₹',
          style: TextStyle(
            color: _ink,
            fontSize: 19,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: TextField(
            controller: _amount,
            keyboardType: TextInputType.number,
            onChanged: (_) => setState(() => _error = null),
            inputFormatters: [_CommaFormatter()],
            style: const TextStyle(
              color: _ink,
              fontSize: 20,
              fontWeight: FontWeight.w800,
            ),
            decoration: const InputDecoration(
              border: InputBorder.none,
              isDense: true,
            ),
          ),
        ),
      ],
    ),
  );

  Widget _addButton() => GestureDetector(
    onTap: _submitAddMoney,
    child: Container(
      height: 50,
      decoration: BoxDecoration(
        color: _navy,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: _navy.withValues(alpha: .28),
            blurRadius: 12,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            _value > 0
                ? 'Add ₹${_CommaFormatter.format(_value.toString())}'
                : 'Add Money',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 15,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(width: 10),
          const Icon(Icons.arrow_forward_rounded, color: Colors.white, size: 20),
        ],
      ),
    ),
  );

  Widget _quickChips() => Row(
    children: [
      for (var i = 0; i < _quick.length; i++) ...[
        if (i > 0) const SizedBox(width: 7),
        Expanded(
          child: GestureDetector(
            onTap: () => _pick(_quick[i]),
            child: _Chip(
              label: '₹${_CommaFormatter.format(_quick[i].toString())}',
              selected: _value == _quick[i],
            ),
          ),
        ),
      ],
    ],
  );
}

// ── Pieces ──────────────────────────────────────────────────────
class _TopBar extends StatelessWidget {
  const _TopBar();

  @override
  Widget build(BuildContext context) => Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      GestureDetector(
        onTap: () => Navigator.maybePop(context),
        child: const Padding(
          padding: EdgeInsets.only(top: 3, right: 14),
          child: Icon(Icons.arrow_back_rounded, size: 22, color: _ink),
        ),
      ),
      const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Add Money',
            style: TextStyle(
              color: _ink,
              fontSize: 17,
              fontWeight: FontWeight.w800,
            ),
          ),
          SizedBox(height: 2),
          Text(
            'Add money to your PayWallet.',
            style: TextStyle(color: _grey, fontSize: 11),
          ),
        ],
      ),
    ],
  );
}

class _InfoBar extends StatelessWidget {
  final String text;
  final Color bg;
  final double size, height;
  final Color iconColor;
  const _InfoBar({
    required this.text,
    required this.bg,
    required this.size,
    required this.height,
    this.iconColor = _navy,
  });

  @override
  Widget build(BuildContext context) => Container(
    constraints: BoxConstraints(minHeight: height),
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
    decoration: BoxDecoration(
      color: bg,
      borderRadius: BorderRadius.circular(height > 40 ? 12 : 10),
      border: Border.all(color: const Color(0xFFE1E7F5), width: 1),
    ),
    child: Row(
      children: [
        Icon(Icons.info_outline_rounded, size: 17, color: iconColor),
        const SizedBox(width: 9),
        Expanded(
          child: Text(
            text,
            style: TextStyle(color: _ink, fontSize: size, height: 1.3),
          ),
        ),
      ],
    ),
  );
}

class _Chip extends StatelessWidget {
  final String label;
  final bool selected;
  const _Chip({required this.label, required this.selected});

  @override
  Widget build(BuildContext context) => Container(
    height: 32,
    alignment: Alignment.center,
    decoration: BoxDecoration(
      color: selected ? _navy : Colors.white,
      borderRadius: BorderRadius.circular(16),
      border: Border.all(color: selected ? _navy : _border, width: 1.2),
      boxShadow: [
        BoxShadow(
          color: selected
              ? _navy.withValues(alpha: .3)
              : _navy.withValues(alpha: .05),
          blurRadius: selected ? 8 : 6,
          offset: const Offset(0, 2),
        ),
      ],
    ),
    child: Text(
      label,
      style: TextStyle(
        color: selected ? Colors.white : _ink,
        fontSize: 11.5,
        fontWeight: FontWeight.w700,
      ),
    ),
  );
}

class _TestCard extends StatelessWidget {
  const _TestCard();

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(12),
    decoration: BoxDecoration(
      color: _testBg,
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: const Color(0xFFD3E0F8), width: 1),
    ),
    child: Row(
      children: [
        Container(
          width: 34,
          height: 34,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(9),
            boxShadow: [
              BoxShadow(
                color: _navy.withValues(alpha: .1),
                blurRadius: 6,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: const Icon(Icons.science_outlined, size: 20, color: _navy),
        ),
        const SizedBox(width: 12),
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Test payment',
                style: TextStyle(
                  color: _ink,
                  fontSize: 13,
                  fontWeight: FontWeight.w800,
                ),
              ),
              SizedBox(height: 2),
              Text(
                'This is a test payment. No real money is charged.',
                style: TextStyle(color: _slate, fontSize: 11, height: 1.25),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

class _VerifyingCard extends StatelessWidget {
  const _VerifyingCard();

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.fromLTRB(8, 14, 8, 8),
    decoration: BoxDecoration(
      color: const Color(0xFFF8F9FD),
      borderRadius: BorderRadius.circular(14),
      border: Border.all(color: const Color(0xFFE6E9F3), width: 1),
      boxShadow: [
        BoxShadow(
          color: _navy.withValues(alpha: .05),
          blurRadius: 12,
          offset: const Offset(0, 4),
        ),
      ],
    ),
    child: Column(
      children: [
        const SizedBox(
          width: 26,
          height: 26,
          child: CircularProgressIndicator(
            strokeWidth: 2.6,
            color: Color(0xFF3A55A8),
            backgroundColor: Color(0xFFD9E0F3),
          ),
        ),
        const SizedBox(height: 12),
        const Text(
          'Verifying payment...',
          style: TextStyle(
            color: _ink,
            fontSize: 13.5,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 6),
        const Text(
          'Please wait while we confirm your payment.',
          style: TextStyle(color: _slate, fontSize: 10.5),
        ),
        const SizedBox(height: 12),
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: const Color(0xFFE3E7F1), width: 1),
          ),
          child: const Column(
            children: [
              _StatusRow(
                Icons.check_circle_rounded,
                'Success',
                _green,
                _greenBg,
                'Money added to your wallet.',
              ),
              _StatusRow(
                Icons.cancel_rounded,
                'Failed',
                _red,
                _redBg,
                '· Payment couldn’t be completed.',
              ),
              _StatusRow(
                Icons.cancel_outlined,
                'Cancelled',
                _slate,
                _slateBg,
                'You cancelled the payment.',
                last: true,
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

class _StatusRow extends StatelessWidget {
  final IconData icon;
  final String label, text;
  final Color fg, bg;
  final bool last;
  const _StatusRow(
    this.icon,
    this.label,
    this.fg,
    this.bg,
    this.text, {
    this.last = false,
  });

  @override
  Widget build(BuildContext context) => Container(
    height: 36,
    padding: const EdgeInsets.symmetric(horizontal: 6),
    decoration: BoxDecoration(
      border: last
          ? null
          : const Border(
              bottom: BorderSide(color: Color(0xFFE6E9F3), width: 1),
            ),
    ),
    child: Row(
      children: [
        Container(
          constraints: const BoxConstraints(minWidth: 84),
          height: 26,
          padding: const EdgeInsets.symmetric(horizontal: 6),
          decoration: BoxDecoration(
            color: bg,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 17, color: fg),
              const SizedBox(width: 6),
              Text(
                label,
                style: TextStyle(
                  color: fg == _slate ? _ink : fg,
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            text,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(color: _slate, fontSize: 10.5),
          ),
        ),
      ],
    ),
  );
}

// ── Amount formatter: 10000 → 10,000 (max 5 digits) ─────────────
class _CommaFormatter extends TextInputFormatter {
  static String format(String digits) {
    final b = StringBuffer();
    for (var i = 0; i < digits.length; i++) {
      if (i > 0 && (digits.length - i) % 3 == 0) b.write(',');
      b.write(digits[i]);
    }
    return b.toString();
  }

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue old,
    TextEditingValue now,
  ) {
    var d = now.text.replaceAll(RegExp(r'\D'), '');
    if (d.length > 5) d = d.substring(0, 5);
    final t = format(d);
    return TextEditingValue(
      text: t,
      selection: TextSelection.collapsed(offset: t.length),
    );
  }
}
