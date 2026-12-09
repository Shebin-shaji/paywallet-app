import 'package:flutter/material.dart';

/// Design tokens sampled from the mockup.
class _C {
  static const navy = Color(0xFF0F1B4C);
  static const border = Color(0xFFE6ECF8);
  static const circle = Color(0xFFE4EBFB);
  static const backspaceBg = Color(0xFFE8EEFC);
  static const shadow = Color(0x141F3A73);
}

class EnterMpinScreen extends StatelessWidget {
  const EnterMpinScreen({super.key});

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
          // Decorative circles
          Positioned(left: -150, top: -120, child: _circle(300)),
          Positioned(right: -100, bottom: -130, child: _circle(300)),
          SafeArea(
            child: Column(
              children: [
                Align(
                  alignment: Alignment.centerLeft,
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(20, 12, 0, 0),
                    child: GestureDetector(
                      onTap: () => Navigator.maybePop(context),
                      behavior: HitTestBehavior.opaque,
                      child: const Icon(
                        Icons.arrow_back_rounded,
                        color: _C.navy,
                        size: 24,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                const _PLogo(width: 56, height: 62),
                const SizedBox(height: 14),
                const Text(
                  'Enter MPIN',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                    color: _C.navy,
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  'Enter your 4-digit MPIN to continue.',
                  style: TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w400,
                    color: _C.navy,
                  ),
                ),
                const SizedBox(height: 18),
                _pinBoxes(),
                const SizedBox(height: 18),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 40),
                  child: Text(
                    'After 3 wrong tries, the app will be locked\nfor 30 seconds.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 12.5,
                      height: 1.3,
                      fontWeight: FontWeight.w400,
                      color: _C.navy,
                    ),
                  ),
                ),
                const SizedBox(height: 18),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 30),
                  child: _keypad(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _circle(double size) => Container(
    width: size,
    height: size,
    decoration: const BoxDecoration(shape: BoxShape.circle, color: _C.circle),
  );

  Widget _pinBoxes() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(4, (i) {
        return Padding(
          padding: EdgeInsets.only(left: i == 0 ? 0 : 15),
          child: Container(
            width: 58,
            height: 58,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: _C.border, width: 1),
              boxShadow: const [
                BoxShadow(
                  color: _C.shadow,
                  blurRadius: 14,
                  offset: Offset(0, 5),
                ),
              ],
            ),
            child: Container(
              width: 11,
              height: 11,
              decoration: const BoxDecoration(
                color: _C.navy,
                shape: BoxShape.circle,
              ),
            ),
          ),
        );
      }),
    );
  }

  Widget _keypad() {
    Widget row(List<Widget> c) => Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          for (var i = 0; i < c.length; i++) ...[
            if (i != 0) const SizedBox(width: 16),
            Expanded(child: c[i]),
          ],
        ],
      ),
    );

    Widget digit(String d) => _Key(label: d);

    return Column(
      children: [
        row([digit('1'), digit('2'), digit('3')]),
        row([digit('4'), digit('5'), digit('6')]),
        row([digit('7'), digit('8'), digit('9')]),
        row([
          const SizedBox(height: 49),
          digit('0'),
          const _Key(
            icon: Icons.backspace_outlined,
            filled: true,
          ),
        ]),
      ],
    );
  }
}

class _Key extends StatelessWidget {
  const _Key({this.label, this.icon, this.filled = false});

  final String? label;
  final IconData? icon;
  final bool filled;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 49,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: filled ? _C.backspaceBg : Colors.white,
        borderRadius: BorderRadius.circular(13),
        border: filled ? null : Border.all(color: _C.border, width: 1),
        boxShadow: filled
            ? null
            : const [
                BoxShadow(
                  color: _C.shadow,
                  blurRadius: 12,
                  offset: Offset(0, 4),
                ),
              ],
      ),
      child: label != null
          ? Text(
              label!,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w600,
                color: _C.navy,
              ),
            )
          : Icon(icon, size: 22, color: _C.navy),
    );
  }
}

/// "P" brand mark drawn in code (blue gradient with a rounded bowl).
class _PLogo extends StatelessWidget {
  const _PLogo({required this.width, required this.height});
  final double width, height;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: Color(0x261F3A73),
            blurRadius: 14,
            offset: Offset(0, 6),
          ),
        ],
      ),
      child: CustomPaint(size: Size(width, height), painter: _PLogoPainter()),
    );
  }
}

class _PLogoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size s) {
    final w = s.width, h = s.height;

    final stem = Path()
      ..addRRect(
        RRect.fromLTRBAndCorners(
          0,
          0,
          w * 0.40,
          h,
          topLeft: Radius.circular(w * 0.16),
          bottomLeft: Radius.circular(w * 0.16),
          bottomRight: Radius.circular(w * 0.16),
        ),
      );
    final bowl = Path()
      ..addRRect(
        RRect.fromLTRBAndCorners(
          0,
          0,
          w,
          h * 0.74,
          topLeft: Radius.circular(w * 0.2),
          topRight: Radius.circular(w * 0.42),
          bottomRight: Radius.circular(w * 0.42),
          bottomLeft: Radius.circular(w * 0.2),
        ),
      );
    final hole = Path()
      ..addRRect(
        RRect.fromLTRBR(
          w * 0.40,
          h * 0.20,
          w * 0.70,
          h * 0.54,
          Radius.circular(w * 0.15),
        ),
      );

    var p = Path.combine(PathOperation.union, stem, bowl);
    p = Path.combine(PathOperation.difference, p, hole);

    final paint = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [Color(0xFF4A7BEA), Color(0xFF1B3A9E)],
      ).createShader(Offset.zero & s);
    canvas.drawPath(p, paint);

    // Darker stem for depth, as in the mockup.
    canvas.drawPath(
      stem,
      Paint()..color = const Color(0xFF1B3A9E).withValues(alpha: 0.35),
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
