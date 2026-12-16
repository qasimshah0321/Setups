import 'package:flutter/material.dart';

import '../../data/mock_data.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';
import '../../widgets/common.dart';

/// Escrow timeline: payment held → shipped → buyer confirmed → funds released.
class EscrowStatusScreen extends StatefulWidget {
  const EscrowStatusScreen({super.key});

  @override
  State<EscrowStatusScreen> createState() => _EscrowStatusScreenState();
}

class _EscrowStatusScreenState extends State<EscrowStatusScreen> {
  /// Number of completed steps (1 = payment held).
  int _done = 1;

  static const _steps = [
    (Icons.lock_outline, 'Payment held securely', r'$3,710.00 locked in escrow • Dec 15'),
    (Icons.local_shipping_outlined, 'Shipped / delivered', 'In transit with insured courier'),
    (Icons.verified_outlined, 'Buyer confirmed', 'Awaiting buyer inspection'),
    (Icons.account_balance_wallet_outlined, 'Funds released', 'Transferred to seller payout method'),
  ];

  Status get _status => switch (_done) {
        1 => Status.inProgress,
        2 => Status.shipped,
        3 => Status.completed,
        _ => Status.completed,
      };

  void _advance(int to, String message) {
    setState(() => _done = to);
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _dispute() async {
    await showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => Padding(
        padding: EdgeInsets.fromLTRB(Gap.page, 0, Gap.page, MediaQuery.viewInsetsOf(ctx).bottom + Gap.lg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text('Raise a dispute', style: AppText.headlineMd),
            const SizedBox(height: Gap.xs),
            Text(
              'Funds stay frozen in escrow while our team reviews the case.',
              style: AppText.bodyMd.copyWith(color: AppColors.onSurfaceVariant),
            ),
            const SizedBox(height: Gap.lg),
            const LabeledDropdown(
              label: 'Reason',
              items: ['Item not received', 'Item not as described', 'Damaged in transit', 'Other'],
            ),
            const SizedBox(height: Gap.lg),
            const LabeledField(label: 'Details', maxLines: 3, hint: 'Describe what went wrong...'),
            const SizedBox(height: Gap.lg),
            PrimaryButton(
              'Submit Dispute',
              color: AppColors.error,
              onPressed: () {
                Navigator.pop(ctx);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Dispute submitted. We will reply within 24 hours.')),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const TopBar(title: 'Escrow Status'),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(Gap.page),
                children: [
                  SurfaceCard(
                    padding: const EdgeInsets.all(Gap.md),
                    child: Row(
                      children: [
                        AppImage(MockData.vespa.image, width: 48, height: 48, radius: Radii.sm),
                        const SizedBox(width: Gap.md),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Order #BW-8492', style: AppText.bodySm),
                              Text(MockData.vespa.title, style: AppText.titleMd),
                            ],
                          ),
                        ),
                        Pill.status(_status),
                      ],
                    ),
                  ),
                  const SizedBox(height: Gap.md),
                  SurfaceCard(
                    child: Column(
                      children: [
                        for (var i = 0; i < _steps.length; i++) _timelineStep(i),
                      ],
                    ),
                  ),
                  const SizedBox(height: Gap.xl),
                  PrimaryButton(
                    'Confirm received',
                    onPressed: _done >= 2 && _done < 4
                        ? () => _advance(4, 'Delivery confirmed. Funds released to the seller.')
                        : null,
                  ),
                  const SizedBox(height: Gap.sm),
                  SecondaryButton(
                    'Mark as shipped',
                    onPressed: _done == 1 ? () => _advance(2, 'Marked as shipped') : null,
                  ),
                  const SizedBox(height: Gap.sm),
                  SecondaryButton('Raise a dispute', foreground: AppColors.error, onPressed: _done < 4 ? _dispute : null),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _timelineStep(int i) {
    final (icon, title, caption) = _steps[i];
    final done = i < _done;
    final current = i == _done;
    final last = i == _steps.length - 1;
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Column(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: done
                      ? AppColors.success
                      : current
                          ? AppColors.secondaryContainer
                          : AppColors.surfaceLow,
                  border: current ? Border.all(color: AppColors.primary, width: 2) : null,
                ),
                child: Icon(
                  done ? Icons.check : icon,
                  size: 18,
                  color: done
                      ? AppColors.onPrimary
                      : current
                          ? AppColors.primary
                          : AppColors.outline,
                ),
              ),
              if (!last)
                Expanded(
                  child: Container(
                    width: 2,
                    margin: const EdgeInsets.symmetric(vertical: 4),
                    color: done ? AppColors.success : AppColors.outlineVariant,
                  ),
                ),
            ],
          ),
          const SizedBox(width: Gap.md),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(top: 6, bottom: last ? 0 : Gap.xl),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: AppText.titleMd.copyWith(color: done || current ? AppColors.onSurface : AppColors.onSurfaceVariant),
                  ),
                  const SizedBox(height: 2),
                  Text(caption, style: AppText.bodySm),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
