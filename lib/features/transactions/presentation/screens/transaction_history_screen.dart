import 'package:flutter/material.dart';

const _navy = Color(0xFF1B2A5E);
const _ink = Color(0xFF0F1B3D);
const _grey = Color(0xFF5F6780);
const _border = Color(0xFFDCE1EE);
const _divider = Color(0xFFECEFF5);
const _green = Color(0xFF1E8E4E);
const _greenBg = Color(0xFFDDF3E4);
const _red = Color(0xFFC0392B);
const _redBg = Color(0xFFFADBDB);

// ── Model ───────────────────────────────────────────────────────
enum TxKind { added, sent, received }

enum TxStatus { success, checking, failed, pending }

class TxItem {
  final TxKind kind;
  final String title, date, amount, ref;
  final TxStatus status;
  const TxItem(
    this.kind,
    this.title,
    this.date,
    this.amount,
    this.status, [
    this.ref = 'PW8F7D2K4N9',
  ]);
  bool get isDebit => kind == TxKind.sent;
}

const _sample = [
  TxItem(
    TxKind.added,
    'Money added',
    '28 Jan, 10:24 AM',
    '₹1,000',
    TxStatus.success,
  ),
  TxItem(
    TxKind.sent,
    'Sent to +91 99887 66554',
    '28 Jan, 09:10 AM',
    '₹500',
    TxStatus.checking,
    'PW3K9D1L7QA',
  ),
  TxItem(
    TxKind.received,
    'Received from +91 91234 56780',
    '27 Jan, 08:45 PM',
    '₹2,000',
    TxStatus.success,
    'PW7M2X8C5RB',
  ),
  TxItem(
    TxKind.sent,
    'Sent to +91 90000 11223',
    '27 Jan, 06:12 PM',
    '₹750',
    TxStatus.failed,
    'PW1Q6V4N0ZT',
  ),
  TxItem(
    TxKind.added,
    'Money added',
    '26 Jan, 01:30 PM',
    '₹500',
    TxStatus.pending,
    'PW9H5B2E8WY',
  ),
];

// ── Screen ──────────────────────────────────────────────────────
class TransactionHistoryScreen extends StatelessWidget {
  const TransactionHistoryScreen({super.key});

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
          child: Padding(
            padding: const EdgeInsets.fromLTRB(14, 14, 14, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.maybePop(context),
                      child: const Icon(
                        Icons.arrow_back_rounded,
                        size: 22,
                        color: _ink,
                      ),
                    ),
                    const SizedBox(width: 14),
                    const Text(
                      'Transaction History',
                      style: TextStyle(
                        color: _ink,
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                const Row(
                  children: [
                    Expanded(child: _Filter('Type: All')),
                    SizedBox(width: 10),
                    Expanded(child: _Filter('Status: All')),
                  ],
                ),
                const SizedBox(height: 12),
                const Expanded(
                  child: SingleChildScrollView(
                    padding: EdgeInsets.only(bottom: 20),
                    child: _ListCard(items: _sample),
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

class _Filter extends StatelessWidget {
  final String label;
  const _Filter(this.label);

  @override
  Widget build(BuildContext context) => Container(
    height: 38,
    padding: const EdgeInsets.symmetric(horizontal: 12),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: _border, width: 1.2),
      boxShadow: [
        BoxShadow(
          color: _navy.withValues(alpha: .05),
          blurRadius: 8,
          offset: const Offset(0, 2),
        ),
      ],
    ),
    child: Row(
      children: [
        Expanded(
          child: Text(
            label,
            style: const TextStyle(
              color: _ink,
              fontSize: 12,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        const Icon(
          Icons.keyboard_arrow_down_rounded,
          color: _ink,
          size: 20,
        ),
      ],
    ),
  );
}

// ── List ────────────────────────────────────────────────────────
class _ListCard extends StatelessWidget {
  final List<TxItem> items;
  const _ListCard({required this.items});

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 10),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(14),
      boxShadow: [
        BoxShadow(
          color: _navy.withValues(alpha: .07),
          blurRadius: 18,
          offset: const Offset(0, 6),
        ),
      ],
    ),
    child: Column(
      children: [
        for (var i = 0; i < items.length; i++)
          _Row(
            items[i],
            last: i == items.length - 1,
          ),
      ],
    ),
  );
}

class _Row extends StatelessWidget {
  final TxItem t;
  final bool last;
  const _Row(this.t, {required this.last});

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(vertical: 10),
    decoration: BoxDecoration(
      border: last
          ? null
          : const Border(bottom: BorderSide(color: _divider, width: 1)),
    ),
    child: Row(
      children: [
        _KindIcon(t.kind, size: 32),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                t.title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: _ink,
                  fontSize: 11.5,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                t.date,
                style: const TextStyle(color: _grey, fontSize: 10.5),
              ),
            ],
          ),
        ),
        const SizedBox(width: 8),
        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              '${t.isDebit ? '-' : '+'} ${t.amount}',
              style: TextStyle(
                color: t.isDebit ? _ink : _green,
                fontSize: 13,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 4),
            _StatusChip(t.status),
          ],
        ),
      ],
    ),
  );
}

class _KindIcon extends StatelessWidget {
  final TxKind kind;
  final double size;
  const _KindIcon(this.kind, {required this.size});

  @override
  Widget build(BuildContext context) {
    final sent = kind == TxKind.sent;
    final icon = switch (kind) {
      TxKind.added => Icons.add_rounded,
      TxKind.sent => Icons.arrow_upward_rounded,
      TxKind.received => Icons.arrow_downward_rounded,
    };
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: sent ? const Color(0xFFFCE2E2) : _greenBg,
        shape: BoxShape.circle,
      ),
      child: Icon(icon, size: size * .55, color: sent ? _red : _green),
    );
  }
}

class _StatusChip extends StatelessWidget {
  final TxStatus s;
  const _StatusChip(this.s);

  @override
  Widget build(BuildContext context) {
    final (label, fg, bg) = switch (s) {
      TxStatus.success => ('Success', _green, _greenBg),
      TxStatus.checking => (
        'Still checking',
        const Color(0xFF3B4560),
        const Color(0xFFE8EBF2),
      ),
      TxStatus.failed => ('Failed', _red, _redBg),
      TxStatus.pending => (
        'Pending',
        const Color(0xFF7A5B00),
        const Color(0xFFFBEFB5),
      ),
    };
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        label,
        style: TextStyle(color: fg, fontSize: 9.5, fontWeight: FontWeight.w700),
      ),
    );
  }
}
