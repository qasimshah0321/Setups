import 'package:flutter/material.dart';

import '../../app/routes.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';
import '../../widgets/common.dart';

/// Secure checkout. UI only: the card form is not connected to a payment provider.
class CheckoutScreen extends StatelessWidget {
  const CheckoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const TopBar(title: 'Secure Checkout'),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(Gap.page),
                children: [
                  SurfaceCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Amount breakdown', style: AppText.headlineSm),
                        const SizedBox(height: Gap.sm),
                        const InfoRow('Item (2022 Vespa Primavera 150)', r'$3,500.00'),
                        const InfoRow('Shipping', r'$45.00'),
                        const InfoRow('Tax', r'$140.00'),
                        const InfoRow('Processing fee', r'$25.00'),
                        const Divider(),
                        InfoRow(
                          'Total',
                          r'$3,710.00',
                          labelStyle: AppText.labelLg,
                          valueStyle: AppText.headlineMd.copyWith(color: AppColors.primary),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: Gap.md),
                  SurfaceCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Row(
                          children: [
                            Expanded(child: Text('Payment card', style: AppText.headlineSm)),
                            const Icon(Icons.credit_card, color: AppColors.primary),
                          ],
                        ),
                        const SizedBox(height: Gap.lg),
                        const LabeledField(label: 'Name on card', hint: 'Full name'),
                        const SizedBox(height: Gap.lg),
                        const LabeledField(
                          label: 'Card number',
                          hint: '1234 5678 9012 3456',
                          keyboardType: TextInputType.number,
                        ),
                        const SizedBox(height: Gap.lg),
                        const Row(
                          children: [
                            Expanded(
                              child: LabeledField(label: 'Expiry', hint: 'MM/YY', keyboardType: TextInputType.datetime),
                            ),
                            SizedBox(width: Gap.md),
                            Expanded(
                              child: LabeledField(label: 'CVC', hint: '123', keyboardType: TextInputType.number),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: Gap.md),
                  SurfaceCard(
                    color: AppColors.secondaryContainer,
                    borderColor: AppColors.primaryContainer,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(Icons.lock_outline, color: AppColors.primary),
                        const SizedBox(width: Gap.md),
                        Expanded(
                          child: Text(
                            '256-bit encrypted checkout. Your funds are held safely in BidWorks Escrow and released only '
                            'after you confirm delivery.',
                            style: AppText.bodySm.copyWith(color: AppColors.onSecondaryContainer),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            BottomActionBar(
              child: PrimaryButton(
                r'Pay $3,710.00',
                icon: Icons.lock,
                onPressed: () => Navigator.pushReplacementNamed(context, Routes.paymentSuccess),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
