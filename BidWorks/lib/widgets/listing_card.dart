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
      onTap: () => Navigator.pushNamed(context, Routes.listingDetail, arguments: listing),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AspectRatio(aspectRatio: 4 / 3, child: AppImage(listing.image)),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(Gap.sm),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(money(listing.price), style: AppText.headlineSm),
                  const SizedBox(height: 2),
                  Text(listing.title, maxLines: 2, overflow: TextOverflow.ellipsis, style: AppText.bodyMd),
                  const Spacer(),
                  Row(
                    children: [
                      Expanded(
                        child: Text(listing.location, overflow: TextOverflow.ellipsis, style: AppText.bodySm),
                      ),
                      Text(
                        listing.isFixed ? 'Fixed' : '${listing.bids} bids',
                        style: AppText.labelSm.copyWith(
                          color: listing.isFixed ? AppColors.onSurfaceVariant : AppColors.primary,
                        ),
                      ),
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
                    child: Pill('${listing.bids} bids', bg: AppColors.primary, fg: AppColors.onPrimary),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(Gap.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(money(listing.price), style: AppText.headlineSm),
                  const SizedBox(height: 2),
                  Text(listing.title, overflow: TextOverflow.ellipsis, style: AppText.bodyMd),
                  const SizedBox(height: 2),
                  Text(listing.location, style: AppText.bodySm),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
