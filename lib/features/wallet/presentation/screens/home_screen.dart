import 'package:flutter/material.dart';
import 'package:paywallet_app/app/routes/route_names.dart';
import 'package:paywallet_app/core/widgets/custom_primary_appbar.dart';

const _lime = Color(0xFFC1F25A);
const _indigo = Color(0xFF3D22E0);
const _grey = Color(0xFF9B9B9B);
const _greenTxt = Color(0xFF2E6B45);
const _greenBg = Color(0xFFE3F1E7);
const _amberTxt = Color(0xFF7A5200);
const _amberBg = Color(0xFFFCEBC4);

enum _Kind { received, sent, added }

class HomeScreen extends StatelessWidget {
  final VoidCallback? onVerifyTap;
  const HomeScreen({super.key, this.onVerifyTap});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: const CustomPrimaryAppbar(),
      body: Column(
        children: [
          const SizedBox(height: 20),
          const _SandboxChip(),
          const SizedBox(height: 8),
          const Text(
            'Wallet Balance',
            style: TextStyle(color: _grey, fontSize: 13),
          ),
          const SizedBox(height: 10),
          const _Balance(),
          const SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                Expanded(
                  child: _ActionBtn(
                    text: 'Send Money',
                    icon: Icons.north_east_rounded,
                    bg: _lime,
                    fg: Colors.black,
                    onTap: () =>
                        Navigator.of(context).pushNamed(RouteNames.sendMoney),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _ActionBtn(
                    text: 'Add Money',
                    icon: Icons.add_rounded,
                    bg: _indigo,
                    fg: Colors.white,
                    onTap: () =>
                        Navigator.of(context).pushNamed(RouteNames.addMoney),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 22),
          _VerifyBanner(onTap: onVerifyTap),
          Expanded(
            child: _ActivitySheet(
              onViewAll: () =>
                  Navigator.of(context).pushNamed(RouteNames.transactions),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Top section ─────────────────────────────────────────────────
class _SandboxChip extends StatelessWidget {
  const _SandboxChip();

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
    decoration: BoxDecoration(
      color: const Color(0xFF1E1E1E),
      borderRadius: BorderRadius.circular(20),
    ),
    child: const Text(
      'Sandbox, no real money',
      style: TextStyle(color: Color(0xFFBDBDBD), fontSize: 11),
    ),
  );
}

class _Balance extends StatelessWidget {
  const _Balance();

  @override
  Widget build(BuildContext context) => const Padding(
    padding: EdgeInsets.symmetric(horizontal: 16),
    child: FittedBox(
      fit: BoxFit.scaleDown,
      child: Text(
        '₹12,500.00',
        style: TextStyle(
          color: Colors.white,
          fontSize: 54,
          height: 1.1,
          fontWeight: FontWeight.w400,
          letterSpacing: -2.5,
        ),
      ),
    ),
  );
}

class _ActionBtn extends StatelessWidget {
  final String text;
  final IconData icon;
  final Color bg, fg;
  final VoidCallback? onTap;
  const _ActionBtn({
    required this.text,
    required this.icon,
    required this.bg,
    required this.fg,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: onTap,
    child: Container(
      height: 52,
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(26),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            text,
            style: TextStyle(
              color: fg,
              fontSize: 15,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(width: 10),
          Icon(icon, size: 18, color: fg),
        ],
      ),
    ),
  );
}

class _VerifyBanner extends StatelessWidget {
  final VoidCallback? onTap;
  const _VerifyBanner({this.onTap});

  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: onTap,
    child: Container(
      height: 74,

      padding: const EdgeInsets.fromLTRB(14, 0, 16, 0),
      decoration: const BoxDecoration(
        color: Color(0xFF1E1E1E),
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: const BoxDecoration(
              color: _lime,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.schedule_rounded,
              size: 20,
              color: Colors.black,
            ),
          ),
          const SizedBox(width: 14),
          const Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '1 transfer being verified',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(height: 3),
                Text(
                  'Still checking',
                  style: TextStyle(color: _grey, fontSize: 11.5),
                ),
              ],
            ),
          ),
          const Icon(
            Icons.chevron_right_rounded,
            size: 22,
            color: Colors.white,
          ),
        ],
      ),
    ),
  );
}

// ── Activity sheet ──────────────────────────────────────────────
class _ActivitySheet extends StatelessWidget {
  final VoidCallback? onViewAll;
  const _ActivitySheet({this.onViewAll});

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 18),
    decoration: const BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
    ),
    child: Column(
      children: [
        const SizedBox(height: 14),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Text(
              'Activity',
              style: TextStyle(
                color: Color(0xFF111111),
                fontSize: 26,
                fontWeight: FontWeight.w500,
              ),
            ),
            GestureDetector(
              onTap: onViewAll,
              child: const Row(
                children: [
                  Text(
                    'View all',
                    style: TextStyle(
                      color: _indigo,
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  SizedBox(width: 4),
                  Icon(Icons.chevron_right_rounded, size: 18, color: _indigo),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        Expanded(
          child: ListView(
            padding: EdgeInsets.zero,
            children: const [
              _TxRow(
                _Kind.received,
                'Received from +91 91234 56780',
                '28 Jan, 10:24 AM',
                '+ ₹1,000',
                'Success',
              ),
              _TxRow(
                _Kind.sent,
                'Sent to +91 99887 66554',
                '28 Jan, 09:10 AM',
                '− ₹500',
                'Pending',
              ),
              _TxRow(
                _Kind.added,
                'Money added',
                '27 Jan, 07:32 PM',
                '+ ₹2,000',
                'Success',
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

class _TxRow extends StatelessWidget {
  final _Kind kind;
  final String title, date, amount, status;
  const _TxRow(this.kind, this.title, this.date, this.amount, this.status);

  @override
  Widget build(BuildContext context) {
    final (bg, fg, icon) = switch (kind) {
      _Kind.received => (_indigo, Colors.white, Icons.arrow_downward_rounded),
      _Kind.sent => (_lime, Colors.black, Icons.arrow_upward_rounded),
      _Kind.added => (Colors.black, Colors.white, Icons.add_rounded),
    };
    final pending = status == 'Pending';
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14),
      decoration: const BoxDecoration(
        border: Border(top: BorderSide(color: Color(0xFFE8E8E8), width: 1)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(color: bg, shape: BoxShape.circle),
            child: Icon(icon, size: 18, color: fg),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Color(0xFF111111),
                    fontSize: 13,
                    height: 1.2,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  date,
                  style: const TextStyle(
                    color: Color(0xFF7A7A7A),
                    fontSize: 11.5,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                amount,
                style: TextStyle(
                  color: kind == _Kind.sent
                      ? const Color(0xFF111111)
                      : _greenTxt,
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 6),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: pending ? _amberBg : _greenBg,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Text(
                  status,
                  style: TextStyle(
                    color: pending ? _amberTxt : _greenTxt,
                    fontSize: 11,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
