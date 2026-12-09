import 'package:flutter/material.dart';
import 'package:paywallet_app/app/routes/route_names.dart';

// ── Design tokens ───────────────────────────────────────────────
const _navy = Color(0xFF1B2A5E);
const _ink = Color(0xFF0F1B3D);
const _grey = Color(0xFF6B7280);
const _blue = Color(0xFF2557D6);
const _green = Color(0xFF1E8E4E);
const _greenBg = Color(0xFFDDF3E4);
const _red = Color(0xFFD64545);
const _redBg = Color(0xFFFCE3E3);
const _amberBg = Color(0xFFFBF0BE);
const _amberTxt = Color(0xFF7A5B00);

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [_navy, _navy, Color(0xFFE9EEFA), Colors.white],
            stops: [0, .26, .42, .6],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
            child: Stack(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const _TopBar(),
                    const SizedBox(height: 14),
                    const _Greeting(),
                    const SizedBox(height: 12),
                    _WalletCard(
                      onAddMoney: () =>
                          Navigator.of(context).pushNamed(RouteNames.addMoney),
                      onSendMoney: () =>
                          Navigator.of(context).pushNamed(RouteNames.sendMoney),
                    ),
                    const SizedBox(height: 14),
                    _VerifyBanner(
                      onTap: () => Navigator.of(
                        context,
                      ).pushNamed(RouteNames.transactions),
                    ),
                    const SizedBox(height: 20),
                    _TxHeader(
                      onViewAll: () => Navigator.of(
                        context,
                      ).pushNamed(RouteNames.transactions),
                    ),
                    const SizedBox(height: 4),
                    const _TxRow(
                      up: false,
                      title: 'Received from +91 91234 56780',
                      date: '28 Jan, 10:24 AM',
                      amount: '+ ₹1,000',
                      status: 'Success',
                    ),
                    const _TxRow(
                      up: true,
                      title: 'Sent to +91 99887 66554',
                      date: '28 Jan, 09:10 AM',
                      amount: '- ₹500',
                      status: 'Pending',
                    ),
                    const _TxRow(
                      up: false,
                      title: 'Money added',
                      date: '27 Jan, 07:32 PM',
                      amount: '+ ₹2,000',
                      status: 'Success',
                      last: true,
                    ),
                  ],
                ),
                Positioned(
                  top: 46,
                  right: 0,
                  child: _SignOutPill(
                    onTap: () => Navigator.of(
                      context,
                    ).pushNamedAndRemoveUntil(RouteNames.login, (_) => false),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ── Header ──────────────────────────────────────────────────────
class _TopBar extends StatelessWidget {
  const _TopBar();
  @override
  Widget build(BuildContext context) => Row(
    children: [
      Container(
        width: 24,
        height: 24,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(7),
        ),
        child: const Text(
          'P',
          style: TextStyle(
            color: _navy,
            fontWeight: FontWeight.w900,
            fontSize: 16,
            height: 1,
          ),
        ),
      ),
      const SizedBox(width: 8),
      const Text(
        'PayWallet',
        style: TextStyle(
          color: Colors.white,
          fontSize: 17,
          fontWeight: FontWeight.w700,
        ),
      ),
      const Spacer(),
      const Icon(Icons.menu_rounded, color: Colors.white, size: 26),
    ],
  );
}

class _Greeting extends StatelessWidget {
  const _Greeting();
  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      const Text(
        'Hi there 👋',
        style: TextStyle(
          color: Colors.white,
          fontSize: 15,
          fontWeight: FontWeight.w700,
        ),
      ),
      const SizedBox(height: 8),
      Container(
        padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
        decoration: BoxDecoration(
          color: const Color(0xFFD3E0FA),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: const Color(0xFF9DB6EE), width: 1),
        ),
        child: const Text(
          'Sandbox, no real money',
          style: TextStyle(
            color: _navy,
            fontSize: 10.5,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    ],
  );
}

class _SignOutPill extends StatelessWidget {
  const _SignOutPill({required this.onTap});
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: onTap,
    child: Container(
      constraints: const BoxConstraints(minWidth: 116),
      height: 40,
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: .18),
            blurRadius: 14,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: const Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.logout_rounded, size: 17, color: _ink),
          SizedBox(width: 8),
          Text(
            'Sign out',
            style: TextStyle(
              color: _ink,
              fontSize: 12.5,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    ),
  );
}

// ── Wallet card ─────────────────────────────────────────────────
class _WalletCard extends StatelessWidget {
  const _WalletCard({
    required this.onAddMoney,
    required this.onSendMoney,
  });

