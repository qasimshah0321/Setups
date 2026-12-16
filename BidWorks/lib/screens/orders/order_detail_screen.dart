import 'package:flutter/material.dart';

import '../../app/routes.dart';
import '../../data/mock_data.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';
import '../../widgets/common.dart';

class OrderDetailScreen extends StatelessWidget {
  const OrderDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const TopBar(title: 'Order #BW-8492'),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(Gap.page),
                children: [
                  SurfaceCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text('Order summary', style: AppText.labelMd.copyWith(color: AppColors.onSurfaceVariant)),
                            ),
                            Pill.status(Status.inProgress),
                          ],
                        ),
                        const SizedBox(height: Gap.md),
                        Row(
                          children: [
                            AppImage(MockData.vespa.image, width: 64, height: 64, radius: Radii.sm),
                            const SizedBox(width: Gap.md),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(MockData.vespa.title, style: AppText.titleMd),
                                  Text(r'$3,500.00', style: AppText.headlineSm),
                                  Text('Placed Dec 15, 2026', style: AppText.bodySm),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: Gap.md),
                  SurfaceCard(
                    padding: const EdgeInsets.all(Gap.md),
                    onTap: () => Navigator.pushNamed(context, Routes.reviews),
                    child: Row(
                      children: [
                        const Avatar(url: Img.avatar, size: 44),
                        const SizedBox(width: Gap.md),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Text('Elena Vance', style: AppText.titleMd),
                                  const SizedBox(width: Gap.xs),
                                  const Icon(Icons.verified, size: 16, color: AppColors.success),
                                ],
                              ),
                              Text('Seller • 4.9 (42 reviews)', style: AppText.bodySm),
                            ],
                          ),
                        ),
                        SizedBox(
                          width: 120,
                          child: SecondaryButton(
                            'Message',
                            height: 40,
                            onPressed: () => Navigator.pushNamed(context, Routes.chatThread),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: Gap.md),
                  SurfaceCard(
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Expanded(child: Text('Payment details', style: AppText.headlineSm)),
                            Pill.status(Status.paymentDue),
                          ],
                        ),
                        const SizedBox(height: Gap.sm),
                        const InfoRow('Accepted bid', r'$3,500.00'),
                        const InfoRow('Insured courier', r'$45.00'),
                        InfoRow('Escrow protection', 'Included', valueStyle: AppText.labelLg.copyWith(color: AppColors.success)),
                        const Divider(),
                        InfoRow(
                          'Total',
                          r'$3,545.00',
                          labelStyle: AppText.labelLg,
                          valueStyle: AppText.headlineSm.copyWith(color: AppColors.primary),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            BottomActionBar(
              child: Row(
                children: [
                  Expanded(
                    child: SecondaryButton('Escrow Status', onPressed: () => Navigator.pushNamed(context, Routes.escrowStatus)),
                  ),
                  const SizedBox(width: Gap.md),
                  Expanded(
                    child: PrimaryButton('Checkout', onPressed: () => Navigator.pushNamed(context, Routes.checkout)),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
