import 'package:flutter/material.dart';

import '../../app/routes.dart';
import '../../data/mock_data.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';
import '../../widgets/common.dart';
import '../../widgets/listing_card.dart';
import '../main_shell.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _category = 0;

  String get _greeting {
    final h = DateTime.now().hour;
    if (h < 12) return 'Good morning,';
    if (h < 18) return 'Good afternoon,';
    return 'Good evening,';
  }

  @override
  Widget build(BuildContext context) {
    void toExplore() => MainShell.goTo(context, ShellTab.explore);

    return SafeArea(
      bottom: false,
      child: ListView(
        padding: const EdgeInsets.only(bottom: Gap.xl),
        children: [
          // Greeting header
          Padding(
            padding: const EdgeInsets.fromLTRB(Gap.page, Gap.md, Gap.page, Gap.sm),
            child: Row(
              children: [
                const Avatar(url: Img.avatar, size: 44),
                const SizedBox(width: Gap.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(_greeting, style: AppText.bodySm),
                      Text(MockData.userName, style: AppText.headlineMd),
                    ],
                  ),
                ),
                CircleIconButton(
                  Icons.notifications_outlined,
                  onTap: () => Navigator.pushNamed(context, Routes.notifications),
                  badge: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    constraints: const BoxConstraints(minWidth: 16, minHeight: 16),
                    decoration: BoxDecoration(color: AppColors.error, borderRadius: BorderRadius.circular(8)),
                    alignment: Alignment.center,
                    child: Text('3', style: AppText.labelSm.copyWith(color: AppColors.onPrimary, fontSize: 10)),
                  ),
                ),
              ],
            ),
          ),
          // Search bar
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: Gap.page, vertical: Gap.sm),
            child: _SearchBar(onTap: toExplore),
          ),
          const SizedBox(height: Gap.sm),
          // Category chips
          SizedBox(
            height: 36,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: Gap.page),
              itemCount: MockData.categories.length,
              separatorBuilder: (_, _) => const SizedBox(width: Gap.sm),
              itemBuilder: (_, i) {
                final (label, icon) = MockData.categories[i];
                final active = i == _category;
                return GestureDetector(
                  onTap: () {
                    setState(() => _category = i);
                    toExplore();
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: Gap.md),
                    decoration: BoxDecoration(
                      color: active ? AppColors.primary : AppColors.surfaceLowest,
                      borderRadius: BorderRadius.circular(99),
                      border: Border.all(color: active ? AppColors.primary : AppColors.outlineVariant),
                    ),
                    child: Row(
                      children: [
                        Icon(icon, size: 16, color: active ? AppColors.onPrimary : AppColors.onSurface),
                        const SizedBox(width: Gap.xs),
                        Text(
                          label,
                          style: AppText.labelMd.copyWith(color: active ? AppColors.onPrimary : AppColors.onSurface),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: Gap.xl),
          // Featured brands
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: Gap.page),
            child: SectionTitle('Featured brands', action: 'See all', onAction: toExplore),
          ),
          const SizedBox(height: Gap.sm),
          SizedBox(
            height: 84,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: Gap.page),
              itemCount: MockData.brands.length,
              separatorBuilder: (_, _) => const SizedBox(width: Gap.sm),
              itemBuilder: (_, i) {
                final (name, icon) = MockData.brands[i];
                return SizedBox(
                  width: 96,
                  child: SurfaceCard(
                    onTap: toExplore,
                    padding: const EdgeInsets.all(Gap.md),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(icon, color: AppColors.primary),
                        const SizedBox(height: Gap.xs),
                        Text(name, style: AppText.labelMd),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: Gap.xl),
          // Featured deals
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: Gap.page),
            child: SectionTitle(
              'Featured deals',
              trailing: const Pill('Hot Bids', bg: AppColors.tertiaryContainer, fg: AppColors.onTertiaryContainer),
            ),
          ),
          const SizedBox(height: Gap.sm),
          SizedBox(
            height: 232,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: Gap.page),
              itemCount: MockData.featured.length,
              separatorBuilder: (_, _) => const SizedBox(width: Gap.md),
              itemBuilder: (_, i) => FeaturedCard(MockData.featured[i]),
            ),
          ),
          const SizedBox(height: Gap.xl),
          // Browse marketplace grid
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: Gap.page),
            child: Column(
              children: [
                SectionTitle('Browse marketplace', action: 'View all', onAction: toExplore),
                const SizedBox(height: Gap.sm),
                GridView.count(
                  crossAxisCount: 2,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  mainAxisSpacing: Gap.sm,
                  crossAxisSpacing: Gap.sm,
                  childAspectRatio: 0.68,
                  children: [for (final l in MockData.browse) ListingGridCard(l)],
                ),
                const SizedBox(height: Gap.xl),
                // My listings
                SectionTitle('My listings', trailing: Text('2 active', style: AppText.bodySm)),
                const SizedBox(height: Gap.sm),
                SurfaceCard(
                  padding: const EdgeInsets.all(Gap.md),
                  onTap: () => Navigator.pushNamed(context, Routes.listingDetail, arguments: MockData.breville),
                  child: Row(
                    children: [
                      AppImage(MockData.breville.image, width: 48, height: 48, radius: Radii.sm),
                      const SizedBox(width: Gap.md),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(MockData.breville.title, overflow: TextOverflow.ellipsis, style: AppText.titleMd),
                            Text('\$940 • 24 views', style: AppText.bodySm),
                          ],
                        ),
                      ),
                      Pill.status(Status.live),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SearchBar extends StatelessWidget {
  const _SearchBar({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surfaceLowest,
      shape: const StadiumBorder(side: BorderSide(color: AppColors.outlineVariant)),
      child: InkWell(
        customBorder: const StadiumBorder(),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(Gap.md, Gap.xs, Gap.xs, Gap.xs),
          child: Row(
            children: [
              const Icon(Icons.search, size: 20, color: AppColors.onSurfaceVariant),
              const SizedBox(width: Gap.sm),
              Expanded(
                child: Text(
                  'Search vehicles, tech, services...',
                  style: AppText.bodyMd.copyWith(color: AppColors.onSurfaceVariant),
                ),
              ),
              Container(
                width: 36,
                height: 36,
                decoration: const BoxDecoration(color: AppColors.secondaryContainer, shape: BoxShape.circle),
                child: const Icon(Icons.tune, size: 18, color: AppColors.primary),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
