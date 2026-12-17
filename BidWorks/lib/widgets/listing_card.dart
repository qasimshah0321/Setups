import 'package:flutter/material.dart';

import '../app/routes.dart';
import '../data/mock_data.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import 'common.dart';

/// Grid card: 4:3 photo, price, title, location and bid count.
class ListingGridCard extends StatelessWidget {
  const ListingGridCard(this.listing, {super.key});

  final Listing listing;

  @override
  Widget build(BuildContext context) {
    return SurfaceCard(
      padding: EdgeInsets.zero,
      elevated: true,
      onTap: () => Navigator.pushNamed(context, Routes.listingDetail, arguments: listing),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AspectRatio(
            aspectRatio: 4 / 3,
            child: Stack(
              fit: StackFit.expand,
              children: [
                AppImage(listing.image),
                if (listing.isMine) const Positioned(top: Gap.sm, left: Gap.sm, child: YourListingTag()),
              ],
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(Gap.sm),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(money(listing.price), style: AppText.price(18).copyWith(color: AppColors.onSurface)),
                  const SizedBox(height: 2),
                  Text(listing.title, maxLines: 2, overflow: TextOverflow.ellipsis, style: AppText.bodyMd.copyWith(height: 1.3)),
                  const Spacer(),
                  Row(
                    children: [
                      Expanded(
                        child: Text(listing.location, overflow: TextOverflow.ellipsis, style: AppText.bodySm),
                      ),
                      BidCount(listing),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Horizontal "featured deal" card: 16:9 photo with a bids badge.
class FeaturedCard extends StatelessWidget {
  const FeaturedCard(this.listing, {super.key});

  final Listing listing;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 256,
      child: SurfaceCard(
        padding: EdgeInsets.zero,
        elevated: true,
        onTap: () => Navigator.pushNamed(context, Routes.listingDetail, arguments: listing),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            AspectRatio(
              aspectRatio: 16 / 9,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  AppImage(listing.image),
                  Positioned(
                    top: Gap.sm,
                    left: Gap.sm,
                    child: Pill('${listing.bids} bids', icon: Icons.gavel, bg: AppColors.primary, fg: AppColors.onPrimary),
                  ),
                  if (listing.isMine) const Positioned(top: Gap.sm, right: Gap.sm, child: YourListingTag()),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(Gap.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(money(listing.price), style: AppText.price(18).copyWith(color: AppColors.onSurface)),
                  const SizedBox(height: 2),
                  Text(listing.title, maxLines: 1, overflow: TextOverflow.ellipsis, style: AppText.bodyMd),
                  const SizedBox(height: Gap.xs),
                  Row(
                    children: [
                      const Icon(Icons.location_on_outlined, size: 14, color: AppColors.onSurfaceVariant),
                      const SizedBox(width: 2),
                      Expanded(child: Text(listing.location, maxLines: 1, overflow: TextOverflow.ellipsis, style: AppText.bodySm)),
                    ],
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

/// "6 bids" in brand blue with a gavel, or a neutral "Fixed price".
class BidCount extends StatelessWidget {
  const BidCount(this.listing, {super.key});

  final Listing listing;

  @override
  Widget build(BuildContext context) {
    final fixed = listing.isFixed;
    final color = fixed ? AppColors.onSurfaceVariant : AppColors.primary;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(fixed ? Icons.sell_outlined : Icons.gavel, size: 13, color: color),
        const SizedBox(width: 3),
        Text(fixed ? 'Fixed' : '${listing.bids} bids', style: AppText.labelSm.copyWith(color: color)),
      ],
    );
  }
}

/// Marks the signed-in user's own listings so they aren't mistaken for something to bid on.
class YourListingTag extends StatelessWidget {
  const YourListingTag({super.key});

  @override
  Widget build(BuildContext context) =>
      const Pill('Your listing', icon: Icons.person_outline, bg: AppColors.inverseSurface, fg: AppColors.inverseOnSurface);
}
