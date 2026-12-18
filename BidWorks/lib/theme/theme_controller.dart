import 'package:flutter/widgets.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app_colors.dart';

/// Loads, saves and applies the user's colour scheme (Settings > Appearance).
abstract final class ThemeController {
  static const _key = 'color_scheme';

  /// The active scheme; MaterialApp listens to this to rebuild its theme.
  static final palette = ValueNotifier<AppPalette>(AppColors.palette);

  /// Restore the saved scheme before the first frame.
  static Future<void> load() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      _set(AppPalettes.byId(prefs.getString(_key)));
    } catch (_) {
      // Storage unavailable: keep the default scheme.
    }
  }

  /// Save [p] on the device and apply it to every screen immediately.
  static Future<void> save(AppPalette p) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_key, p.id);
    _set(p);
    _rebuildAll();
  }

  static void _set(AppPalette p) {
    AppColors.palette = p;
    palette.value = p;
  }

  /// Many widgets are const and read colours from [AppColors] directly rather
  /// than from Theme, so they would not rebuild on a theme change. Marking every
  /// element dirty repaints them all while keeping state and the navigation stack.
  static void _rebuildAll() {
    void visit(Element e) {
      e.markNeedsBuild();
      e.visitChildren(visit);
    }

    WidgetsBinding.instance.rootElement?.visitChildren(visit);
  }
}
