import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:paywallet_app/core/theme/app_colors.dart';
import 'package:paywallet_app/features/transactions/domain/entities/transaction.dart';
import 'package:paywallet_app/features/transactions/presentation/widgets/transaction_tile.dart';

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
class TransactionHistoryScreen extends StatefulWidget {
  final List<TxItem> transactions;
  final bool offline;
  final VoidCallback? onAddMoney;
  const TransactionHistoryScreen({
    super.key,
    this.transactions = _sample,
    this.offline = true,
    this.onAddMoney,
  });

  @override
  State<TransactionHistoryScreen> createState() =>
      _TransactionHistoryScreenState();
}

class _TransactionHistoryScreenState extends State<TransactionHistoryScreen> {
  String _type = 'All', _status = 'All';

  static const _types = {
    'All': null,
    'Money added': TxKind.added,
    'Sent': TxKind.sent,
    'Received': TxKind.received,
  };
  static const _statuses = {
    'All': null,
    'Success': TxStatus.success,
    'Still checking': TxStatus.checking,
    'Failed': TxStatus.failed,
    'Pending': TxStatus.pending,
  };

  List<TxItem> get _filtered => widget.transactions
      .where(
        (t) =>
            (_types[_type] == null || t.kind == _types[_type]) &&
            (_statuses[_status] == null || t.status == _statuses[_status]),
      )
      .toList();

  void _openDetails(TxItem t) => showModalBottomSheet(
    context: context,
    backgroundColor: Colors.transparent,
    builder: (_) => _DetailsSheet(t),
  );

