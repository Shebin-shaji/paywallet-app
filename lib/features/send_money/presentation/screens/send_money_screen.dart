import 'package:flutter/material.dart';
import 'package:paywallet_app/app/di/injection.dart';
import 'package:paywallet_app/features/authentication/presentation/screens/enter_mpin_screen.dart';

/// Design tokens sampled from the mockup.
class _C {
  static const navy = Color(0xFF0F1B4C);
  static const subtitle = Color(0xFF3B4F8C);
  static const border = Color(0xFFD6E0F2);
  static const fieldBg = Color(0xFFFAFBFF);

  static const redBg = Color(0xFFFDE3E5);
  static const redTitle = Color(0xFFB3202A);
  static const redIconBg = Color(0xFFFBD3D6);

  static const amberBg = Color(0xFFFEEFD3);
  static const amberTitle = Color(0xFF7A3A0A);
  static const amberIcon = Color(0xFFE8961A);
  static const amberIconBg = Color(0xFFFBDDA6);

  static const btnTop = Color(0xFF1F3A73);
  static const btnBottom = Color(0xFF122A5E);
}

class SendMoneyScreen extends StatefulWidget {
  const SendMoneyScreen({
    super.key,
    this.availableBalance = 12500.0,
    this.ownPhoneNumber = '9876543210',
  });

  final double availableBalance;
  final String ownPhoneNumber;

  @override
  State<SendMoneyScreen> createState() => _SendMoneyScreenState();
}

class _SendMoneyScreenState extends State<SendMoneyScreen> {
  final _phoneCtrl = TextEditingController(text: '91234 56780');
  final _amountCtrl = TextEditingController(text: '500');
  bool _submitted = false;

  String get _phoneDigits => _phoneCtrl.text.replaceAll(RegExp(r'\D'), '');

  int get _amountValue =>
      int.tryParse(_amountCtrl.text.replaceAll(',', '').trim()) ?? 0;

  bool get _isSelfTransfer => _phoneDigits == widget.ownPhoneNumber;

  bool get _isUnregistered =>
      _phoneDigits == '0000000000' || (_submitted && _phoneDigits.length != 10);

  bool get _isInsufficientBalance => _amountValue > widget.availableBalance;

  bool get _isInvalidAmount => _submitted && _amountValue <= 0;

  @override
  void dispose() {
    _phoneCtrl.dispose();
    _amountCtrl.dispose();
    super.dispose();
  }