  final VoidCallback onAddMoney;
  final VoidCallback onSendMoney;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(14),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(20),
      boxShadow: [
        BoxShadow(
          color: _navy.withValues(alpha: .16),
          blurRadius: 24,
          offset: const Offset(0, 10),
        ),
        BoxShadow(
          color: Colors.black.withValues(alpha: .05),
          blurRadius: 4,
          offset: const Offset(0, 1),
        ),
      ],
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Wallet Balance',
                    style: TextStyle(
                      color: _ink,
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    '₹12,500.00',
                    style: TextStyle(
                      color: _ink,
                      fontSize: 28,
                      fontWeight: FontWeight.w800,
                      letterSpacing: -.3,
                    ),
                  ),
                ],
              ),
            ),
            Container(
              width: 30,
              height: 30,
              decoration: const BoxDecoration(
                color: Color(0xFFF0F2F6),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.remove_red_eye_outlined,
                size: 17,
                color: _ink,
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),
        Row(
          children: [
            Expanded(
              child: _ActionBtn(
                Icons.add_rounded,
                'Add Money',
                onTap: onAddMoney,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: _ActionBtn(
                Icons.north_east_rounded,
                'Send Money',
                onTap: onSendMoney,
              ),
            ),
          ],
        ),
      ],
    ),
  );
}

class _ActionBtn extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  const _ActionBtn(this.icon, this.label, {required this.onTap});

  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: onTap,
    behavior: HitTestBehavior.opaque,
    child: Container(
      height: 42,
      decoration: BoxDecoration(
        color: _navy,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: _navy.withValues(alpha: .3),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: Colors.white, size: 17),
          const SizedBox(width: 6),
          Text(
            label,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 12.5,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    ),
  );
}

// ── Verify banner ───────────────────────────────────────────────
class _VerifyBanner extends StatelessWidget {
  const _VerifyBanner({required this.onTap});
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: onTap,
    child: Container(
      height: 40,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: _amberBg,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFF3E39B), width: 1),
      ),
      child: const Row(
        children: [
          Icon(Icons.hourglass_empty_rounded, size: 17, color: _ink),
          SizedBox(width: 10),
          Expanded(
            child: Text(
              '1 transfer being verified',
              style: TextStyle(
                color: _ink,
                fontSize: 12.5,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Icon(Icons.chevron_right_rounded, size: 20, color: _ink),
        ],
      ),
    ),
  );
}

// ── Transactions ────────────────────────────────────────────────
class _TxHeader extends StatelessWidget {
  const _TxHeader({required this.onViewAll});
  final VoidCallback onViewAll;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 2),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        const Expanded(
          child: Text(
            'Latest Transactions',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: _ink,
              fontSize: 15,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
        const SizedBox(width: 8),
        GestureDetector(
          onTap: onViewAll,
          behavior: HitTestBehavior.opaque,
          child: const Padding(
            padding: EdgeInsets.symmetric(vertical: 2, horizontal: 4),
            child: Text(
              'View all',
              style: TextStyle(
                color: _blue,
                fontSize: 11.5,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ),
      ],
    ),
  );
}

class _TxRow extends StatelessWidget {
  final bool up, last;
  final String title, date, amount, status;
  const _TxRow({
    required this.up,
    required this.title,
    required this.date,
    required this.amount,
    required this.status,
    this.last = false,
  });

  @override
  Widget build(BuildContext context) {
    final pending = status == 'Pending';
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 2),
      decoration: BoxDecoration(
        border: last
            ? null
            : const Border(
                bottom: BorderSide(color: Color(0xFFE6E9F0), width: 1),
              ),
      ),
      child: Row(
        children: [
          Container(
            width: 30,
            height: 30,
            decoration: BoxDecoration(
              color: up ? _redBg : _greenBg,
              shape: BoxShape.circle,
            ),
            child: Icon(
              up ? Icons.arrow_upward_rounded : Icons.arrow_downward_rounded,
              size: 16,
              color: up ? _red : _green,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: _ink,
                    fontSize: 11.5,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  date,
                  style: const TextStyle(
                    color: _grey,
                    fontSize: 10.5,
                    fontWeight: FontWeight.w500,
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
                  color: up ? _ink : _green,
                  fontSize: 14,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 4),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 2),
                decoration: BoxDecoration(
                  color: pending ? _amberBg : _greenBg,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  status,
                  style: TextStyle(
                    color: pending ? _amberTxt : _green,
                    fontSize: 9.5,
                    fontWeight: FontWeight.w700,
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
