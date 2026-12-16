import 'package:flutter/material.dart';

import '../../app/routes.dart';
import '../../data/mock_data.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';
import '../../widgets/common.dart';
import 'place_bid_sheet.dart';

class ListingDetailScreen extends StatefulWidget {
  const ListingDetailScreen({super.key, required this.listing});

  final Listing listing;

  @override
  State<ListingDetailScreen> createState() => _ListingDetailScreenState();
}

class _ListingDetailScreenState extends State<ListingDetailScreen> {
  final _gallery = PageController();
  int _photo = 0;
  bool _favorite = false;
  bool _expanded = false;

  static const _photoCount = 4;

  static const _specs = [
    ('Year', '2022'),
    ('Mileage', '1,840 mi'),
    ('Condition', 'Like New'),
    ('Brand', 'Vespa'),
    ('Engine', '150cc 4-Stroke'),
    ('Title', 'Clean'),
  ];

  @override
  void dispose() {
    _gallery.dispose();
    super.dispose();
  }

  void _go(int delta) {
    final target = (_photo + delta).clamp(0, _photoCount - 1);
    _gallery.animateToPage(target, duration: const Duration(milliseconds: 250), curve: Curves.easeOut);
  }

  @override
  Widget build(BuildContext context) {
    final l = widget.listing;
    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TopBar(
              title: 'Listing Details',
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  CircleIconButton(Icons.share_outlined, onTap: () => showComingSoon(context, 'Sharing')),
                  const SizedBox(width: Gap.sm),
                  CircleIconButton(
                    _favorite ? Icons.favorite : Icons.favorite_border,
                    onTap: () => setState(() => _favorite = !_favorite),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView(
                children: [
                  // Gallery (the export has one photo per listing, so it repeats)
                  AspectRatio(
                    aspectRatio: 4 / 3,
                    child: Stack(
                      children: [
                        PageView.builder(
                          controller: _gallery,
                          itemCount: _photoCount,
                          onPageChanged: (i) => setState(() => _photo = i),
                          itemBuilder: (_, _) => AppImage(l.image),
                        ),
                        Positioned(
                          left: Gap.md,
                          top: 0,
                          bottom: 0,
                          child: Center(child: _galleryArrow(Icons.chevron_left, () => _go(-1))),
                        ),
                        Positioned(
                          right: Gap.md,
                          top: 0,
                          bottom: 0,
                          child: Center(child: _galleryArrow(Icons.chevron_right, () => _go(1))),
                        ),
                        Positioned(
                          left: 0,
                          right: 0,
                          bottom: Gap.md,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              _darkPill(Row(
                                children: [
                                  for (var i = 0; i < _photoCount; i++)
                                    Container(
                                      margin: const EdgeInsets.symmetric(horizontal: 2),
                                      width: i == _photo ? 8 : 6,
                                      height: i == _photo ? 8 : 6,
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: AppColors.inverseOnSurface.withValues(alpha: i == _photo ? 1 : 0.5),
                                      ),
                                    ),
                                ],
                              )),
                            ],
                          ),
                        ),
                        Positioned(
                          right: Gap.md,
                          bottom: Gap.md,
                          child: _darkPill(Text(
                            '${_photo + 1} / $_photoCount',
                            style: AppText.labelSm.copyWith(color: AppColors.inverseOnSurface),
                          )),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(Gap.page),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Row(
                          children: [
                            Text(money(l.price), style: AppText.displayLg),
                            const Spacer(),
                            if (!l.isFixed)
                              const Pill('Accepting Bids', fg: AppColors.primary)
                            else
                              const Pill('Fixed price', bg: AppColors.surfaceLow, fg: AppColors.onSurfaceVariant),
                          ],
                        ),
                        const SizedBox(height: Gap.xs),
                        Text(l.title, style: AppText.headlineMd),
                        const SizedBox(height: Gap.xs),
                        Row(
                          children: [
                            const Icon(Icons.location_on_outlined, size: 16, color: AppColors.onSurfaceVariant),
                            const SizedBox(width: 2),
                            Expanded(child: Text('Pearl District, ${l.location} • Listed 2h ago', style: AppText.bodySm)),
                          ],
                        ),
                        const SizedBox(height: Gap.lg),
                        // Seller card
                        SurfaceCard(
                          padding: const EdgeInsets.all(Gap.md),
                          onTap: () => Navigator.pushNamed(context, Routes.reviews),
                          child: Row(
                            children: [
                              const Avatar(url: Img.avatar, size: 48),
                              const SizedBox(width: Gap.md),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        Text('Elena Vance', style: AppText.headlineSm),
                                        const SizedBox(width: Gap.sm),
                                        const Pill(
                                          'Verified',
                                          icon: Icons.verified,
                                          bg: AppColors.successContainer,
                                          fg: AppColors.onSuccessContainer,
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 2),
                                    Row(
                                      children: [
                                        const Icon(Icons.star, size: 14, color: AppColors.warning),
                                        const SizedBox(width: 2),
                                        Text('4.9 (42 reviews) • Member since 2021', style: AppText.bodySm),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              const Icon(Icons.chevron_right, color: AppColors.onSurfaceVariant),
                            ],
                          ),
                        ),
                        const SizedBox(height: Gap.xl),
                        Text('Specifications', style: AppText.headlineSm),
                        const SizedBox(height: Gap.sm),
                        GridView.count(
                          crossAxisCount: 2,
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          mainAxisSpacing: Gap.sm,
                          crossAxisSpacing: Gap.sm,
                          childAspectRatio: 2.8,
                          children: [for (final (k, v) in _specs) _statTile(k, v)],
                        ),
                        const SizedBox(height: Gap.xl),
                        Text('Description', style: AppText.headlineSm),
                        const SizedBox(height: Gap.sm),
                        Text(
                          'Garage-kept 2022 Vespa Primavera 150 in Sage Green with only 1,840 miles. Recently completed '
                          'the 1,500-mile dealer service with fresh synthetic oil, brake inspection, and new rear tire.',
                          style: AppText.bodyMd.copyWith(color: AppColors.onSurfaceVariant),
                        ),
                        if (_expanded) ...[
                          const SizedBox(height: Gap.sm),
                          Text(
                            "Includes factory color-matched top case, two original keys, owner's manual, and clean Oregon "
                            'title in hand. Zero drops or scratches. Available for local inspection in Pearl District.',
                            style: AppText.bodyMd.copyWith(color: AppColors.onSurfaceVariant),
                          ),
                        ],
                        Align(
                          alignment: Alignment.centerLeft,
                          child: TextButton(
                            style: TextButton.styleFrom(padding: EdgeInsets.zero),
                            onPressed: () => setState(() => _expanded = !_expanded),
                            child: Text(
                              _expanded ? 'Show less' : 'Read more',
                              style: AppText.labelLg.copyWith(color: AppColors.primary),
                            ),
                          ),
                        ),
                        const SizedBox(height: Gap.sm),
                        SurfaceCard(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Row(
                                children: [
                                  Expanded(child: Text('Bids summary', style: AppText.headlineSm)),
                                  Text('Updated 5m ago', style: AppText.bodySm),
                                ],
                              ),
                              const SizedBox(height: Gap.md),
                              Row(
                                children: [
                                  Expanded(child: _statTile('Total bids', '${l.bids ?? 0}', big: true)),
                                  const SizedBox(width: Gap.sm),
                                  Expanded(child: _statTile('Average bid', money((l.price * 0.953).round()), big: true)),
                                ],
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
              child: Row(
                children: [
                  Expanded(
                    child: SecondaryButton(
                      'Message',
                      icon: Icons.chat_bubble_outline,
                      onPressed: () => Navigator.pushNamed(context, Routes.chatThread),
                    ),
                  ),
                  const SizedBox(width: Gap.md),
                  Expanded(
                    child: PrimaryButton(
                      l.isFixed ? 'Buy Now' : 'Place Bid',
                      onPressed: () => l.isFixed
                          ? Navigator.pushNamed(context, Routes.checkout)
                          : showPlaceBidSheet(context, l),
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

  Widget _galleryArrow(IconData icon, VoidCallback onTap) => Material(
        color: AppColors.surfaceLowest.withValues(alpha: 0.9),
        shape: const CircleBorder(),
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: onTap,
          child: SizedBox(width: 32, height: 32, child: Icon(icon, size: 20)),
        ),
      );

  Widget _darkPill(Widget child) => Container(
        padding: const EdgeInsets.symmetric(horizontal: Gap.sm, vertical: Gap.xs),
        decoration: BoxDecoration(
          color: AppColors.inverseSurface.withValues(alpha: 0.8),
          borderRadius: BorderRadius.circular(99),
        ),
        child: child,
      );

  Widget _statTile(String label, String value, {bool big = false}) => Container(
        padding: const EdgeInsets.symmetric(horizontal: Gap.md, vertical: Gap.sm),
        decoration: BoxDecoration(color: AppColors.surfaceLow, borderRadius: BorderRadius.circular(Radii.base)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(label, style: AppText.bodySm),
            Text(value, style: big ? AppText.headlineMd : AppText.labelLg),
          ],
        ),
      );
}
