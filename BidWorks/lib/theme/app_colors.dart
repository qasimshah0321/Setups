import 'package:flutter/material.dart';

/// BidWorks palette.
///
/// - Indigo is the brand: navigation, links, primary buttons. It reads as
///   trustworthy and premium, which matters when people are handing over money.
/// - Orange ("bid") is reserved for bidding: bid counts, Hot Bids and the
///   Place Bid button. Keeping it to one job makes the money action pop.
/// - Teal (tertiary) marks order progress (active, in progress, shipped).
/// - Neutrals carry a slight indigo tint so they sit with the brand colour.
///
/// Every text/background pair used in the app meets WCAG AA (4.5:1).
abstract final class AppColors {
  static const primary = Color(0xFF4F46E5);
  static const primaryDeep = Color(0xFF4338CA);
  static const onPrimary = Color(0xFFFFFFFF);
  static const primaryContainer = Color(0xFFE0E7FF);
  static const onPrimaryContainer = Color(0xFF312E81);
  static const secondary = Color(0xFF4338CA);
  static const secondaryContainer = Color(0xFFEEF2FF);
  static const onSecondaryContainer = Color(0xFF3730A3);
  static const tertiary = Color(0xFF0F766E);
  static const tertiaryContainer = Color(0xFFCCFBF1);
  static const onTertiaryContainer = Color(0xFF115E59);
  static const error = Color(0xFFDC2626);
  static const errorContainer = Color(0xFFFEE2E2);
  static const onErrorContainer = Color(0xFF991B1B);

  /// Bidding accent.
  static const bid = Color(0xFFC2410C);
  static const onBid = Color(0xFFFFFFFF);
  static const bidContainer = Color(0xFFFFEDD5);
  static const onBidContainer = Color(0xFF9A3412);

  static const success = Color(0xFF15803D);
  static const successContainer = Color(0xFFDCFCE7);
  static const onSuccessContainer = Color(0xFF14532D);
  static const warning = Color(0xFFB45309);
  static const warningContainer = Color(0xFFFEF3C7);
  static const onWarningContainer = Color(0xFF78350F);

  static const surface = Color(0xFFF7F7FC);
  static const surfaceDim = Color(0xFFE4E4F0);
  static const surfaceLowest = Color(0xFFFFFFFF);
  static const surfaceLow = Color(0xFFF1F1F9);
  static const surfaceContainer = Color(0xFFE4E4F0);
  static const onSurface = Color(0xFF111127);
  static const onSurfaceVariant = Color(0xFF4B4B63);
  static const outline = Color(0xFF6B6B85);
  static const outlineVariant = Color(0xFFD7D7E6);
  static const inverseSurface = Color(0xFF16162E);
  static const inverseOnSurface = Color(0xFFF7F7FC);
  static const scrim = Color(0xFF111127);

  /// Brand gradient for hero moments (splash, brand mark, Post Ad button).
  static const brandGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF4F46E5), Color(0xFF3730A3)],
  );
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