  Future<void> _submitSendMoney() async {
    setState(() => _submitted = true);
    if (_isSelfTransfer ||
        _phoneDigits.length != 10 ||
        _phoneDigits == '0000000000' ||
        _amountValue <= 0 ||
        _isInsufficientBalance) {
      return;
    }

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
      Navigator.of(context).pop<Map<String, dynamic>>(<String, dynamic>{
        'recipient': '+91 ${_phoneCtrl.text.trim()}',
        'amount': _amountValue,
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          // Background gradient
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Color(0xFFFFFFFF), Color(0xFFF7F9FF)],
                ),
              ),
            ),
          ),
          // Decorative bottom-right circle
          Positioned(
            right: -90,
            bottom: -120,
            child: Container(
              width: 320,
              height: 320,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Color(0xFFE9EFFD),
              ),
            ),
          ),
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _header(context),
                  const SizedBox(height: 18),
                  _label('Recipient phone number'),
                  const SizedBox(height: 8),
                  _phoneRow(),
                  const SizedBox(height: 16),
                  _label('Amount'),
                  const SizedBox(height: 8),
                  _amountField(),
                  const SizedBox(height: 16),
                  if (_isUnregistered) ...[
                    const _AlertCard(
                      bg: _C.redBg,
                      iconBg: _C.redIconBg,
                      iconColor: _C.redTitle,
                      titleColor: _C.redTitle,
                      icon: Icons.person_off_outlined,
                      title: 'Unregistered number',
                      message: 'This number isn’t on PayWallet.',
                    ),
                    const SizedBox(height: 10),
                  ],
                  if (_isInsufficientBalance) ...[
                    _AlertCard(
                      bg: _C.amberBg,
                      iconBg: _C.amberIconBg,
                      iconColor: _C.amberIcon,
                      titleColor: _C.amberTitle,
                      icon: Icons.warning_amber_rounded,
                      title: 'Insufficient balance',
                      message:
                          'Your balance is ₹${widget.availableBalance.toStringAsFixed(0)}. Add money to continue.',
                    ),
                    const SizedBox(height: 10),
                  ],
                  if (_isSelfTransfer) ...[
                    const _AlertCard(
                      bg: _C.redBg,
                      iconBg: _C.redIconBg,
                      iconColor: _C.redTitle,
                      titleColor: _C.redTitle,
                      icon: Icons.person_outline_rounded,
                      title: 'Can’t send to yourself',
                      message: 'You can’t send money to your own number.',
                    ),
                    const SizedBox(height: 10),
                  ],
                  if (_isInvalidAmount) ...[
                    const _AlertCard(
                      bg: _C.amberBg,
                      iconBg: _C.amberIconBg,
                      iconColor: _C.amberIcon,
                      titleColor: _C.amberTitle,
                      icon: Icons.warning_amber_rounded,
                      title: 'Invalid amount',
                      message: 'Enter an amount greater than ₹0.',
                    ),
                    const SizedBox(height: 10),
                  ],
                  const SizedBox(height: 6),
                  _sendButton(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _header(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GestureDetector(
          onTap: () => Navigator.maybePop(context),
          behavior: HitTestBehavior.opaque,
          child: const Padding(
            padding: EdgeInsets.only(top: 4, right: 14),
            child: Icon(Icons.arrow_back_rounded, color: _C.navy, size: 24),
          ),
        ),
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Send Money',
                style: TextStyle(
                  fontSize: 21,
                  fontWeight: FontWeight.w700,
                  color: _C.navy,
                  height: 1.2,
                ),
              ),
              SizedBox(height: 3),
              Text(
                'Send money instantly to a PayWallet user.',
                style: TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w400,
                  color: _C.subtitle,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _label(String t) => Text(
        t,
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w700,
          color: _C.navy,
        ),
      );

  BoxDecoration _fieldDecoration() => BoxDecoration(
        color: _C.fieldBg,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: _C.border, width: 1),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0F1F3A73),
            blurRadius: 10,
            offset: Offset(0, 3),
          ),
        ],
      );

  Widget _phoneRow() {
    return Row(
      children: [
        Expanded(
          child: Container(
            height: 46,
            decoration: _fieldDecoration(),
            child: Row(
              children: [
                const SizedBox(width: 12),
                const _IndiaFlag(),
                const SizedBox(width: 10),
                const Text(
                  '+91',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                    color: _C.navy,
                  ),
                ),
                const SizedBox(width: 2),
                const Icon(Icons.keyboard_arrow_down_rounded,
                    size: 20, color: _C.navy),
                const SizedBox(width: 8),
                Container(width: 1, height: 46, color: _C.border),
                const SizedBox(width: 12),
                Expanded(
                  child: TextField(
                    controller: _phoneCtrl,
                    keyboardType: TextInputType.phone,
                    onChanged: (_) => setState(() {}),
                    cursorColor: _C.navy,
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w600,
                      color: _C.navy,
                      letterSpacing: 0.2,
                    ),
                    decoration: const InputDecoration(
                      isCollapsed: true,
                      border: InputBorder.none,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(width: 10),
        Container(
          width: 46,
          height: 46,
          decoration: _fieldDecoration(),
          child: const Icon(Icons.person_outline_rounded,
              size: 24, color: _C.navy),
        ),
      ],
    );
  }

  Widget _amountField() {
    return Container(
      height: 52,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: _fieldDecoration(),
      child: Row(
        children: [
          const Text(
            '₹',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w600,
              color: _C.navy,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: TextField(
              controller: _amountCtrl,
              keyboardType: TextInputType.number,
              onChanged: (_) => setState(() {}),
              cursorColor: _C.navy,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: _C.navy,
              ),
              decoration: const InputDecoration(
                isCollapsed: true,
                border: InputBorder.none,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _sendButton() {
    return GestureDetector(
      onTap: _submitSendMoney,
      child: Container(
        height: 54,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          gradient: const LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [_C.btnTop, _C.btnBottom],
          ),
          boxShadow: const [
            BoxShadow(
              color: Color(0x401F3A73),
              blurRadius: 14,
              offset: Offset(0, 6),
            ),
          ],
        ),
        child: const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Send Money',
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
            SizedBox(width: 12),
            Icon(Icons.arrow_forward_rounded, color: Colors.white, size: 22),
          ],
        ),
      ),
    );
  }
}

class _AlertCard extends StatelessWidget {
  const _AlertCard({
    required this.bg,
    required this.iconBg,
    required this.iconColor,
    required this.titleColor,
    required this.icon,
    required this.title,
    required this.message,
  });

  final Color bg, iconBg, iconColor, titleColor;
  final IconData icon;
  final String title, message;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 62,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(14),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0D000000),
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: iconBg.withValues(alpha: 0.75),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, size: 22, color: iconColor),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: titleColor,
                    height: 1.2,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  message,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w400,
                    color: _C.navy,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _IndiaFlag extends StatelessWidget {
  const _IndiaFlag();

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(3),
      child: SizedBox(
        width: 28,
        height: 20,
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
              width: 7,
              height: 7,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: const Color(0xFF000080), width: 1),
              ),
            ),
          ],
        ),
      ),
    );
  }
}