import 'package:flutter/material.dart';

import '../../app/routes.dart';
import '../../data/mock_data.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';
import '../../widgets/common.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final _controller = PageController();
  int _page = 0;

  static const _slides = [
    (
      Img.onboarding1,
      'Bid. Buy. Sell.',
      'Post vehicles, electronics, property, or services and receive competitive bids in minutes.',
    ),
    (
      Img.onboarding2,
      'Trusted Marketplace',
      'Verified identities, transparent seller ratings, and escrow-protected payments on every order.',
    ),
    (
      Img.onboarding3,
      'Fast & Simple Deals',
      'Chat directly with buyers or freelancers, confirm delivery, and release funds with one tap.',
    ),
  ];

  /// New users continue into sign-up (account type, then OTP), as in the Stitch flow.
  /// Returning users can switch to Sign In from the account type screen.
  void _finish() => Navigator.pushReplacementNamed(context, Routes.accountType);

  void _next() {
    if (_page == _slides.length - 1) return _finish();
    _controller.nextPage(duration: const Duration(milliseconds: 250), curve: Curves.easeOut);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surfaceLowest,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(Gap.page, Gap.sm, Gap.sm, 0),
              child: Row(
                children: [
                  Container(
                    width: 32,
                    height: 32,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(color: AppColors.primary, borderRadius: BorderRadius.circular(Radii.sm)),
                    child: Text('B', style: AppText.labelLg.copyWith(color: AppColors.onPrimary)),
                  ),
                  const SizedBox(width: Gap.sm),
                  Text('BidWorks', style: AppText.headlineSm),
                  const Spacer(),
                  TextButton(
                    onPressed: _finish,
                    child: Text('Skip', style: AppText.labelLg.copyWith(color: AppColors.onSurfaceVariant)),
                  ),
                ],
              ),
            ),
            Expanded(
              child: PageView.builder(
                controller: _controller,
                itemCount: _slides.length,
                onPageChanged: (i) => setState(() => _page = i),
                itemBuilder: (_, i) {
                  final (img, title, body) = _slides[i];
                  return Padding(
                    padding: const EdgeInsets.all(Gap.page),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            color: AppColors.secondaryContainer,
                            borderRadius: BorderRadius.circular(Radii.lg),
                          ),
                          clipBehavior: Clip.antiAlias,
                          child: AspectRatio(aspectRatio: 4 / 3, child: AppImage(img)),
                        ),
                        const SizedBox(height: Gap.section),
                        Text(title, textAlign: TextAlign.center, style: AppText.displayLg),
                        const SizedBox(height: Gap.md),
                        Text(
                          body,
                          textAlign: TextAlign.center,
                          style: AppText.bodyLg.copyWith(color: AppColors.onSurfaceVariant),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(Gap.page, 0, Gap.page, Gap.lg),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      for (var i = 0; i < _slides.length; i++)
                        AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          margin: const EdgeInsets.symmetric(horizontal: 3),
                          width: i == _page ? 24 : 8,
                          height: 8,
                          decoration: BoxDecoration(
                            color: i == _page ? AppColors.primary : AppColors.outlineVariant,
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: Gap.xl),
                  PrimaryButton(_page == _slides.length - 1 ? 'Get Started' : 'Continue', onPressed: _next),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
