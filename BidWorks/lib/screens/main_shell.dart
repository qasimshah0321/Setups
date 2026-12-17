import 'package:flutter/material.dart';

import '../app/routes.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import 'account/account_screen.dart';
import 'activity/activity_screen.dart';
import 'discovery/explore_screen.dart';
import 'discovery/home_screen.dart';

/// Tabs reachable from the bottom navigation bar.
/// The Activity tab has sub-tabs (Orders, My Ads, My Bids, Chats).
enum ShellTab {
  home,
  explore,
  activity,
  account,
  myAds,
  myBids,
  chats,
}

/// Bottom-navigation shell: Home, Explore, [Post Ad], Activity, Account.
class MainShell extends StatefulWidget {
  const MainShell({super.key, this.initial = ShellTab.home});

  final ShellTab initial;

  /// Switch tab from any screen inside the shell.
  static void goTo(BuildContext context, ShellTab tab) {
    final state = context.findAncestorStateOfType<_MainShellState>();
    if (state != null) {
      state._select(tab);
    } else {
      Navigator.pushNamedAndRemoveUntil(context, Routes.main, (_) => false, arguments: tab);
    }
  }

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  late int _index;
  ActivityTab _activityTab = ActivityTab.orders;
  int _activityKey = 0;

  @override
  void initState() {
    super.initState();
    _applyTab(widget.initial);
  }

  void _applyTab(ShellTab tab) {
    switch (tab) {
      case ShellTab.home:
        _index = 0;
      case ShellTab.explore:
        _index = 1;
      case ShellTab.activity:
        _index = 2;
        _activityTab = ActivityTab.orders;
      case ShellTab.myAds:
        _index = 2;
        _activityTab = ActivityTab.ads;
      case ShellTab.myBids:
        _index = 2;
        _activityTab = ActivityTab.bids;
      case ShellTab.chats:
        _index = 2;
        _activityTab = ActivityTab.chats;
      case ShellTab.account:
        _index = 3;
    }
    _activityKey++;
  }

  void _select(ShellTab tab) => setState(() => _applyTab(tab));

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _index,
        children: [
          const HomeScreen(),
          const ExploreScreen(),
          ActivityScreen(key: ValueKey(_activityKey), initialTab: _activityTab),
          const AccountScreen(),
        ],
      ),
      bottomNavigationBar: _BottomNav(
        index: _index,
        onTap: (i) => setState(() => _index = i),
      ),
    );
  }
}

class _BottomNav extends StatelessWidget {
  const _BottomNav({required this.index, required this.onTap});

  final int index;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    Widget item(int i, IconData icon, IconData activeIcon, String label) {
      final active = index == i;
      final color = active ? AppColors.primary : AppColors.onSurfaceVariant;
      return Expanded(
        child: InkResponse(
          onTap: () => onTap(i),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(active ? activeIcon : icon, size: 22, color: color),
              const SizedBox(height: Gap.xs),
              Text(label, style: AppText.labelSm.copyWith(color: color)),
            ],
          ),
        ),
      );
    }

    return Container(
      decoration: const BoxDecoration(
        color: AppColors.surfaceLowest,
        border: Border(top: BorderSide(color: AppColors.outlineVariant)),
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 64,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              item(0, Icons.home_outlined, Icons.home, 'Home'),
              item(1, Icons.explore_outlined, Icons.explore, 'Explore'),
              Expanded(
                child: GestureDetector(
                  onTap: () => Navigator.pushNamed(context, Routes.postAdCategory),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Transform.translate(
                        offset: const Offset(0, -10),
                        child: Container(
                          width: 48,
                          height: 48,
                          decoration: BoxDecoration(
                            gradient: AppColors.brandGradient,
                            shape: BoxShape.circle,
                            border: Border.all(color: AppColors.surfaceLowest, width: 4),
                            boxShadow: [
                              BoxShadow(
                                color: AppColors.primary.withValues(alpha: 0.35),
                                blurRadius: 10,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: const Icon(Icons.add, color: AppColors.onPrimary),
                        ),
                      ),
                      Transform.translate(
                        offset: const Offset(0, -6),
                        child: Text('Post Ad', style: AppText.labelSm),
                      ),
                    ],
                  ),
                ),
              ),
              item(2, Icons.receipt_long_outlined, Icons.receipt_long, 'Activity'),
              item(3, Icons.person_outline, Icons.person, 'Account'),
            ],
          ),
        ),
      ),
    );
  }
}
