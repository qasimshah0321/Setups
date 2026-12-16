import 'package:flutter/material.dart';

import '../../app/routes.dart';
import '../../data/mock_data.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';
import '../../widgets/common.dart';

/// Chats list (shown in the Activity → Chats tab).
class ChatList extends StatefulWidget {
  const ChatList({super.key});

  @override
  State<ChatList> createState() => _ChatListState();
}

class _ChatListState extends State<ChatList> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final chats = ActivityData.chats
        .where((c) =>
            _query.isEmpty ||
            c.name.toLowerCase().contains(_query.toLowerCase()) ||
            c.message.toLowerCase().contains(_query.toLowerCase()))
        .toList();
    final unread = ActivityData.chats.fold<int>(0, (s, c) => s + (c.unread > 0 ? 1 : 0)) + 1;

    return ListView(
      padding: const EdgeInsets.fromLTRB(Gap.page, 0, Gap.page, Gap.xl),
      children: [
        Row(
          children: [
            Expanded(child: Text('Chats', style: AppText.headlineSm)),
            Pill('$unread unread', fg: AppColors.primary),
          ],
        ),
        const SizedBox(height: Gap.md),
        TextField(
          onChanged: (v) => setState(() => _query = v),
          style: AppText.bodyMd,
          decoration: InputDecoration(
            hintText: 'Search messages or buyers...',
            prefixIcon: const Icon(Icons.search, size: 20),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(99),
              borderSide: const BorderSide(color: AppColors.outlineVariant),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(99),
              borderSide: const BorderSide(color: AppColors.primary, width: 1.5),
            ),
          ),
        ),
        const SizedBox(height: Gap.md),
        for (final c in chats)
          Padding(
            padding: const EdgeInsets.only(bottom: Gap.sm),
            child: SurfaceCard(
              padding: const EdgeInsets.all(Gap.md),
              onTap: () => Navigator.pushNamed(context, Routes.chatThread, arguments: c),
              child: Row(
                children: [
                  Stack(
                    children: [
                      Avatar(url: c.avatar, initials: c.initials, size: 48, color: c.color),
                      if (c.online)
                        Positioned(
                          right: 0,
                          bottom: 0,
                          child: Container(
                            width: 12,
                            height: 12,
                            decoration: BoxDecoration(
                              color: AppColors.success,
                              shape: BoxShape.circle,
                              border: Border.all(color: AppColors.surfaceLowest, width: 2),
                            ),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(width: Gap.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(child: Text(c.name, style: AppText.titleMd)),
                            Text(
                              c.time,
                              style: AppText.bodySm.copyWith(
                                color: c.unread > 0 ? AppColors.primary : AppColors.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 2),
                        Row(
                          children: [
                            if (c.unread == 0) ...[
                              Icon(Icons.done_all, size: 16, color: c.read ? AppColors.primary : AppColors.outline),
                              const SizedBox(width: Gap.xs),
                            ],
                            Expanded(
                              child: Text(
                                c.message,
                                overflow: TextOverflow.ellipsis,
                                style: AppText.bodyMd.copyWith(
                                  color: c.unread > 0 ? AppColors.onSurface : AppColors.onSurfaceVariant,
                                  fontWeight: c.unread > 0 ? FontWeight.w600 : null,
                                ),
                              ),
                            ),
                            if (c.unread > 0)
                              Container(
                                constraints: const BoxConstraints(minWidth: 20),
                                height: 20,
                                alignment: Alignment.center,
                                decoration: BoxDecoration(color: AppColors.primary, borderRadius: BorderRadius.circular(10)),
                                child: Text('${c.unread}', style: AppText.labelSm.copyWith(color: AppColors.onPrimary)),
                              ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}
