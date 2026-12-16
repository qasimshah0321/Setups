import 'package:flutter/material.dart';

/// BidWorks palette, taken from the Stitch design tokens (light theme).
abstract final class AppColors {
  static const primary = Color(0xFF2563EB);
  static const onPrimary = Color(0xFFFFFFFF);
  static const primaryContainer = Color(0xFFDBEAFE);
  static const onPrimaryContainer = Color(0xFF1E3A8A);
  static const secondary = Color(0xFF1D4ED8);
  static const secondaryContainer = Color(0xFFEFF6FF);
  static const onSecondaryContainer = Color(0xFF1E40AF);
  static const tertiary = Color(0xFF7C3AED);
  static const tertiaryContainer = Color(0xFFEDE9FE);
  static const onTertiaryContainer = Color(0xFF5B21B6);
  static const error = Color(0xFFDC2626);
  static const errorContainer = Color(0xFFFEE2E2);
  static const onErrorContainer = Color(0xFF991B1B);

  static const success = Color(0xFF15803D);
  static const successContainer = Color(0xFFDCFCE7);
  static const onSuccessContainer = Color(0xFF14532D);
  static const warning = Color(0xFFB45309);
  static const warningContainer = Color(0xFFFEF3C7);
  static const onWarningContainer = Color(0xFF78350F);

  static const surface = Color(0xFFF6F8FB);
  static const surfaceDim = Color(0xFFE2E8F0);
  static const surfaceLowest = Color(0xFFFFFFFF);
  static const surfaceLow = Color(0xFFF1F5F9);
  static const surfaceContainer = Color(0xFFE2E8F0);
  static const onSurface = Color(0xFF0F172A);
  static const onSurfaceVariant = Color(0xFF475569);
  static const outline = Color(0xFF64748B);
  static const outlineVariant = Color(0xFFCBD5E1);
  static const inverseSurface = Color(0xFF0F172A);
  static const inverseOnSurface = Color(0xFFF8FAFC);
  static const scrim = Color(0xFF0F172A);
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
