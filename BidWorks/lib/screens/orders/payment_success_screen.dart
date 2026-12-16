import 'package:flutter/material.dart';

import '../../app/routes.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';
import '../../widgets/common.dart';
import '../main_shell.dart';

class PaymentSuccessScreen extends StatelessWidget {
  const PaymentSuccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(Gap.page),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: Center(
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        TweenAnimationBuilder<double>(
                          tween: Tween(begin: 0.5, end: 1),
                          duration: const Duration(milliseconds: 400),
                          curve: Curves.easeOutBack,
                          builder: (_, s, child) => Transform.scale(scale: s, child: child),
                          child: Container(
                            width: 88,
                            height: 88,
                            decoration: const BoxDecoration(color: AppColors.successContainer, shape: BoxShape.circle),
                            child: const Icon(Icons.check_circle, size: 56, color: AppColors.success),
                          ),
                        ),
                        const SizedBox(height: Gap.xl),
                        Text('Payment successful', style: AppText.displayLg),
                        const SizedBox(height: Gap.sm),
                        Text.rich(
                          TextSpan(
                            children: [
                              TextSpan(text: r'$3,710.00', style: AppText.labelLg),
                              const TextSpan(text: ' is now held securely in BidWorks Escrow.'),
                            ],
                          ),
                          textAlign: TextAlign.center,
                          style: AppText.bodyMd.copyWith(color: AppColors.onSurfaceVariant),
                        ),
                        const SizedBox(height: Gap.xl),
                        SurfaceCard(
                          child: Column(
                            children: [
                              const InfoRow('Order ID', '#BW-8492'),
                              const InfoRow('Transaction', '#TXN-904812'),
                              const InfoRow('Seller', 'Elena Vance'),
                              InfoRow(
                                'Escrow status',
                                '',
                                valueWidget: const Pill(
                                  'Held Securely',
                                  bg: AppColors.successContainer,
                                  fg: AppColors.onSuccessContainer,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              PrimaryButton(
                'Track Escrow Status',
                onPressed: () => Navigator.pushReplacementNamed(context, Routes.escrowStatus),
              ),
              const SizedBox(height: Gap.sm),
              SecondaryButton(
                'Back to Activity',
                onPressed: () =>
                    Navigator.pushNamedAndRemoveUntil(context, Routes.main, (_) => false, arguments: ShellTab.activity),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
