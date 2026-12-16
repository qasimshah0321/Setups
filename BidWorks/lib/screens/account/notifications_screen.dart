import 'package:flutter/material.dart';

import '../../data/mock_data.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';
import '../../widgets/common.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  bool _allRead = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TopBar(
              title: 'Notifications',
              trailing: TextButton(
                onPressed: _allRead ? null : () => setState(() => _allRead = true),
                child: Text(
                  'Mark read',
                  style: AppText.labelMd.copyWith(color: _allRead ? AppColors.outline : AppColors.primary),
                ),
              ),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(Gap.page),
                children: [
                  Text('Today', style: AppText.labelLg.copyWith(color: AppColors.onSurfaceVariant)),
                  const SizedBox(height: Gap.sm),
                  for (final n in ActivityData.notificationsToday) _tile(n),
                  const SizedBox(height: Gap.lg),
                  Text('Earlier', style: AppText.labelLg.copyWith(color: AppColors.onSurfaceVariant)),
                  const SizedBox(height: Gap.sm),
                  for (final n in ActivityData.notificationsEarlier) _tile(n),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _tile(AppNotification n) {
    final unread = n.unread && !_allRead;
    return Padding(
      padding: const EdgeInsets.only(bottom: Gap.sm),
      child: SurfaceCard(
        padding: const EdgeInsets.all(Gap.md),
        color: unread ? AppColors.surfaceLowest : AppColors.surface,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(color: n.bg, shape: BoxShape.circle),
              child: Icon(n.icon, size: 20, color: n.fg),
            ),
            const SizedBox(width: Gap.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(child: Text(n.title, style: AppText.titleMd)),
                      if (unread)
                        Container(
                          width: 8,
                          height: 8,
                          decoration: const BoxDecoration(color: AppColors.primary, shape: BoxShape.circle),
                        ),
                    ],
                  ),
                  const SizedBox(height: 2),
                  Text(n.body, style: AppText.bodyMd.copyWith(color: AppColors.onSurfaceVariant)),
                  const SizedBox(height: Gap.xs),
                  Text(n.time, style: AppText.bodySm),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
