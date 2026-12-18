import 'package:flutter/material.dart';

/// One selectable colour scheme. Only brand and bidding colours change between
/// schemes; neutrals and status colours (success, error, warning) are shared so
/// every scheme keeps the same meaning and accessibility.
class AppPalette {
  const AppPalette({
    required this.id,
    required this.name,
    required this.description,
    required this.primary,
    required this.primaryDeep,
    required this.primaryContainer,
    required this.onPrimaryContainer,
    required this.secondaryContainer,
    required this.onSecondaryContainer,
    required this.bid,
    required this.onBid,
    required this.bidContainer,
    required this.onBidContainer,
    required this.bidText,
  });

  final String id;
  final String name;
  final String description;

  /// Brand: navigation, links, primary buttons, money totals.
  final Color primary;

  /// Deep end of the brand gradient (splash, logo, Post Ad).
  final Color primaryDeep;
  final Color primaryContainer;
  final Color onPrimaryContainer;

  /// Light brand tint for chips, selected rows and icon backgrounds.
  final Color secondaryContainer;
  final Color onSecondaryContainer;

  /// Bidding accent: Place Bid, bid badges, Hot Bids.
  final Color bid;
  final Color onBid;
  final Color bidContainer;
  final Color onBidContainer;

  /// Bid colour for text on white (the solid bid colour may be too light).
  final Color bidText;

  LinearGradient get gradient => LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [primaryDeep, primary],
      );
}

/// The schemes users can pick in Settings > Appearance.
/// Every text/background pair in each scheme meets WCAG AA (4.5:1).
abstract final class AppPalettes {
  /// US marketplace convention (eBay, Facebook Marketplace, Amazon):
  /// trust blue with an auction-gold bid button.
  static const marketplaceBlue = AppPalette(
    id: 'blue',
    name: 'Marketplace Blue',
    description: 'Trusted blue with auction-gold bidding',
    primary: Color(0xFF0A58CA),
    primaryDeep: Color(0xFF0B1F3A),
    primaryContainer: Color(0xFFD6E4FF),
    onPrimaryContainer: Color(0xFF0B2A5C),
    secondaryContainer: Color(0xFFE8F0FE),
    onSecondaryContainer: Color(0xFF0B3D91),
    bid: Color(0xFFFFC83D),
    onBid: Color(0xFF0B1F3A),
    bidContainer: Color(0xFFFFF4CC),
    onBidContainer: Color(0xFF6B4100),
    bidText: Color(0xFF8A5300),
  );

  static const royalIndigo = AppPalette(
    id: 'indigo',
    name: 'Royal Indigo',
    description: 'Premium indigo with a bold orange bid button',
    primary: Color(0xFF4F46E5),
    primaryDeep: Color(0xFF1E1B4B),
    primaryContainer: Color(0xFFE0E7FF),
    onPrimaryContainer: Color(0xFF312E81),
    secondaryContainer: Color(0xFFEEF2FF),
    onSecondaryContainer: Color(0xFF3730A3),
    bid: Color(0xFFC2410C),
    onBid: Color(0xFFFFFFFF),
    bidContainer: Color(0xFFFFEDD5),
    onBidContainer: Color(0xFF9A3412),
    bidText: Color(0xFFC2410C),
  );

  static const emerald = AppPalette(
    id: 'emerald',
    name: 'Emerald',
    description: 'Fresh green for a friendly local-deals feel',
    primary: Color(0xFF047857),
    primaryDeep: Color(0xFF022C22),
    primaryContainer: Color(0xFFD1FAE5),
    onPrimaryContainer: Color(0xFF064E3B),
    secondaryContainer: Color(0xFFECFDF5),
    onSecondaryContainer: Color(0xFF065F46),
    bid: Color(0xFFFFC83D),
    onBid: Color(0xFF111827),
    bidContainer: Color(0xFFFFF4CC),
    onBidContainer: Color(0xFF6B4100),
    bidText: Color(0xFF8A5300),
  );

