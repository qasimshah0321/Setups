import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';
import '../../widgets/common.dart';

/// Seller payout setup: 1 Account, 2 Bank details, 3 Verify.
/// UI only: bank details are not sent anywhere.
class PayoutSetupScreen extends StatefulWidget {
  const PayoutSetupScreen({super.key});

  @override
  State<PayoutSetupScreen> createState() => _PayoutSetupScreenState();
}

class _PayoutSetupScreenState extends State<PayoutSetupScreen> {
  int _step = 0;
  static const _labels = ['Account', 'Bank Details', 'Verify'];

  void _next() {
    if (_step < 2) return setState(() => _step++);
    Navigator.pop(context);
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Payout method activated')));
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: _step == 0,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) setState(() => _step--);
      },
      child: Scaffold(
        body: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TopBar(
                title: 'Payout Setup',
                onLeading: () => _step == 0 ? Navigator.pop(context) : setState(() => _step--),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: Gap.page, vertical: Gap.sm),
                child: Row(
                  children: [
                    for (var i = 0; i < 3; i++) ...[
                      if (i > 0)
                        Expanded(
                          child: Container(
                            height: 2,
                            margin: const EdgeInsets.only(bottom: 18),
                            color: i <= _step ? AppColors.primary : AppColors.outlineVariant,
                          ),
                        ),
                      GestureDetector(
                        onTap: i < _step ? () => setState(() => _step = i) : null,
                        child: Column(
                          children: [
                            Container(
                              width: 28,
                              height: 28,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: i <= _step ? AppColors.primary : AppColors.surfaceContainer,
                              ),
                              child: i < _step
                                  ? const Icon(Icons.check, size: 16, color: AppColors.onPrimary)
                                  : Text(
                                      '${i + 1}',
                                      style: AppText.labelMd.copyWith(
                                        color: i <= _step ? AppColors.onPrimary : AppColors.onSurfaceVariant,
                                      ),
                                    ),
                            ),
                            const SizedBox(height: Gap.xs),
                            Text(
                              _labels[i],
                              style: AppText.labelSm.copyWith(
                                color: i <= _step ? AppColors.primary : AppColors.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.all(Gap.page),
                  children: [
                    SurfaceCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: switch (_step) {
                          0 => [
                              Text('1. Payout region & currency', style: AppText.headlineSm),
                              const SizedBox(height: Gap.lg),
                              const LabeledDropdown(
                                label: 'Bank country',
                                items: ['United States', 'United Arab Emirates', 'United Kingdom'],
                              ),
                              const SizedBox(height: Gap.lg),
                              const LabeledDropdown(label: 'Payout currency', items: [r'USD ($)', 'AED (د.إ)', 'GBP (£)']),
                            ],
                          1 => [
                              Text('2. Bank account details', style: AppText.headlineSm),
                              const SizedBox(height: Gap.lg),
                              const LabeledField(label: 'Account holder name', initialValue: 'Elena Vance'),
                              const SizedBox(height: Gap.lg),
                              const LabeledField(label: 'Routing / SWIFT', hint: 'Routing or SWIFT code'),
                              const SizedBox(height: Gap.lg),
                              const LabeledField(label: 'Account / IBAN number', hint: 'Account or IBAN number'),
                            ],
                          _ => [
                              Text('3. Verify & activate', style: AppText.headlineSm),
                              const SizedBox(height: Gap.md),
                              const InfoRow('Account', 'Elena Vance (USD)'),
                              const InfoRow('Bank', '•••• 4921'),
                              InfoRow(
                                'Payout schedule',
                                'Instant on escrow release',
                                valueStyle: AppText.labelLg.copyWith(color: AppColors.success),
                              ),
                            ],
                        },
                      ),
                    ),
                  ],
                ),
              ),
              BottomActionBar(child: PrimaryButton(_step == 2 ? 'Activate Payouts' : 'Continue', onPressed: _next)),
            ],
          ),
        ),
      ),
    );
  }
}
