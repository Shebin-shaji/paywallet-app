import 'package:flutter/material.dart';
import 'package:paywallet_app/app/routes/route_names.dart';
import 'package:paywallet_app/core/theme/app_colors.dart';
import 'package:paywallet_app/core/widgets/custom_primary_appbar.dart';

enum _Kind { received, sent, added }

class HomeScreen extends StatelessWidget {
  final VoidCallback? onVerifyTap;
  const HomeScreen({super.key, this.onVerifyTap});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const CustomPrimaryAppbar(),
      body: Column(
        children: [
          const SizedBox(height: 20),
          const _SandboxChip(),
          const SizedBox(height: 8),
          const Text(
            'Wallet Balance',
            style: TextStyle(color: AppColors.textMuted, fontSize: 13),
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
                    bg: AppColors.primary,
                    fg: AppColors.textOnPrimary,
                    onTap: () =>
                        Navigator.of(context).pushNamed(RouteNames.sendMoney),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _ActionBtn(
                    text: 'Add Money',
                    icon: Icons.add_rounded,
                    bg: AppColors.secondary,
                    fg: AppColors.textPrimary,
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
      color: AppColors.surfaceElevated,
      borderRadius: BorderRadius.circular(20),
    ),
    child: const Text(
      'Sandbox, no real money',
      style: TextStyle(color: AppColors.textChip, fontSize: 11),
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
          color: AppColors.textPrimary,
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
        color: AppColors.surfaceElevated,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: const BoxDecoration(
              color: AppColors.primary,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.schedule_rounded,
              size: 20,
              color: AppColors.textOnPrimary,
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
                    color: AppColors.textPrimary,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(height: 3),
                Text(
                  'Still checking',
                  style: TextStyle(color: AppColors.textMuted, fontSize: 11.5),
                ),
              ],
            ),
          ),
          const Icon(
            Icons.chevron_right_rounded,
            size: 22,
            color: AppColors.textPrimary,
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
      color: AppColors.lightSurface,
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
                color: AppColors.textDark,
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
                      color: AppColors.secondary,
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  SizedBox(width: 4),
                  Icon(
                    Icons.chevron_right_rounded,
                    size: 18,
                    color: AppColors.secondary,
                  ),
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
      _Kind.received => (
        AppColors.secondary,
        AppColors.textPrimary,
        Icons.arrow_downward_rounded,
      ),
      _Kind.sent => (
        AppColors.primary,
        AppColors.textOnPrimary,
        Icons.arrow_upward_rounded,
      ),
      _Kind.added => (
        AppColors.background,
        AppColors.textPrimary,
        Icons.add_rounded,
      ),
    };
    final pending = status == 'Pending';
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14),
      decoration: const BoxDecoration(
        border: Border(
          top: BorderSide(color: AppColors.lightDivider, width: 1),
        ),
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
                    color: AppColors.textDark,
                    fontSize: 13,
                    height: 1.2,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  date,
                  style: const TextStyle(
                    color: AppColors.textSubtle,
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
                      ? AppColors.textDark
                      : AppColors.lightSuccess,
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
                  color: pending
                      ? AppColors.lightWarningBg
                      : AppColors.lightSuccessBg,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Text(
                  status,
                  style: TextStyle(
                    color: pending
                        ? AppColors.lightWarning
                        : AppColors.lightSuccess,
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