  static const graphite = AppPalette(
    id: 'graphite',
    name: 'Graphite',
    description: 'Sleek black and gold, like premium resale apps',
    primary: Color(0xFF1F2937),
    primaryDeep: Color(0xFF030712),
    primaryContainer: Color(0xFFE5E7EB),
    onPrimaryContainer: Color(0xFF111827),
    secondaryContainer: Color(0xFFF3F4F6),
    onSecondaryContainer: Color(0xFF111827),
    bid: Color(0xFFFFC83D),
    onBid: Color(0xFF111827),
    bidContainer: Color(0xFFFFF4CC),
    onBidContainer: Color(0xFF6B4100),
    bidText: Color(0xFF8A5300),
  );

  static const all = [marketplaceBlue, royalIndigo, emerald, graphite];
  static const fallback = marketplaceBlue;

  static AppPalette byId(String? id) => all.firstWhere((p) => p.id == id, orElse: () => fallback);
}

/// Colour tokens used across the app.
///
/// Brand and bid tokens are getters that follow the active [AppPalette]
/// (changed through ThemeController); everything else is shared and constant.
abstract final class AppColors {
  /// The active scheme. Change it through ThemeController, which also
  /// saves the choice and rebuilds the app; setting this alone does neither.
  static AppPalette palette = AppPalettes.fallback;

  // Brand (per scheme)
  static Color get primary => palette.primary;
  static Color get primaryDeep => palette.primaryDeep;
  static Color get primaryContainer => palette.primaryContainer;
  static Color get onPrimaryContainer => palette.onPrimaryContainer;
  static Color get secondary => palette.onSecondaryContainer;
  static Color get secondaryContainer => palette.secondaryContainer;
  static Color get onSecondaryContainer => palette.onSecondaryContainer;
  static LinearGradient get brandGradient => palette.gradient;

  // Bidding (per scheme)
  static Color get bid => palette.bid;
  static Color get onBid => palette.onBid;
  static Color get bidContainer => palette.bidContainer;
  static Color get onBidContainer => palette.onBidContainer;
  static Color get bidText => palette.bidText;

  // Shared
  static const onPrimary = Color(0xFFFFFFFF);
  static const tertiary = Color(0xFF0F766E);
  static const tertiaryContainer = Color(0xFFCCFBF1);
  static const onTertiaryContainer = Color(0xFF115E59);
  static const error = Color(0xFFD93025);
  static const errorContainer = Color(0xFFFCE8E6);
  static const onErrorContainer = Color(0xFF8C1D18);

  static const success = Color(0xFF0E7C3A);
  static const successContainer = Color(0xFFDDF5E5);
  static const onSuccessContainer = Color(0xFF0B4F26);
  static const warning = Color(0xFFB45309);
  static const warningContainer = Color(0xFFFEF3C7);
  static const onWarningContainer = Color(0xFF78350F);

  static const surface = Color(0xFFF4F6F9);
  static const surfaceDim = Color(0xFFE3E7ED);
  static const surfaceLowest = Color(0xFFFFFFFF);
  static const surfaceLow = Color(0xFFEFF2F6);
  static const surfaceContainer = Color(0xFFE3E7ED);
  static const onSurface = Color(0xFF111827);
  static const onSurfaceVariant = Color(0xFF4B5563);
  static const outline = Color(0xFF6B7280);
  static const outlineVariant = Color(0xFFD5DAE1);
  static const inverseSurface = Color(0xFF111827);
  static const inverseOnSurface = Color(0xFFF4F6F9);
  static const scrim = Color(0xFF111827);
}

/// Spacing tokens from the design system.
abstract final class Gap {
  static const xs = 4.0;
  static const sm = 8.0;
  static const md = 12.0;
  static const lg = 16.0;
  static const xl = 24.0;
  static const section = 32.0;
  static const page = 16.0;
}

/// Corner radii from the design system.
abstract final class Radii {
  static const sm = 8.0;
  static const base = 12.0;
  static const md = 16.0;
  static const lg = 24.0;
}
