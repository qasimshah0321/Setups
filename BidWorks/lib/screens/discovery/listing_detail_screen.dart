import 'package:flutter/material.dart';

import '../../app/routes.dart';
import '../../data/mock_data.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';
import '../../widgets/common.dart';
import '../main_shell.dart';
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
    final s = l.seller;
    final paragraphs = l.description.split('\n\n');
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
                  CircleIconButton(Icons.share_outlined, tooltip: 'Share', onTap: () => showComingSoon(context, 'Sharing')),
                  const SizedBox(width: Gap.sm),
                  CircleIconButton(
                    _favorite ? Icons.favorite : Icons.favorite_border,
                    tooltip: _favorite ? 'Remove from saved' : 'Save',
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
                          child: Center(child: _galleryArrow(Icons.chevron_left, 'Previous photo', _photo == 0 ? null : () => _go(-1))),
                        ),
                        Positioned(
                          right: Gap.md,
                          top: 0,
                          bottom: 0,
                          child: Center(child: _galleryArrow(Icons.chevron_right, 'Next photo', _photo == _photoCount - 1 ? null : () => _go(1))),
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
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(l.isFixed ? 'Price' : 'Asking price', style: AppText.bodySm),
                                Text(money(l.price), style: AppText.price(32).copyWith(color: AppColors.onSurface)),
                              ],
                            ),
                            const Spacer(),
                            if (!l.isFixed)
                              Pill('Accepting Bids', icon: Icons.gavel, bg: AppColors.bidContainer, fg: AppColors.onBidContainer)
                            else
                              Pill('Fixed price', bg: AppColors.surfaceLow, fg: AppColors.onSurfaceVariant),
                          ],
                        ),
                        const SizedBox(height: Gap.xs),
                        Text(l.title, style: AppText.headlineMd),
                        const SizedBox(height: Gap.xs),
                        Row(
                          children: [
                            const Icon(Icons.location_on_outlined, size: 16, color: AppColors.onSurfaceVariant),
                            const SizedBox(width: 2),
                            Expanded(child: Text('${l.location} • Listed ${l.listedAgo}', style: AppText.bodySm)),
                          ],
                        ),
                        const SizedBox(height: Gap.lg),
                        // Seller card
                        SurfaceCard(
                          padding: const EdgeInsets.all(Gap.md),
                          onTap: () => Navigator.pushNamed(context, Routes.reviews),
                          child: Row(
                            children: [
                              Avatar(url: s.avatar, initials: s.initials, size: 48),
                              const SizedBox(width: Gap.md),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        Flexible(
                                          child: Text(l.isMine ? '${s.name} (you)' : s.name,
                                              style: AppText.headlineSm, maxLines: 1, overflow: TextOverflow.ellipsis),
                                        ),
                                        if (s.verified) ...[
                                          const SizedBox(width: Gap.sm),
                                          Pill(
                                            'Verified',
                                            icon: Icons.verified,
                                            bg: AppColors.successContainer,
                                            fg: AppColors.onSuccessContainer,
                                          ),
                                        ],
                                      ],
                                    ),
                                    const SizedBox(height: 2),
                                    Row(
                                      children: [
                                        const Icon(Icons.star, size: 14, color: AppColors.warning),
                                        const SizedBox(width: 2),
                                        Flexible(
                                          child: Text('${s.rating} (${s.reviews} reviews) • Member since ${s.since}',
                                              style: AppText.bodySm, maxLines: 1, overflow: TextOverflow.ellipsis),
                                        ),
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
                          children: [for (final (k, v) in l.specs) _statTile(k, v)],
                        ),
                        const SizedBox(height: Gap.xl),
                        Text('Description', style: AppText.headlineSm),
                        const SizedBox(height: Gap.sm),
                        Text(paragraphs.first, style: AppText.bodyMd.copyWith(color: AppColors.onSurfaceVariant)),
                        if (_expanded)
                          for (final p in paragraphs.skip(1)) ...[
                            const SizedBox(height: Gap.sm),
                            Text(p, style: AppText.bodyMd.copyWith(color: AppColors.onSurfaceVariant)),
                          ],
                        if (paragraphs.length > 1)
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
                        if (!l.isFixed)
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
              child: l.isMine ? _ownerActions(l) : Row(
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
                      icon: l.isFixed ? null : Icons.gavel,
                      color: l.isFixed ? AppColors.primary : AppColors.bid,
                      foreground: l.isFixed ? AppColors.onPrimary : AppColors.onBid,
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

  /// Your own listing: you can't bid on or message yourself, so offer the seller's next steps.
  Widget _ownerActions(Listing l) => Row(
        children: [
          Expanded(
            child: SecondaryButton('Edit listing', icon: Icons.edit_outlined,
                onPressed: () => Navigator.pushNamed(context, Routes.postAdDetails)),
          ),
          const SizedBox(width: Gap.md),
          Expanded(
            child: PrimaryButton(l.isFixed ? 'Mark as sold' : 'Review bids',
                onPressed: () => l.isFixed
                    ? showComingSoon(context, 'Mark as sold')
                    : MainShell.goTo(context, ShellTab.myAds)),
          ),
        ],
      );

  /// 40px touch target (32px visual) that fades out at the first/last photo.
  Widget _galleryArrow(IconData icon, String label, VoidCallback? onTap) => AnimatedOpacity(
        opacity: onTap == null ? 0 : 1,
        duration: const Duration(milliseconds: 150),
        child: Tooltip(
          message: label,
          child: Semantics(
            button: true,
            label: label,
            child: InkResponse(
              onTap: onTap,
              radius: 22,
              child: SizedBox(
                width: 40,
                height: 40,
                child: Center(
                  child: Container(
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                      color: AppColors.surfaceLowest.withValues(alpha: 0.92),
                      shape: BoxShape.circle,
                      boxShadow: [BoxShadow(color: AppColors.scrim.withValues(alpha: 0.15), blurRadius: 6)],
                    ),
                    child: Icon(icon, size: 20, color: AppColors.onSurface),
                  ),
                ),
              ),
            ),
          ),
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