  @override
  Widget build(BuildContext context) {
    final items = _filtered;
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
                if (widget.offline) ...[
                  const _OfflineBanner(),
                  const SizedBox(height: 12),
                ],
                Row(
                  children: [
                    Expanded(
                      child: _Filter(
                        'Type',
                        _type,
                        _types.keys.toList(),
                        (v) => setState(() => _type = v),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: _Filter(
                        'Status',
                        _status,
                        _statuses.keys.toList(),
                        (v) => setState(() => _status = v),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Expanded(
                  child: items.isEmpty
                      ? Align(
                          alignment: Alignment.topCenter,
                          child: _EmptyState(onAddMoney: widget.onAddMoney),
                        )
                      : SingleChildScrollView(
                          padding: const EdgeInsets.only(bottom: 20),
                          child: _ListCard(items: items, onTap: _openDetails),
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

// ── Banner & filters ────────────────────────────────────────────
class _OfflineBanner extends StatelessWidget {
  const _OfflineBanner();

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
    decoration: BoxDecoration(
      color: const Color(0xFFFCE4E4),
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: const Color(0xFFF5CFCF), width: 1),
    ),
    child: const Row(
      children: [
        Icon(Icons.wifi_off_rounded, size: 22, color: _red),
        SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'No internet. Sending is paused.',
                style: TextStyle(
                  color: _red,
                  fontSize: 12.5,
                  fontWeight: FontWeight.w800,
                ),
              ),
              SizedBox(height: 2),
              Text(
                'We’ll resume once you’re back online.',
                style: TextStyle(color: Color(0xFF8E2F25), fontSize: 10.5),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

class _Filter extends StatelessWidget {
  final String label, value;
  final List<String> options;
  final ValueChanged<String> onChanged;
  const _Filter(this.label, this.value, this.options, this.onChanged);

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
          color: _navy.withOpacity(.05),
          blurRadius: 8,
          offset: const Offset(0, 2),
        ),
      ],
    ),
    child: DropdownButtonHideUnderline(
      child: DropdownButton<String>(
        value: value,
        isExpanded: true,
        borderRadius: BorderRadius.circular(12),
        icon: const Icon(
          Icons.keyboard_arrow_down_rounded,
          color: _ink,
          size: 20,
        ),
        style: const TextStyle(
          color: _ink,
          fontSize: 12,
          fontWeight: FontWeight.w700,
        ),
        selectedItemBuilder: (_) => options
            .map(
              (o) => Align(
                alignment: Alignment.centerLeft,
                child: Text('$label: $o'),
              ),
            )
            .toList(),
        items: options
            .map((o) => DropdownMenuItem(value: o, child: Text(o)))
            .toList(),
        onChanged: (v) => onChanged(v!),
      ),
    ),
  );
}

// ── List ────────────────────────────────────────────────────────
class _ListCard extends StatelessWidget {
  final List<TxItem> items;
  final ValueChanged<TxItem> onTap;
  const _ListCard({required this.items, required this.onTap});

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 10),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(14),
      boxShadow: [
        BoxShadow(
          color: _navy.withOpacity(.07),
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
            onTap: () => onTap(items[i]),
          ),
      ],
    ),
  );
}

class _Row extends StatelessWidget {
  final TxItem t;
  final bool last;
  final VoidCallback onTap;
  const _Row(this.t, {required this.last, required this.onTap});

  @override
  Widget build(BuildContext context) => GestureDetector(
    behavior: HitTestBehavior.opaque,
    onTap: onTap,
    child: Container(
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

// ── Details bottom sheet ────────────────────────────────────────
class _DetailsSheet extends StatelessWidget {
  final TxItem t;
  const _DetailsSheet(this.t);

  @override
  Widget build(BuildContext context) => Container(
    padding: EdgeInsets.fromLTRB(
      18,
      8,
      18,
      18 + MediaQuery.of(context).padding.bottom,
    ),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: const BorderRadius.vertical(top: Radius.circular(22)),
      boxShadow: [
        BoxShadow(
          color: _navy.withOpacity(.18),
          blurRadius: 24,
          offset: const Offset(0, -6),
        ),
      ],
    ),
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 30,
          height: 3.5,
          decoration: BoxDecoration(
            color: const Color(0xFFD5D9E4),
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        const SizedBox(height: 14),
        Row(
          children: [
            const Expanded(
              child: Text(
                'Transaction Details',
                style: TextStyle(
                  color: _ink,
                  fontSize: 13.5,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
            GestureDetector(
              onTap: () => Navigator.pop(context),
              child: const Icon(Icons.close_rounded, size: 22, color: _ink),
            ),
          ],
        ),
        const SizedBox(height: 14),
        Row(
          children: [
            _KindIcon(t.kind, size: 26),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                t.title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: _ink,
                  fontSize: 11.5,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
            _StatusChip(t.status),
          ],
        ),
        const SizedBox(height: 10),
        _DetailRow(
          'Amount',
          '${t.isDebit ? '-' : '+'} ${t.amount}',
          valueColor: t.isDebit ? _ink : _green,
          bold: true,
        ),
        _DetailRow('Date & Time', t.date),
        _DetailRow('Reference ID', t.ref, copy: true, last: true),
      ],
    ),
  );
}

class _DetailRow extends StatelessWidget {
  final String label, value;
  final Color valueColor;
  final bool bold, copy, last;
  const _DetailRow(
    this.label,
    this.value, {
    this.valueColor = _ink,
    this.bold = false,
    this.copy = false,
    this.last = false,
  });

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(vertical: 11),
    decoration: BoxDecoration(
      border: Border(
        top: const BorderSide(color: _divider, width: 1),
        bottom: last
            ? const BorderSide(color: Colors.transparent)
            : BorderSide.none,
      ),
    ),
    child: Row(
      children: [
        Expanded(
          child: Text(
            label,
            style: const TextStyle(color: _grey, fontSize: 10.5),
          ),
        ),
        Text(
          value,
          style: TextStyle(
            color: valueColor,
            fontSize: bold ? 12.5 : 10.5,
            fontWeight: bold ? FontWeight.w800 : FontWeight.w600,
          ),
        ),
        if (copy) ...[
          const SizedBox(width: 8),
          GestureDetector(
            onTap: () => Clipboard.setData(ClipboardData(text: value)),
            child: const Icon(Icons.copy_rounded, size: 16, color: _ink),
          ),
        ],
      ],
    ),
  );
}

// ── Empty state ─────────────────────────────────────────────────
class _EmptyState extends StatelessWidget {
  final VoidCallback? onAddMoney;
  const _EmptyState({this.onAddMoney});

  @override
  Widget build(BuildContext context) => Container(
    width: double.infinity,
    padding: const EdgeInsets.fromLTRB(18, 24, 18, 18),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(18),
      boxShadow: [
        BoxShadow(
          color: _navy.withOpacity(.09),
          blurRadius: 22,
          offset: const Offset(0, 8),
        ),
      ],
    ),
    child: Column(
      children: [
        Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            color: const Color(0xFFE3ECFB),
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Icon(
            Icons.checklist_rounded,
            size: 28,
            color: Color(0xFF5E7BBF),
          ),
        ),
        const SizedBox(height: 16),
        const Text(
          'No transactions yet',
          style: TextStyle(
            color: _ink,
            fontSize: 14,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 8),
        const Text(
          'Your transaction history will appear here after you add, send or receive money.',
          textAlign: TextAlign.center,
          style: TextStyle(color: _grey, fontSize: 11.5, height: 1.4),
        ),
        const SizedBox(height: 20),
        GestureDetector(
          onTap: onAddMoney,
          child: Container(
            height: 40,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: _navy,
              borderRadius: BorderRadius.circular(10),
              boxShadow: [
                BoxShadow(
                  color: _navy.withOpacity(.3),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: const Text(
              'Add Money',
              style: TextStyle(
                color: Colors.white,
                fontSize: 13,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ),
      ],
    ),
  );
}
