import 'package:flutter/material.dart';
import 'package:paywallet_app/app/routes/route_names.dart';
import 'package:paywallet_app/features/transactions/presentation/screens/transaction_history_screen.dart';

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

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  double _balance = 12500.00;
  bool _hideBalance = false;

  final List<TxItem> _transactions = [
    const TxItem(
      TxKind.received,
      'Received from +91 91234 56780',
      '28 Jan, 10:24 AM',
      '₹1,000',
      TxStatus.success,
      'PW7M2X8C5RB',
    ),
    const TxItem(
      TxKind.sent,
      'Sent to +91 99887 66554',
      '28 Jan, 09:10 AM',
      '₹500',
      TxStatus.pending,
      'PW3K9D1L7QA',
    ),
    const TxItem(
      TxKind.added,
      'Money added',
      '27 Jan, 07:32 PM',
      '₹2,000',
      TxStatus.success,
      'PW8F7D2K4N9',
    ),
  ];

  String _formatAmount(num value, {bool withDecimals = false}) {
    final intPart = value.floor().toString();
    final buf = StringBuffer();
    for (var i = 0; i < intPart.length; i++) {
      if (i > 0 && (intPart.length - i) % 3 == 0) buf.write(',');
      buf.write(intPart[i]);
    }
    if (!withDecimals) return '₹$buf';
    final decimals = value.toStringAsFixed(2).split('.').last;
    return '₹$buf.$decimals';
  }

  String _nowLabel() {
    final now = TimeOfDay.now();
    final hour = now.hourOfPeriod == 0 ? 12 : now.hourOfPeriod;
    final minute = now.minute.toString().padLeft(2, '0');
    final period = now.period == DayPeriod.am ? 'AM' : 'PM';
    return 'Just now, $hour:$minute $period';
  }

  Future<void> _onAddMoney() async {
    final added = await Navigator.of(
      context,
    ).pushNamed<int>(RouteNames.addMoney);
    if (added == null || added <= 0 || !mounted) return;

    setState(() {
      _balance += added;
      _transactions.insert(
        0,
        TxItem(
          TxKind.added,
          'Money added',
          _nowLabel(),
          _formatAmount(added),
          TxStatus.success,
          'PW${DateTime.now().millisecondsSinceEpoch.toString().substring(6)}',
        ),
      );
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${_formatAmount(added)} added to your wallet'),
        backgroundColor: _navy,
      ),
    );
  }

  Future<void> _onSendMoney() async {
    final result = await Navigator.of(
      context,
    ).pushNamed<Map<String, dynamic>>(
      RouteNames.sendMoney,
      arguments: _balance,
    );
    if (result == null || !mounted) return;

    final amount = (result['amount'] as num?)?.toInt() ?? 0;
    final recipient = result['recipient'] as String? ?? '';
    if (amount <= 0) return;

    setState(() {
      _balance = (_balance - amount).clamp(0, double.infinity);
      _transactions.insert(
        0,
        TxItem(
          TxKind.sent,
          'Sent to $recipient',
          _nowLabel(),
          _formatAmount(amount),
          TxStatus.success,
          'PW${DateTime.now().millisecondsSinceEpoch.toString().substring(6)}',
        ),
      );
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Sent ${_formatAmount(amount)} to $recipient'),
        backgroundColor: _navy,
      ),
    );
  }

  void _onViewAllTransactions() {
    Navigator.of(context).pushNamed(
      RouteNames.transactions,
      arguments: <String, dynamic>{
        'transactions': List<TxItem>.unmodifiable(_transactions),
        'offline': false,
        'onAddMoney': () {
          Navigator.of(context).pop();
          _onAddMoney();
        },
      },
    );
  }

  void _onSignOut() {
    Navigator.of(
      context,
    ).pushNamedAndRemoveUntil(RouteNames.login, (_) => false);
  }

  @override
  Widget build(BuildContext context) {
    final latest = _transactions.take(3).toList();
    final pendingCount = _transactions
        .where(
          (t) => t.status == TxStatus.pending || t.status == TxStatus.checking,
        )
        .length;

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
                      balanceText: _hideBalance
                          ? '₹••••••'
                          : _formatAmount(_balance, withDecimals: true),
                      isHidden: _hideBalance,
                      onToggleVisibility: () =>
                          setState(() => _hideBalance = !_hideBalance),
                      onAddMoney: _onAddMoney,
                      onSendMoney: _onSendMoney,
                    ),
                    if (pendingCount > 0) ...[
                      const SizedBox(height: 14),
                      _VerifyBanner(
                        count: pendingCount,
                        onTap: _onViewAllTransactions,
                      ),
                    ],
                    const SizedBox(height: 20),
                    _TxHeader(onViewAll: _onViewAllTransactions),
                    const SizedBox(height: 4),
                    for (var i = 0; i < latest.length; i++)
                      _TxRow(
                        up: latest[i].isDebit,
                        title: latest[i].title,
                        date: latest[i].date,
                        amount:
                            '${latest[i].isDebit ? '-' : '+'} ${latest[i].amount}',
                        status: switch (latest[i].status) {
                          TxStatus.success => 'Success',
                          TxStatus.pending => 'Pending',
                          TxStatus.checking => 'Checking',
                          TxStatus.failed => 'Failed',
                        },
                        last: i == latest.length - 1,
                      ),
                  ],
                ),
                Positioned(
                  top: 46,
                  right: 0,
                  child: _SignOutPill(onTap: _onSignOut),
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
    required this.balanceText,
    required this.isHidden,
    required this.onToggleVisibility,
    required this.onAddMoney,
    required this.onSendMoney,
  });

  final String balanceText;
  final bool isHidden;
  final VoidCallback onToggleVisibility;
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
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Wallet Balance',
                    style: TextStyle(
                      color: _ink,
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    balanceText,
                    style: const TextStyle(
                      color: _ink,
                      fontSize: 28,
                      fontWeight: FontWeight.w800,
                      letterSpacing: -.3,
                    ),
                  ),
                ],
              ),
            ),
            GestureDetector(
              onTap: onToggleVisibility,
              child: Container(
                width: 30,
                height: 30,
                decoration: const BoxDecoration(
                  color: Color(0xFFF0F2F6),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  isHidden
                      ? Icons.visibility_off_outlined
                      : Icons.remove_red_eye_outlined,
                  size: 17,
                  color: _ink,
                ),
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
  const _VerifyBanner({required this.count, required this.onTap});
  final int count;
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
      child: Row(
        children: [
          const Icon(Icons.hourglass_empty_rounded, size: 17, color: _ink),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              '$count ${count == 1 ? 'transfer' : 'transfers'} being verified',
              style: const TextStyle(
                color: _ink,
                fontSize: 12.5,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          const Icon(Icons.chevron_right_rounded, size: 20, color: _ink),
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
