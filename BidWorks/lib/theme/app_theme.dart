import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_colors.dart';

/// Type scale from the Stitch design system.
/// Headings and labels use Plus Jakarta Sans, body text uses Inter.
abstract final class AppText {
  static TextStyle _jakarta(double size, double height, FontWeight w, [double ls = 0]) =>
      GoogleFonts.plusJakartaSans(
        fontSize: size,
        height: height / size,
        fontWeight: w,
        letterSpacing: ls,
        color: AppColors.onSurface,
      );

  static TextStyle _inter(double size, double height, FontWeight w, [double ls = 0]) =>
      GoogleFonts.inter(
        fontSize: size,
        height: height / size,
        fontWeight: w,
        letterSpacing: ls,
        color: AppColors.onSurface,
      );

  static TextStyle get displayLg => _jakarta(28, 34, FontWeight.w700, -0.4);
  static TextStyle get headlineLg => _jakarta(24, 30, FontWeight.w700, -0.3);
  static TextStyle get headlineMd => _jakarta(22, 28, FontWeight.w700, -0.2);
  static TextStyle get headlineSm => _jakarta(16, 22, FontWeight.w600, -0.1);
  static TextStyle get titleMd => _jakarta(15, 20, FontWeight.w600);
  static TextStyle get bodyLg => _inter(16, 24, FontWeight.w400);
  static TextStyle get bodyMd => _inter(14, 20, FontWeight.w400);
  static TextStyle get bodySm =>
      _inter(12, 16, FontWeight.w400, 0.1).copyWith(color: AppColors.onSurfaceVariant);
  static TextStyle get labelLg => _jakarta(14, 18, FontWeight.w600, 0.1);
  static TextStyle get labelMd => _jakarta(12, 16, FontWeight.w600, 0.2);
  static TextStyle get labelSm => _jakarta(12, 16, FontWeight.w600, 0.2);

  /// Money: bold with tabular figures so amounts line up and don't jitter.
  static TextStyle price([double size = 16]) =>
      _jakarta(size, size * 1.3, FontWeight.w700, -0.2).copyWith(fontFeatures: const [FontFeature.tabularFigures()]);
}

abstract final class AppTheme {
  static ThemeData get light {
    const scheme = ColorScheme(
      brightness: Brightness.light,
      primary: AppColors.primary,
      onPrimary: AppColors.onPrimary,
      primaryContainer: AppColors.primaryContainer,
      onPrimaryContainer: AppColors.onPrimaryContainer,
      secondary: AppColors.secondary,
      onSecondary: AppColors.onPrimary,
      secondaryContainer: AppColors.secondaryContainer,
      onSecondaryContainer: AppColors.onSecondaryContainer,
      tertiary: AppColors.tertiary,
      onTertiary: AppColors.onPrimary,
      tertiaryContainer: AppColors.tertiaryContainer,
      onTertiaryContainer: AppColors.onTertiaryContainer,
      error: AppColors.error,
      onError: AppColors.onPrimary,
      errorContainer: AppColors.errorContainer,
      onErrorContainer: AppColors.onErrorContainer,
      surface: AppColors.surface,
      onSurface: AppColors.onSurface,
      onSurfaceVariant: AppColors.onSurfaceVariant,
      surfaceContainerLowest: AppColors.surfaceLowest,
      surfaceContainerLow: AppColors.surfaceLow,
      surfaceContainer: AppColors.surfaceContainer,
      outline: AppColors.outline,
      outlineVariant: AppColors.outlineVariant,
      inverseSurface: AppColors.inverseSurface,
      onInverseSurface: AppColors.inverseOnSurface,
      scrim: AppColors.scrim,
    );

    final base = ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      fontFamily: GoogleFonts.inter().fontFamily,
    );
    return base.copyWith(
      scaffoldBackgroundColor: AppColors.surface,
      tooltipTheme: TooltipThemeData(
        waitDuration: const Duration(milliseconds: 600),
        textStyle: AppText.labelSm.copyWith(color: AppColors.inverseOnSurface),
        decoration: BoxDecoration(color: AppColors.inverseSurface, borderRadius: BorderRadius.circular(Radii.sm)),
      ),
      dividerTheme: const DividerThemeData(color: AppColors.outlineVariant, space: 1, thickness: 1),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.surfaceLowest,
        isDense: true,
        contentPadding: const EdgeInsets.symmetric(horizontal: Gap.md, vertical: Gap.md),
        hintStyle: AppText.bodyMd.copyWith(color: AppColors.onSurfaceVariant),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(Radii.base),
          borderSide: const BorderSide(color: AppColors.outlineVariant),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(Radii.base),
          borderSide: const BorderSide(color: AppColors.outlineVariant),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(Radii.base),
          borderSide: const BorderSide(color: AppColors.primary, width: 1.5),
        ),
      ),
      bottomSheetTheme: const BottomSheetThemeData(
        backgroundColor: AppColors.surfaceLowest,
        showDragHandle: true,
        dragHandleColor: AppColors.outlineVariant,
        dragHandleSize: Size(40, 4),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(Radii.lg)),
        ),
      ),
      snackBarTheme: const SnackBarThemeData(behavior: SnackBarBehavior.floating),
    );
  }
}
