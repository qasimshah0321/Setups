import 'package:flutter/material.dart';

import '../../app/routes.dart';
import '../../data/mock_data.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';
import '../../widgets/common.dart';

/// Post Ad step 3: price, minimum bid and location.
class PostAdPricingScreen extends StatefulWidget {
  const PostAdPricingScreen({super.key});

  @override
  State<PostAdPricingScreen> createState() => _PostAdPricingScreenState();
}

class _PostAdPricingScreenState extends State<PostAdPricingScreen> {
  final _price = TextEditingController(text: '3650');
  final _minBid = TextEditingController(text: '3200');

  double get _payout => (double.tryParse(_price.text) ?? 0) * 0.95;

  @override
  void dispose() {
    _price.dispose();
    _minBid.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const StepHeader(step: 3, total: 4),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(Gap.page),
                children: [
                  Text('Set price & location', style: AppText.headlineLg),
                  const SizedBox(height: Gap.xs),
                  Text(
                    'Set your asking price and confirm where buyers can inspect or pick up.',
                    style: AppText.bodyMd.copyWith(color: AppColors.onSurfaceVariant),
                  ),
                  const SizedBox(height: Gap.lg),
                  SurfaceCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        LabeledField(
                          label: 'Asking price',
                          controller: _price,
                          prefix: r'$',
                          keyboardType: TextInputType.number,
                          onChanged: (_) => setState(() {}),
                        ),
                        const SizedBox(height: Gap.lg),
                        LabeledField(
                          label: 'Minimum acceptable bid (optional)',
                          controller: _minBid,
                          prefix: r'$',
                          keyboardType: TextInputType.number,
                        ),
                        const SizedBox(height: Gap.lg),
                        Container(
                          padding: const EdgeInsets.all(Gap.md),
                          decoration: BoxDecoration(
                            color: AppColors.surfaceLow,
                            borderRadius: BorderRadius.circular(Radii.base),
                          ),
                          child: Row(
                            children: [
                              Expanded(child: Text('Estimated payout after 5% escrow fee', style: AppText.bodySm)),
                              Text(
                                money(_payout, cents: true),
                                style: AppText.headlineSm.copyWith(color: AppColors.primary),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: Gap.xl),
                  Row(
                    children: [
                      Expanded(child: Text('Confirm location', style: AppText.headlineSm)),
                      TextButton.icon(
                        onPressed: () => showComingSoon(context, 'Location services'),
                        icon: const Icon(Icons.my_location, size: 16),
                        label: Text('Use current', style: AppText.labelMd),
                      ),
                    ],
                  ),
                  SurfaceCard(
                    padding: EdgeInsets.zero,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Container(
                          height: 128,
                          color: AppColors.secondaryContainer,
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              CustomPaint(size: Size.infinite, painter: _MapGridPainter()),
                              Container(
                                width: 40,
                                height: 40,
                                decoration: BoxDecoration(
                                  color: AppColors.primary,
                                  shape: BoxShape.circle,
                                  border: Border.all(color: AppColors.surfaceLowest, width: 3),
                                ),
                                child: const Icon(Icons.location_on, color: AppColors.onPrimary, size: 20),
                              ),
                              Positioned(
                                bottom: Gap.sm,
                                child: Pill('Approx. area shown', bg: AppColors.surfaceLowest, fg: AppColors.onSurfaceVariant),
                              ),
                            ],
                          ),
                        ),
                        const Padding(
                          padding: EdgeInsets.all(Gap.lg),
                          child: LabeledField(label: 'Neighborhood & City', initialValue: 'Pearl District, Portland, OR'),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            BottomActionBar(
              child: PrimaryButton('Review Listing', onPressed: () => Navigator.pushNamed(context, Routes.postAdReview)),
            ),
          ],
        ),
      ),
    );
  }
}

/// Simple street-grid backdrop for the map preview placeholder.
class _MapGridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()
      ..color = AppColors.primaryContainer
      ..strokeWidth = 6;
    for (var x = 20.0; x < size.width; x += 70) {
      canvas.drawLine(Offset(x, 0), Offset(x + 30, size.height), p);
    }
    for (var y = 24.0; y < size.height; y += 44) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y - 10), p);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
