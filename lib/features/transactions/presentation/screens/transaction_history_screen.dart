import 'package:flutter/material.dart';

/// Design tokens sampled from the mockup.
class _C {
  static const bg = Color(0xFF000000);
  static const surface = Color(0xFF1C1C1E);
  static const surfaceBorder = Color(0xFF2A2A2D);
  static const divider = Color(0xFF1A1A1C);
  static const textMuted = Color(0xFF9A9A9F);

  static const lime = Color(0xFFB8F34D);
  static const violet = Color(0xFF3A1FE0);

  static const successBg = Color(0xFF263311);
  static const successFg = Color(0xFFC6F26B);
  static const checkingBg = Color(0xFF2A1F63);
  static const checkingFg = Color(0xFFC5B8FF);
  static const failedBg = Color(0xFF3A1F22);
  static const failedFg = Color(0xFFF08A8A);
  static const pendingBg = Color(0xFF38321A);
  static const pendingFg = Color(0xFFF2D95B);
}

enum TxType { added, sent, received }

enum TxStatus { success, stillChecking, failed, pending }

extension on TxType {
  String get label => switch (this) {
    TxType.added => 'Added',
    TxType.sent => 'Sent',
    TxType.received => 'Received',
  };
}

extension on TxStatus {
  String get label => switch (this) {
    TxStatus.success => 'Success',
    TxStatus.stillChecking => 'Still checking',
    TxStatus.failed => 'Failed',
    TxStatus.pending => 'Pending',
  };
  Color get bg => switch (this) {
    TxStatus.success => _C.successBg,
    TxStatus.stillChecking => _C.checkingBg,
    TxStatus.failed => _C.failedBg,
    TxStatus.pending => _C.pendingBg,
  };
  Color get fg => switch (this) {
    TxStatus.success => _C.successFg,
    TxStatus.stillChecking => _C.checkingFg,
    TxStatus.failed => _C.failedFg,
    TxStatus.pending => _C.pendingFg,
  };
}

class Transaction {
  const Transaction({
    required this.type,
    required this.title,
    required this.date,
    required this.amount,
    required this.status,
  });

  final TxType type;
  final String title;
  final String date;
  final int amount;
  final TxStatus status;
}

const _sample = <Transaction>[
  Transaction(
    type: TxType.added,
    title: 'Money added',
    date: '28 Jan, 10:24 AM',
    amount: 1000,
    status: TxStatus.success,
  ),
  Transaction(
    type: TxType.sent,
    title: 'Sent to +91 99887 66554',
    date: '28 Jan, 09:10 AM',
    amount: 500,
    status: TxStatus.stillChecking,
  ),
  Transaction(
    type: TxType.received,
    title: 'Received from +91 91234 56780',
    date: '27 Jan, 08:45 PM',
    amount: 2000,
    status: TxStatus.success,
  ),
  Transaction(
    type: TxType.sent,
    title: 'Sent to +91 90000 11223',
    date: '27 Jan, 06:12 PM',
    amount: 750,
    status: TxStatus.failed,
  ),
  Transaction(
    type: TxType.added,
    title: 'Money added',
    date: '26 Jan, 01:30 PM',
    amount: 500,
    status: TxStatus.pending,
  ),
];

class TransactionHistoryScreen extends StatefulWidget {
  const TransactionHistoryScreen({super.key, this.transactions = _sample});

  final List<Transaction> transactions;

  @override
  State<TransactionHistoryScreen> createState() =>
      _TransactionHistoryScreenState();
}

class _TransactionHistoryScreenState extends State<TransactionHistoryScreen> {
  TxType? _type;
  TxStatus? _status;

  List<Transaction> get _filtered => widget.transactions
      .where(
        (t) =>
            (_type == null || t.type == _type) &&
            (_status == null || t.status == _status),
      )
      .toList();

