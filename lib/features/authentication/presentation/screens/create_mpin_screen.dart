import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:paywallet_app/app/di/injection.dart';
import 'package:paywallet_app/app/routes/route_names.dart';

/// Design tokens sampled from the mockup.
class _C {
  static const navyDark = Color(0xFF13265A);
  static const navyMid = Color(0xFF2A4A8C);
  static const navy = Color(0xFF0F1B4C);
  static const border = Color(0xFFE3EAF7);
  static const boxBorder = Color(0xFFDDE5F4);
  static const shadow = Color(0x141F3A73);
  static const infoBg = Color(0xFFEAF1FC);
  static const infoBorder = Color(0xFFDCE7F8);
  static const iconCircle = Color(0xFFE6EEFC);
  static const blue = Color(0xFF2F62E8);
  static const btnTop = Color(0xFF1F3670);
  static const btnBottom = Color(0xFF14275A);
  static const errText = Color(0xFFB3202A);
}

class SetMpinScreen extends StatefulWidget {
  const SetMpinScreen({
    super.key,
    this.initialPin = '1234',
    this.onCreate,
  });

  /// Pre-filled so the screen matches the mockup (all dots filled).
  /// Pass '' for an empty form.
  final String initialPin;
  final void Function(String pin, bool biometric)? onCreate;

  @override
  State<SetMpinScreen> createState() => _SetMpinScreenState();
}

class _SetMpinScreenState extends State<SetMpinScreen> {
  late final _enterCtrl = TextEditingController(text: widget.initialPin);
  late final _confirmCtrl = TextEditingController(text: widget.initialPin);
  bool _biometric = true;
  String? _error;

  @override
  void dispose() {
    _enterCtrl.dispose();
    _confirmCtrl.dispose();
    super.dispose();
  }

