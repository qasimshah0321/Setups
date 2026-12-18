import 'package:bidworks/theme/app_colors.dart';
import 'package:bidworks/theme/theme_controller.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:bidworks/data/mock_data.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('money formats thousands and cents', () {
    expect(money(3650), r'$3,650');
    expect(money(3325, cents: true), r'$3,325.00');
    expect(money(-175, cents: true), r'-$175.00');
    expect(money(1234567.5, cents: true), r'$1,234,567.50');
  });

  test('bid net payout deducts the 5% platform fee', () {
    final bid = ActivityData.bids.first;
    expect(bid.net, closeTo(1140, 0.001));
  });

  group('color schemes', () {
    setUp(() => SharedPreferences.setMockInitialValues({}));
    tearDown(() => AppColors.palette = AppPalettes.fallback);

    test('unknown or missing saved id falls back to Marketplace Blue', () {
      expect(AppPalettes.byId(null), AppPalettes.marketplaceBlue);
      expect(AppPalettes.byId('no-such-scheme'), AppPalettes.marketplaceBlue);
      expect(AppPalettes.byId('emerald'), AppPalettes.emerald);
    });

    testWidgets('saving a scheme applies it and restores it on next launch', (tester) async {
      await ThemeController.save(AppPalettes.graphite);
      expect(AppColors.primary, AppPalettes.graphite.primary);
      expect(ThemeController.palette.value, AppPalettes.graphite);

      AppColors.palette = AppPalettes.fallback; // simulate a fresh start
      await ThemeController.load();
      expect(AppColors.palette, AppPalettes.graphite);
    });
  });
}
