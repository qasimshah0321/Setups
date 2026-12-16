import 'package:flutter/material.dart';

import '../../data/mock_data.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';
import '../../widgets/common.dart';

class MyReviewsScreen extends StatelessWidget {
  const MyReviewsScreen({super.key});

  static const _breakdown = [(5, 37), (4, 4), (3, 1), (2, 0), (1, 0)];

  @override
  Widget build(BuildContext context) {
    const total = 42;
    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const TopBar(title: 'My Reviews'),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(Gap.page),
                children: [
                  SurfaceCard(
                    child: Row(
                      children: [
                        Column(
                          children: [
                            Text('4.9', style: AppText.displayLg.copyWith(fontSize: 40)),
                            Row(
                              children: [
                                for (var i = 0; i < 5; i++) const Icon(Icons.star, size: 16, color: AppColors.warning),
                              ],
                            ),
                            const SizedBox(height: Gap.xs),
                            Text('$total reviews', style: AppText.bodySm),
                          ],
                        ),
                        const SizedBox(width: Gap.xl),
                        Expanded(
                          child: Column(
                            children: [
                              for (final (stars, count) in _breakdown)
                                Padding(
                                  padding: const EdgeInsets.symmetric(vertical: 3),
                                  child: Row(
                                    children: [
                                      SizedBox(width: 12, child: Text('$stars', style: AppText.labelSm)),
                                      const SizedBox(width: Gap.sm),
                                      Expanded(
                                        child: ClipRRect(
                                          borderRadius: BorderRadius.circular(8),
                                          child: LinearProgressIndicator(
                                            value: count / total,
                                            minHeight: 8,
                                            color: AppColors.warning,
                                            backgroundColor: AppColors.surfaceContainer,
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: Gap.sm),
                                      SizedBox(
                                        width: 24,
                                        child: Text('$count', textAlign: TextAlign.end, style: AppText.bodySm),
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
                  const SizedBox(height: Gap.md),
                  for (final r in ActivityData.reviews)
                    Padding(
                      padding: const EdgeInsets.only(bottom: Gap.md),
                      child: SurfaceCard(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Avatar(initials: r.initials, size: 36, color: r.color),
                                const SizedBox(width: Gap.md),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(r.name, style: AppText.titleMd),
                                      Text(r.date, style: AppText.bodySm),
                                    ],
                                  ),
                                ),
                                const Icon(Icons.star, size: 16, color: AppColors.warning),
                                const SizedBox(width: 2),
                                Text(r.rating.toStringAsFixed(1), style: AppText.labelLg),
                              ],
                            ),
                            const SizedBox(height: Gap.md),
                            Text(r.text, style: AppText.bodyMd.copyWith(color: AppColors.onSurfaceVariant)),
                          ],
                        ),
                      ),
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
