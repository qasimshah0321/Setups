import 'package:flutter/material.dart';

import '../../app/routes.dart';
import '../../data/mock_data.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';
import '../../widgets/common.dart';
import '../main_shell.dart';

/// Post Ad step 4: preview and publish.
class PostAdReviewScreen extends StatelessWidget {
  const PostAdReviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Widget summary(String title, String value, String route) => Padding(
          padding: const EdgeInsets.symmetric(vertical: Gap.md),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: AppText.labelMd.copyWith(color: AppColors.onSurfaceVariant)),
                    const SizedBox(height: 2),
                    Text(value, style: AppText.bodyMd),
                  ],
                ),
              ),
              TextButton(
                onPressed: () => Navigator.popUntil(context, (r) => r.settings.name == route),
                child: Text('Edit', style: AppText.labelLg.copyWith(color: AppColors.primary)),
              ),
            ],
          ),
        );

    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const StepHeader(step: 4, total: 4),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(Gap.page),
                children: [
                  Text('Review & publish', style: AppText.headlineLg),
                  const SizedBox(height: Gap.xs),
                  Text(
                    'Double-check your listing preview before going live on BidWorks.',
                    style: AppText.bodyMd.copyWith(color: AppColors.onSurfaceVariant),
                  ),
                  const SizedBox(height: Gap.lg),
                  SurfaceCard(
                    padding: EdgeInsets.zero,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        AspectRatio(
                          aspectRatio: 16 / 9,
                          child: Stack(
                            fit: StackFit.expand,
                            children: [
                              const AppImage(Img.vespa),
                              const Positioned(
                                top: Gap.md,
                                left: Gap.md,
                                child: Pill('Accepting Bids', icon: Icons.gavel, bg: AppColors.bidContainer, fg: AppColors.onBidContainer),
                              ),
                            ],
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(Gap.lg),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(r'$3,650', style: AppText.headlineLg),
                              Text('2022 Vespa Primavera 150', style: AppText.titleMd),
                              const SizedBox(height: Gap.xs),
                              Row(
                                children: [
                                  const Icon(Icons.location_on_outlined, size: 16, color: AppColors.onSurfaceVariant),
                                  Text('Pearl District, Portland, OR', style: AppText.bodySm),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: Gap.lg),
                  SurfaceCard(
                    padding: const EdgeInsets.symmetric(horizontal: Gap.lg, vertical: Gap.xs),
                    child: Column(
                      children: [
                        summary('Category & Type', 'Vehicles › Scooters • Accept bids', Routes.postAdCategory),
                        const Divider(),
                        summary('Specifications', '2022 • 1,840 mi • Like New • Clean Title', Routes.postAdDetails),
                        const Divider(),
                        summary('Pricing', r'Ask $3,650 • Min bid $3,200', Routes.postAdPricing),
                      ],
                    ),
                  ),
                  const SizedBox(height: Gap.lg),
                  SurfaceCard(
                    color: AppColors.successContainer,
                    borderColor: AppColors.successContainer,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(Icons.verified_user_outlined, color: AppColors.success),
                        const SizedBox(width: Gap.md),
                        Expanded(
                          child: Text(
                            'Payments on accepted bids are held securely in BidWorks Escrow until delivery is confirmed.',
                            style: AppText.bodyMd.copyWith(color: AppColors.onSuccessContainer),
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
                'Publish Listing',
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Your listing is live on BidWorks')),
                  );
                  Navigator.pushNamedAndRemoveUntil(context, Routes.main, (_) => false, arguments: ShellTab.home);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