  @override
  Widget build(BuildContext context) {
    final items = _filtered;

    return Scaffold(
      backgroundColor: _C.bg,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(22, 12, 22, 0),
              child: GestureDetector(
                onTap: () => Navigator.maybePop(context),
                child: Container(
                  width: 38,
                  height: 38,
                  decoration: const BoxDecoration(
                    color: _C.surface,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.arrow_back_rounded,
                    color: Colors.white,
                    size: 20,
                  ),
                ),
              ),
            ),
            const Padding(
              padding: EdgeInsets.fromLTRB(22, 14, 22, 0),
              child: Text(
                'Transaction History',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w500,
                  color: Colors.white,
                  letterSpacing: -0.3,
                  height: 1.2,
                ),
              ),
            ),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 22),
              child: Row(
                children: [
                  Expanded(
                    child: _FilterPill<TxType>(
                      prefix: 'Type',
                      value: _type,
                      options: TxType.values,
                      labelOf: (v) => v.label,
                      onChanged: (v) => setState(() => _type = v),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _FilterPill<TxStatus>(
                      prefix: 'Status',
                      value: _status,
                      options: TxStatus.values,
                      labelOf: (v) => v.label,
                      onChanged: (v) => setState(() => _status = v),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 22),
                itemCount: items.length,
                separatorBuilder: (_, __) =>
                    const Divider(height: 1, thickness: 1, color: _C.divider),
                itemBuilder: (_, i) => _TxRow(tx: items[i]),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FilterPill<T> extends StatelessWidget {
  const _FilterPill({
    required this.prefix,
    required this.value,
    required this.options,
    required this.labelOf,
    required this.onChanged,
  });

  final String prefix;
  final T? value;
  final List<T> options;
  final String Function(T) labelOf;
  final ValueChanged<T?> onChanged;

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<int>(
      color: _C.surface,
      elevation: 8,
      offset: const Offset(0, 44),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: const BorderSide(color: _C.surfaceBorder),
      ),
      onSelected: (i) => onChanged(i < 0 ? null : options[i]),
      itemBuilder: (_) => [
        const PopupMenuItem(
          value: -1,
          child: Text('All', style: TextStyle(color: Colors.white)),
        ),
        for (var i = 0; i < options.length; i++)
          PopupMenuItem(
            value: i,
            child: Text(
              labelOf(options[i]),
              style: const TextStyle(color: Colors.white),
            ),
          ),
      ],
      child: Container(
        height: 40,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          color: _C.surface,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: _C.surfaceBorder, width: 1),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Flexible(
              child: Text(
                '$prefix: ${value == null ? 'All' : labelOf(value as T)}',
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 14.5,
                  fontWeight: FontWeight.w400,
                  color: Colors.white,
                ),
              ),
            ),
            const Icon(
              Icons.keyboard_arrow_down_rounded,
              size: 20,
              color: Colors.white,
            ),
          ],
        ),
      ),
    );
  }
}

class _TxRow extends StatelessWidget {
  const _TxRow({required this.tx});
  final Transaction tx;

  String get _amount {
    final plus = tx.type != TxType.sent;
    return '${plus ? '+' : '-'} ₹${_inr(tx.amount)}';
  }

  @override
  Widget build(BuildContext context) {
    final positive = tx.type != TxType.sent;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 13),
      child: Row(
        children: [
          _Avatar(type: tx.type),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  tx.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 14.5,
                    fontWeight: FontWeight.w500,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  tx.date,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                    color: _C.textMuted,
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
                _amount,
                style: TextStyle(
                  fontSize: 15.5,
                  fontWeight: FontWeight.w500,
                  color: positive ? _C.lime : Colors.white,
                ),
              ),
              const SizedBox(height: 6),
              Container(
                height: 23,
                padding: const EdgeInsets.symmetric(horizontal: 9),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: tx.status.bg,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  tx.status.label,
                  style: TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w500,
                    color: tx.status.fg,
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

class _Avatar extends StatelessWidget {
  const _Avatar({required this.type});
  final TxType type;

  @override
  Widget build(BuildContext context) {
    final (bg, fg, icon) = switch (type) {
      TxType.added => (_C.lime, Colors.black, Icons.add_rounded),
      TxType.sent => (_C.surface, Colors.white, Icons.arrow_upward_rounded),
      TxType.received => (
        _C.violet,
        Colors.white,
        Icons.arrow_downward_rounded,
      ),
    };
    return Container(
      width: 44,
      height: 44,
      decoration: BoxDecoration(color: bg, shape: BoxShape.circle),
      child: Icon(icon, color: fg, size: 24),
    );
  }
}

/// Indian digit grouping: 1,00,000.
String _inr(int n) {
  final s = n.abs().toString();
  if (s.length <= 3) return s;
  final last3 = s.substring(s.length - 3);
  var rest = s.substring(0, s.length - 3);
  final parts = <String>[];
  while (rest.length > 2) {
    parts.insert(0, rest.substring(rest.length - 2));
    rest = rest.substring(0, rest.length - 2);
  }
  if (rest.isNotEmpty) parts.insert(0, rest);
  return '${parts.join(',')},$last3';
}
