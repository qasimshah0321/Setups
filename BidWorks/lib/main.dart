import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'app/routes.dart';
import 'theme/app_colors.dart';
import 'theme/app_theme.dart';
import 'theme/theme_controller.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle.dark);
  await ThemeController.load();
  runApp(const BidWorksApp());
}

class BidWorksApp extends StatelessWidget {
  const BidWorksApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Rebuild the theme when the user saves a new colour scheme in Settings.
    return ValueListenableBuilder(
      valueListenable: ThemeController.palette,
      builder: (context, _, _) => MaterialApp(
        title: 'BidWorks',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        initialRoute: Routes.splash,
        onGenerateRoute: Routes.onGenerateRoute,
        // On web/desktop, show the app in a phone-width column for previewing.
        builder: (context, child) {
          if (!kIsWeb && defaultTargetPlatform != TargetPlatform.windows) return child!;
          return ColoredBox(
            color: AppColors.surfaceDim,
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 430),
                child: ClipRect(child: child),
              ),
            ),
          );
        },
      ),
    );
  }
}
