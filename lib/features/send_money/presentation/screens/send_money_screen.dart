import 'package:flutter/material.dart';
import 'package:paywallet_app/app/routes/route_names.dart';

/// Design tokens sampled from the mockup.
class _C {
  static const navy = Color(0xFF0F1B4C);
  static const subtitle = Color(0xFF3B4F8C);
  static const border = Color(0xFFD6E0F2);
  static const fieldBg = Color(0xFFFAFBFF);

  static const btnTop = Color(0xFF1F3A73);
  static const btnBottom = Color(0xFF122A5E);
}

class SendMoneyScreen extends StatelessWidget {
  const SendMoneyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          const Positioned.fill(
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
                  const SizedBox(height: 22),
                  _sendButton(context),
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
                const Icon(
                  Icons.keyboard_arrow_down_rounded,
                  size: 20,
                  color: _C.navy,
                ),
                const SizedBox(width: 8),
                Container(width: 1, height: 46, color: _C.border),
                const SizedBox(width: 12),
                const Expanded(
                  child: Text(
                    '91234 56780',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w600,
                      color: _C.navy,
                      letterSpacing: 0.2,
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
          child: const Icon(
            Icons.person_outline_rounded,
            size: 24,
            color: _C.navy,
          ),
        ),
      ],
    );
  }

  Widget _amountField() {
    return Container(
      height: 52,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: _fieldDecoration(),
      child: const Row(
        children: [
          Text(
            '₹',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w600,
              color: _C.navy,
            ),
          ),
          SizedBox(width: 14),
          Text(
            '500',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: _C.navy,
            ),
          ),
        ],
      ),
    );
  }

  Widget _sendButton(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.of(context).pushNamed(RouteNames.enterMpin),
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
