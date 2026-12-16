import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';
import '../../widgets/common.dart';

/// Multi-select mode for deleting chat messages.
class ChatSelectScreen extends StatefulWidget {
  const ChatSelectScreen({super.key});

  @override
  State<ChatSelectScreen> createState() => _ChatSelectScreenState();
}

class _ChatSelectScreenState extends State<ChatSelectScreen> {
  final _messages = <(String, String, bool)>[
    ('Can I inspect the Vespa today at 4 PM?', '10:32 AM', false),
    ('Yes, 4 PM in Pearl District works great!', '10:35 AM', true),
    ('See you at the coffee shop on 11th Ave.', '10:37 AM', false),
  ];
  final Set<int> _selected = {0, 1};

  void _delete(String how) {
    final count = _selected.length;
    Navigator.pop(context);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('$count message${count == 1 ? '' : 's'} deleted $how')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final n = _selected.length;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              color: AppColors.primary,
              child: SafeArea(
                bottom: false,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(Gap.sm, Gap.sm, Gap.sm, Gap.sm),
                  child: Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.close, color: AppColors.onPrimary),
                        onPressed: () => Navigator.pop(context),
                      ),
                      Expanded(
                        child: Text('$n selected', style: AppText.headlineSm.copyWith(color: AppColors.onPrimary)),
                      ),
                      IconButton(
                        icon: const Icon(Icons.delete_outline, color: AppColors.onPrimary),
                        onPressed: n == 0 ? null : () => _delete('for me'),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(Gap.page),
                children: [
                  for (var i = 0; i < _messages.length; i++) _row(i),
                ],
              ),
            ),
            BottomActionBar(
              child: Column(
                children: [
                  PrimaryButton('Delete for everyone', color: AppColors.error, onPressed: n == 0 ? null : () => _delete('for everyone')),
                  const SizedBox(height: Gap.sm),
                  SecondaryButton('Delete for me', foreground: AppColors.error, onPressed: n == 0 ? null : () => _delete('for me')),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _row(int i) {
    final (text, time, mine) = _messages[i];
    final selected = _selected.contains(i);
    return InkWell(
      onTap: () => setState(() => selected ? _selected.remove(i) : _selected.add(i)),
      borderRadius: BorderRadius.circular(Radii.base),
      child: Container(
        margin: const EdgeInsets.only(bottom: Gap.sm),
        padding: const EdgeInsets.all(Gap.sm),
        decoration: BoxDecoration(
          color: selected ? AppColors.secondaryContainer : null,
          borderRadius: BorderRadius.circular(Radii.base),
        ),
        child: Row(
          children: [
            Icon(
              selected ? Icons.check_circle : Icons.radio_button_unchecked,
              color: selected ? AppColors.primary : AppColors.outline,
            ),
            const SizedBox(width: Gap.md),
            Expanded(
              child: Align(
                alignment: mine ? Alignment.centerRight : Alignment.centerLeft,
                child: Column(
                  crossAxisAlignment: mine ? CrossAxisAlignment.end : CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: Gap.md, vertical: Gap.sm + 2),
                      decoration: BoxDecoration(
                        color: mine ? AppColors.primary : AppColors.surfaceLowest,
                        borderRadius: BorderRadius.circular(Radii.md),
                        border: mine ? null : Border.all(color: AppColors.outlineVariant),
                      ),
                      child: Text(
                        text,
                        style: AppText.bodyMd.copyWith(color: mine ? AppColors.onPrimary : AppColors.onSurface),
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(time, style: AppText.bodySm.copyWith(fontSize: 11)),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
