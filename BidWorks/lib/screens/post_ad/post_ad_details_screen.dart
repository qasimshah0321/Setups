import 'package:flutter/material.dart';

import '../../app/routes.dart';
import '../../data/mock_data.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';
import '../../widgets/common.dart';

/// Post Ad step 2: category-specific fields and photos.
class PostAdDetailsScreen extends StatefulWidget {
  const PostAdDetailsScreen({super.key});

  @override
  State<PostAdDetailsScreen> createState() => _PostAdDetailsScreenState();
}

class _PostAdDetailsScreenState extends State<PostAdDetailsScreen> {
  bool _cleanTitle = true;
  final List<String> _photos = [Img.vespa, Img.vespa];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const StepHeader(step: 2, total: 4),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(Gap.page),
                children: [
                  const Align(
                    alignment: Alignment.centerLeft,
                    child: Pill('Vehicles › Motorcycles & Scooters', fg: AppColors.primary),
                  ),
                  const SizedBox(height: Gap.sm),
                  Text('Listing details & photos', style: AppText.headlineLg),
                  const SizedBox(height: Gap.lg),
                  SurfaceCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        const LabeledField(label: 'Listing title', initialValue: '2022 Vespa Primavera 150'),
                        const SizedBox(height: Gap.lg),
                        const Row(
                          children: [
                            Expanded(
                              child: LabeledField(label: 'Year', initialValue: '2022', keyboardType: TextInputType.number),
                            ),
                            SizedBox(width: Gap.md),
                            Expanded(
                              child: LabeledField(
                                label: 'Mileage (mi)',
                                initialValue: '1840',
                                keyboardType: TextInputType.number,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: Gap.lg),
                        const LabeledDropdown(label: 'Condition', items: ['Like New', 'Excellent', 'Good', 'Fair']),
                        const SizedBox(height: Gap.md),
                        Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text('Clean title in hand', style: AppText.labelLg),
                                  Text('Verified ownership speeds up buyer trust', style: AppText.bodySm),
                                ],
                              ),
                            ),
                            Switch(
                              value: _cleanTitle,
                              activeTrackColor: AppColors.primary,
                              onChanged: (v) => setState(() => _cleanTitle = v),
                            ),
                          ],
                        ),
                        const SizedBox(height: Gap.md),
                        const LabeledField(
                          label: 'Description',
                          maxLines: 3,
                          initialValue:
                              'Garage-kept 2022 Vespa Primavera 150 in Sage Green with 1,500-mile dealer service completed.',
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: Gap.xl),
                  SectionTitle(
                    'Photos (${_photos.length} / 8)',
                    trailing: Text('First photo is cover', style: AppText.bodySm),
                  ),
                  const SizedBox(height: Gap.sm),
                  GridView.count(
                    crossAxisCount: 3,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    mainAxisSpacing: Gap.sm,
                    crossAxisSpacing: Gap.sm,
                    children: [
                      if (_photos.length < 8)
                        Material(
                          color: AppColors.secondaryContainer,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(Radii.base),
                            side: const BorderSide(color: AppColors.primary),
                          ),
                          child: InkWell(
                            borderRadius: BorderRadius.circular(Radii.base),
                            onTap: () => setState(() => _photos.add(Img.vespa)),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Icon(Icons.add_a_photo_outlined, color: AppColors.primary),
                                const SizedBox(height: Gap.xs),
                                Text('Click to upload', style: AppText.labelSm.copyWith(color: AppColors.primary)),
                              ],
                            ),
                          ),
                        ),
                      for (var i = 0; i < _photos.length; i++)
                        Stack(
                          fit: StackFit.expand,
                          children: [
                            AppImage(_photos[i], radius: Radii.base),
                            if (i == 0)
                              Positioned(
                                left: Gap.xs,
                                bottom: Gap.xs,
                                child: Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                  decoration: BoxDecoration(
                                    color: AppColors.inverseSurface.withValues(alpha: 0.8),
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: Text('Cover', style: AppText.labelSm.copyWith(color: AppColors.inverseOnSurface)),
                                ),
                              ),
                            Positioned(
                              right: Gap.xs,
                              top: Gap.xs,
                              child: GestureDetector(
                                onTap: () => setState(() => _photos.removeAt(i)),
                                child: Container(
                                  decoration: BoxDecoration(
                                    color: AppColors.inverseSurface.withValues(alpha: 0.7),
                                    shape: BoxShape.circle,
                                  ),
                                  padding: const EdgeInsets.all(2),
                                  child: const Icon(Icons.close, size: 14, color: AppColors.inverseOnSurface),
                                ),
                              ),
                            ),
                          ],
                        ),
                    ],
                  ),
                  const SizedBox(height: Gap.md),
                  SurfaceCard(
                    color: AppColors.secondaryContainer,
                    borderColor: AppColors.primaryContainer,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(Icons.lightbulb_outline, color: AppColors.primary),
                        const SizedBox(width: Gap.md),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Tips for great photos', style: AppText.labelLg),
                              const SizedBox(height: 2),
                              Text(
                                'Shoot in natural daylight, include at least 4 angles, and show the odometer or serial label clearly.',
                                style: AppText.bodySm,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            BottomActionBar(
              child: PrimaryButton('Continue', onPressed: () => Navigator.pushNamed(context, Routes.postAdPricing)),
            ),
          ],
        ),
      ),
    );
  }
}
