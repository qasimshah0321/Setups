import 'package:flutter/material.dart';

import '../../app/routes.dart';
import '../../data/mock_data.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';
import '../../widgets/common.dart';
import '../main_shell.dart';

class AccountScreen extends StatelessWidget {
  const AccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Widget item(IconData icon, String label, VoidCallback onTap, {String? value}) => ListTile(
          onTap: onTap,
          leading: Icon(icon, color: AppColors.primary),
          title: Text(label, style: AppText.titleMd),
          trailing: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (value != null) Text(value, style: AppText.bodySm),
              const Icon(Icons.chevron_right, color: AppColors.onSurfaceVariant),
            ],
          ),
        );

    return SafeArea(
      bottom: false,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(Gap.page, Gap.md, Gap.page, Gap.xl),
        children: [
          Row(
            children: [
              Expanded(child: Text('Account', style: AppText.headlineLg)),
              CircleIconButton(
                Icons.notifications_outlined,
                onTap: () => Navigator.pushNamed(context, Routes.notifications),
                badge: Container(
                  width: 8,
                  height: 8,
                  decoration: const BoxDecoration(color: AppColors.error, shape: BoxShape.circle),
                ),
              ),
            ],
          ),
          const SizedBox(height: Gap.lg),
          SurfaceCard(
            child: Column(
              children: [
                Avatar(url: Img.avatar, size: 80),
                const SizedBox(height: Gap.md),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(MockData.userName, style: AppText.headlineMd),
                    const SizedBox(width: Gap.sm),
                    Pill('Verified', icon: Icons.verified, bg: AppColors.successContainer, fg: AppColors.onSuccessContainer),
                  ],
                ),
                const SizedBox(height: Gap.xs),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.star, size: 16, color: AppColors.warning),
                    const SizedBox(width: 2),
                    Text('4.9 (42 reviews) • Portland, OR', style: AppText.bodySm),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: Gap.md),
          SurfaceCard(
            color: AppColors.secondaryContainer,
            borderColor: AppColors.primaryContainer,
            onTap: () => Navigator.pushNamed(context, Routes.editProfile),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(child: Text('Profile completion', style: AppText.labelLg)),
                    Text('85%', style: AppText.headlineSm.copyWith(color: AppColors.primary)),
                  ],
                ),
                const SizedBox(height: Gap.sm),
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: LinearProgressIndicator(
                    value: 0.85,
                    minHeight: 8,
                    color: AppColors.primary,
                    backgroundColor: AppColors.primaryContainer,
                  ),
                ),
                const SizedBox(height: Gap.sm),
                Text('Add a secondary language to reach 100% profile strength.', style: AppText.bodySm),
              ],
            ),
          ),
          const SizedBox(height: Gap.md),
          SurfaceCard(
            padding: const EdgeInsets.symmetric(vertical: Gap.xs),
            child: Column(
              children: [
                item(Icons.manage_accounts_outlined, 'Edit Profile', () => Navigator.pushNamed(context, Routes.editProfile)),
                item(Icons.inventory_2_outlined, 'My Listings', () => MainShell.goTo(context, ShellTab.myAds)),
                item(Icons.gavel, 'My Bids', () => MainShell.goTo(context, ShellTab.myBids)),
                item(Icons.star_outline, 'My Reviews', () => Navigator.pushNamed(context, Routes.reviews)),
                item(Icons.account_balance_outlined, 'Payout setup', () => Navigator.pushNamed(context, Routes.payoutSetup)),
                item(Icons.translate, 'Languages', () => Navigator.pushNamed(context, Routes.editProfile), value: 'English'),
                item(Icons.settings_outlined, 'Settings', () => Navigator.pushNamed(context, Routes.settings),
                    value: AppColors.palette.name),
                const Divider(indent: Gap.lg, endIndent: Gap.lg),
                ListTile(
                  onTap: () => Navigator.pushNamedAndRemoveUntil(context, Routes.signIn, (_) => false),
                  leading: const Icon(Icons.logout, color: AppColors.onSurfaceVariant),
                  title: Text('Log out', style: AppText.titleMd),
                ),
                ListTile(
                  onTap: () => _confirmDelete(context),
                  leading: const Icon(Icons.delete_forever_outlined, color: AppColors.error),
                  title: Text('Delete Account', style: AppText.titleMd.copyWith(color: AppColors.error)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _confirmDelete(BuildContext context) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete account?'),
        content: const Text('This permanently removes your profile, listings and chat history. This cannot be undone.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancel')),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Delete', style: TextStyle(color: AppColors.error)),
          ),
        ],
      ),
    );
    if (ok == true && context.mounted) {
      Navigator.pushNamedAndRemoveUntil(context, Routes.splash, (_) => false);
    }
  }
}
