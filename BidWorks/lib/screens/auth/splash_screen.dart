import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../app/routes.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';
import '../../widgets/common.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: AppColors.primary,
        body: DecoratedBox(
          decoration: const BoxDecoration(gradient: AppColors.brandGradient),
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(Gap.xl),
              child: Column(
                children: [
                  const Spacer(),
                  const BrandMark(size: 80, inverted: true),
                  const SizedBox(height: Gap.xl),
                  Text('BidWorks', style: AppText.displayLg.copyWith(color: AppColors.onPrimary, fontSize: 36)),
                  const SizedBox(height: Gap.sm),
                  Text(
                    'Sell. Purchase. Bid Smarter.',
                    style: AppText.bodyLg.copyWith(color: AppColors.onPrimary.withValues(alpha: 0.85)),
                  ),
                  const Spacer(),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.verified_user_outlined, size: 16, color: AppColors.onPrimary.withValues(alpha: 0.85)),
                      const SizedBox(width: Gap.xs + 2),
                      Text(
                        'Escrow-protected global marketplace',
                        style: AppText.bodySm.copyWith(color: AppColors.onPrimary.withValues(alpha: 0.85)),
                      ),
                    ],
                  ),
                  const SizedBox(height: Gap.lg),
                  SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: FilledButton(
                      onPressed: () => Navigator.pushReplacementNamed(context, Routes.onboarding),
                      style: FilledButton.styleFrom(
                        backgroundColor: AppColors.surfaceLowest,
                        foregroundColor: AppColors.primary,
                        shape: const StadiumBorder(),
                        textStyle: AppText.labelLg.copyWith(fontSize: 15),
                      ),
                      child: const Text('Get Started'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