  void _create() {
    final pin = _enterCtrl.text;
    final confirm = _confirmCtrl.text;
    if (pin.length != 4 || confirm.length != 4) {
      setState(() => _error = 'Please enter and confirm a 4-digit MPIN.');
      return;
    }
    if (pin != confirm) {
      setState(() => _error = 'MPINs do not match. Please try again.');
      return;
    }

    setState(() => _error = null);
    Injection.currentMpin = pin;
    Injection.authRepository.createMpin(pin);

    if (widget.onCreate != null) {
      widget.onCreate!(pin, _biometric);
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('MPIN created successfully'),
        backgroundColor: _C.navy,
      ),
    );
    Navigator.of(
      context,
    ).pushNamedAndRemoveUntil(RouteNames.home, (_) => false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      resizeToAvoidBottomInset: true,
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            stops: [0.0, 0.3, 0.6, 1.0],
            colors: [
              _C.navyDark,
              _C.navyMid,
              Color(0xFFDDE7F8),
              Color(0xFFF3F6FD),
            ],
          ),
        ),
        child: SafeArea(
          bottom: false,
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Row(
                        children: [
                          _PLogo(width: 20, height: 22),
                          SizedBox(width: 10),
                          Text(
                            'PayWallet',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 22),
                      const Text(
                        'Set your MPIN',
                        style: TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                          height: 1.15,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Create a 4-digit MPIN to keep your wallet\nsecure.',
                        style: TextStyle(
                          fontSize: 14,
                          height: 1.3,
                          fontWeight: FontWeight.w400,
                          color: Colors.white.withValues(alpha: 0.88),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 22),
              Expanded(
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 12),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(26),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Color(0x1A0F1B4C),
                        blurRadius: 24,
                        offset: Offset(0, -4),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      Expanded(
                        child: SingleChildScrollView(
                          padding: const EdgeInsets.fromLTRB(22, 22, 22, 0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _label('Enter MPIN'),
                              const SizedBox(height: 10),
                              _PinRow(
                                controller: _enterCtrl,
                                onChanged: () {
                                  if (_error != null) {
                                    setState(() => _error = null);
                                  }
                                },
                              ),
                              const SizedBox(height: 22),
                              _label('Confirm MPIN'),
                              const SizedBox(height: 10),
                              _PinRow(
                                controller: _confirmCtrl,
                                onChanged: () {
                                  if (_error != null) {
                                    setState(() => _error = null);
                                  }
                                },
                              ),
                              if (_error != null) ...[
                                const SizedBox(height: 12),
                                Text(
                                  _error!,
                                  style: const TextStyle(
                                    color: _C.errText,
                                    fontSize: 12.5,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                              const SizedBox(height: 22),
                              _biometricTile(),
                              const SizedBox(height: 16),
                              _infoBanner(),
                              const SizedBox(height: 16),
                            ],
                          ),
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.fromLTRB(
                          22,
                          4,
                          22,
                          MediaQuery.of(context).padding.bottom + 18,
                        ),
                        child: _createButton(),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _label(String t) => Text(
    t,
    style: const TextStyle(
      fontSize: 14,
      fontWeight: FontWeight.w600,
      color: _C.navy,
    ),
  );

  Widget _biometricTile() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: _C.border, width: 1),
        boxShadow: const [
          BoxShadow(color: _C.shadow, blurRadius: 14, offset: Offset(0, 4)),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: const BoxDecoration(
              color: _C.iconCircle,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.fingerprint_rounded,
              size: 28,
              color: Color(0xFF2B4A9C),
            ),
          ),
          const SizedBox(width: 14),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Biometric unlock (optional)',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: _C.navy,
                  ),
                ),
                SizedBox(height: 3),
                Text(
                  'Use your fingerprint or face to unlock\nPayWallet.',
                  style: TextStyle(
                    fontSize: 11.5,
                    height: 1.3,
                    fontWeight: FontWeight.w400,
                    color: _C.navy,
                  ),
                ),
              ],
            ),
          ),
          Transform.scale(
            scale: 0.95,
            child: CupertinoSwitch(
              value: _biometric,
              activeTrackColor: _C.blue,
              onChanged: (v) => setState(() => _biometric = v),
            ),
          ),
        ],
      ),
    );
  }

  Widget _infoBanner() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      decoration: BoxDecoration(
        color: _C.infoBg,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: _C.infoBorder, width: 1),
      ),
      child: const Row(
        children: [
          Icon(Icons.info_outline_rounded, size: 22, color: _C.navy),
          SizedBox(width: 12),
          Expanded(
            child: Text(
              'We’ll ask for your MPIN again when you\nreturn to the app.',
              style: TextStyle(
                fontSize: 13,
                height: 1.3,
                fontWeight: FontWeight.w400,
                color: _C.navy,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _createButton() {
    return GestureDetector(
      onTap: _create,
      child: Container(
        height: 52,
        alignment: Alignment.center,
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
        child: const Text(
          'Create MPIN',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}

/// Four rounded boxes backed by an invisible TextField.
class _PinRow extends StatelessWidget {
  const _PinRow({required this.controller, this.onChanged});
  final TextEditingController controller;
  final VoidCallback? onChanged;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 48,
      child: Stack(
        children: [
          ListenableBuilder(
            listenable: controller,
            builder: (_, _) {
              final len = controller.text.length;
              return Row(
                children: List.generate(4, (i) {
                  return Padding(
                    padding: EdgeInsets.only(left: i == 0 ? 0 : 10),
                    child: Container(
                      width: 48,
                      height: 48,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: _C.boxBorder, width: 1),
                        boxShadow: const [
                          BoxShadow(
                            color: _C.shadow,
                            blurRadius: 10,
                            offset: Offset(0, 3),
                          ),
                        ],
                      ),
                      child: i < len
                          ? Container(
                              width: 9,
                              height: 9,
                              decoration: const BoxDecoration(
                                color: _C.navy,
                                shape: BoxShape.circle,
                              ),
                            )
                          : null,
                    ),
                  );
                }),
              );
            },
          ),
          Positioned.fill(
            child: Opacity(
              opacity: 0,
              child: TextField(
                controller: controller,
                keyboardType: TextInputType.number,
                maxLength: 4,
                onChanged: (_) => onChanged?.call(),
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

/// White "P" brand mark drawn in code.
class _PLogo extends StatelessWidget {
  const _PLogo({required this.width, required this.height});
  final double width, height;

  @override
  Widget build(BuildContext context) =>
      CustomPaint(size: Size(width, height), painter: _PLogoPainter());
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
    canvas.drawPath(p, Paint()..color = Colors.white);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
