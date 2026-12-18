import 'package:flutter/material.dart';

import '../../app/routes.dart';
import '../../data/mock_data.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';
import '../../widgets/common.dart';

class ChatThreadScreen extends StatefulWidget {
  const ChatThreadScreen({super.key, required this.chat});

  final ChatPreview chat;

  @override
  State<ChatThreadScreen> createState() => _ChatThreadScreenState();
}

class _ChatThreadScreenState extends State<ChatThreadScreen> {
  final _input = TextEditingController();
  final _scroll = ScrollController();
  final List<(String, String)> _sent = [];
  bool _translated = true;

  @override
  void initState() {
    super.initState();
    _input.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _input.dispose();
    _scroll.dispose();
    super.dispose();
  }

  void _send() {
    final text = _input.text.trim();
    if (text.isEmpty) return;
    final now = TimeOfDay.now().format(context);
    setState(() => _sent.add((text, now)));
    _input.clear();
    WidgetsBinding.instance.addPostFrameCallback(
      (_) => _scroll.animateTo(_scroll.position.maxScrollExtent,
          duration: const Duration(milliseconds: 200), curve: Curves.easeOut),
    );
  }

  @override
  Widget build(BuildContext context) {
    final c = widget.chat;
    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              color: AppColors.surfaceLowest,
              padding: const EdgeInsets.fromLTRB(Gap.page, Gap.sm, Gap.sm, Gap.sm),
              child: Column(
                children: [
                  Row(
                    children: [
                      CircleIconButton(Icons.arrow_back, size: 36, onTap: () => Navigator.pop(context)),
                      const SizedBox(width: Gap.md),
                      Avatar(url: c.avatar, initials: c.initials, size: 40, color: c.color),
                      const SizedBox(width: Gap.sm),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(c.name, style: AppText.titleMd),
                            Text(
                              c.online ? 'Online' : 'Last seen recently',
                              style: AppText.bodySm.copyWith(color: c.online ? AppColors.success : null),
                            ),
                          ],
                        ),
                      ),
                      TextButton(
                        onPressed: () => Navigator.pushNamed(context, Routes.chatSelect),
                        child: Text('Select', style: AppText.labelLg.copyWith(color: AppColors.primary)),
                      ),
                    ],
                  ),
                  const SizedBox(height: Gap.sm),
                  // Pinned listing
                  Material(
                    color: AppColors.surfaceLow,
                    borderRadius: BorderRadius.circular(Radii.base),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(Radii.base),
                      onTap: () => Navigator.pushNamed(context, Routes.listingDetail, arguments: MockData.vespa),
                      child: Padding(
                        padding: const EdgeInsets.all(Gap.sm),
                        child: Row(
                          children: [
                            AppImage(MockData.vespa.image, width: 40, height: 40, radius: Radii.sm),
                            const SizedBox(width: Gap.sm),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(MockData.vespa.title, style: AppText.labelLg),
                                  Text(
                                    r'$3,500 • Accepted Bid',
                                    style: AppText.bodySm.copyWith(color: AppColors.primary),
                                  ),
                                ],
                              ),
                            ),
                            const Icon(Icons.chevron_right, color: AppColors.onSurfaceVariant),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const Divider(),
            Expanded(
              child: ListView(
                controller: _scroll,
                padding: const EdgeInsets.all(Gap.page),
                children: [
                  _Bubble(
                    mine: false,
                    time: '10:32 AM',
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'مرحباً، هل يمكنني فحص الدراجة اليوم الساعة 4 مساءً؟',
                          textDirection: TextDirection.rtl,
                          style: AppText.bodyMd,
                        ),
                        if (_translated) ...[
                          const SizedBox(height: Gap.xs),
                          Text(
                            'Translated: Hello, can I inspect the scooter today at 4 PM?',
                            style: AppText.bodySm.copyWith(fontStyle: FontStyle.italic),
                          ),
                        ],
                        GestureDetector(
                          onTap: () => setState(() => _translated = !_translated),
                          child: Padding(
                            padding: const EdgeInsets.only(top: Gap.xs),
                            child: Text(
                              _translated ? 'Show original' : 'Translate',
                              style: AppText.labelSm.copyWith(color: AppColors.primary),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  _Bubble(
                    mine: true,
                    time: '10:35 AM',
                    status: Icons.done_all,
                    child: Text(
                      'Yes, 4 PM in Pearl District works great! Sending a quick photo and inspection PDF.',
                      style: AppText.bodyMd.copyWith(color: AppColors.onPrimary),
                    ),
                  ),
                  _Bubble(
                    mine: true,
                    time: '10:36 AM',
                    status: Icons.schedule,
                    padding: const EdgeInsets.all(4),
                    child: SizedBox(
                      width: 200,
                      height: 140,
                      child: Stack(
                        fit: StackFit.expand,
                        children: [
                          AppImage(MockData.vespa.image, radius: Radii.base),
                          Container(
                            decoration: BoxDecoration(
                              color: AppColors.scrim.withValues(alpha: 0.4),
                              borderRadius: BorderRadius.circular(Radii.base),
                            ),
                          ),
                          Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              SizedBox(
                                width: 28,
                                height: 28,
                                child: CircularProgressIndicator(
                                  value: 0.68,
                                  strokeWidth: 3,
                                  color: AppColors.onPrimary,
                                  backgroundColor: AppColors.onPrimary.withValues(alpha: 0.24),
                                ),
                              ),
                              const SizedBox(height: Gap.sm),
                              Text('Uploading video 68%', style: AppText.labelSm.copyWith(color: AppColors.onPrimary)),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  _Bubble(
                    mine: false,
                    time: '10:38 AM',
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 36,
                          height: 36,
                          decoration: BoxDecoration(color: AppColors.primary, shape: BoxShape.circle),
                          child: const Icon(Icons.play_arrow, color: AppColors.onPrimary, size: 20),
                        ),
                        const SizedBox(width: Gap.sm),
                        for (final (i, h) in const [8.0, 16.0, 20.0, 12.0, 24.0, 12.0, 16.0, 8.0, 20.0, 12.0].indexed)
                          Container(
                            margin: const EdgeInsets.symmetric(horizontal: 1.5),
                            width: 4,
                            height: h,
                            decoration: BoxDecoration(
                              color: i < 5 ? AppColors.primary : AppColors.outlineVariant,
                              borderRadius: BorderRadius.circular(2),
                            ),
                          ),
                        const SizedBox(width: Gap.sm),
                        Text('0:24', style: AppText.bodySm),
                      ],
                    ),
                  ),
                  _Bubble(
                    mine: false,
                    time: '10:39 AM',
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: AppColors.errorContainer,
                            borderRadius: BorderRadius.circular(Radii.sm),
                          ),
                          child: const Icon(Icons.description_outlined, color: AppColors.error),
                        ),
                        const SizedBox(width: Gap.sm),
                        Flexible(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Inspection_Report_Vespa.pdf', style: AppText.labelMd, overflow: TextOverflow.ellipsis),
                              Text('1.4 MB • PDF', style: AppText.bodySm),
                            ],
                          ),
                        ),
                        const SizedBox(width: Gap.sm),
                        const Icon(Icons.download_outlined, color: AppColors.onSurfaceVariant),
                      ],
                    ),
                  ),
                  for (final (text, time) in _sent)
                    _Bubble(
                      mine: true,
                      time: time,
                      status: Icons.done,
                      child: Text(text, style: AppText.bodyMd.copyWith(color: AppColors.onPrimary)),
                    ),
                ],
              ),
            ),
            Container(
              decoration: const BoxDecoration(
                color: AppColors.surfaceLowest,
                border: Border(top: BorderSide(color: AppColors.outlineVariant)),
              ),
              padding: const EdgeInsets.fromLTRB(Gap.sm, Gap.sm, Gap.sm, Gap.sm),
              child: Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.attach_file, color: AppColors.onSurfaceVariant),
                    onPressed: () => showComingSoon(context, 'Attachments'),
                  ),
                  IconButton(
                    icon: const Icon(Icons.photo_camera_outlined, color: AppColors.onSurfaceVariant),
                    onPressed: () => showComingSoon(context, 'Camera'),
                  ),
                  Expanded(
                    child: TextField(
                      controller: _input,
                      style: AppText.bodyMd,
                      textInputAction: TextInputAction.send,
                      onSubmitted: (_) => _send(),
                      decoration: InputDecoration(
                        hintText: 'Message ${c.name.split(' ').first}...',
                        fillColor: AppColors.surfaceLow,
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(99), borderSide: BorderSide.none),
                        enabledBorder:
                            OutlineInputBorder(borderRadius: BorderRadius.circular(99), borderSide: BorderSide.none),
                        focusedBorder:
                            OutlineInputBorder(borderRadius: BorderRadius.circular(99), borderSide: BorderSide.none),
                      ),
                    ),
                  ),
                  const SizedBox(width: Gap.sm),
                  Material(
                    color: AppColors.primary,
                    shape: const CircleBorder(),
                    child: InkWell(
                      customBorder: const CircleBorder(),
                      onTap: _input.text.trim().isEmpty ? () => showComingSoon(context, 'Voice messages') : _send,
                      child: SizedBox(
                        width: 40,
                        height: 40,
                        child: Icon(
                          _input.text.trim().isEmpty ? Icons.mic : Icons.send,
                          color: AppColors.onPrimary,
                          size: 20,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Bubble extends StatelessWidget {
  const _Bubble({
    required this.mine,
    required this.time,
    required this.child,
    this.status,
    this.padding = const EdgeInsets.symmetric(horizontal: Gap.md, vertical: Gap.sm + 2),
  });

  final bool mine;
  final String time;
  final Widget child;
  final IconData? status;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.only(
      topLeft: const Radius.circular(Radii.md),
      topRight: const Radius.circular(Radii.md),
      bottomLeft: Radius.circular(mine ? Radii.md : 4),
      bottomRight: Radius.circular(mine ? 4 : Radii.md),
    );
    return Padding(
      padding: const EdgeInsets.only(bottom: Gap.md),
      child: Column(
        crossAxisAlignment: mine ? CrossAxisAlignment.end : CrossAxisAlignment.start,
        children: [
          ConstrainedBox(
            constraints: BoxConstraints(maxWidth: MediaQuery.sizeOf(context).width * 0.78),
            child: Container(
              padding: padding,
              decoration: BoxDecoration(
                color: mine ? AppColors.primary : AppColors.surfaceLowest,
                borderRadius: radius,
                border: mine ? null : Border.all(color: AppColors.outlineVariant),
              ),
              child: child,
            ),
          ),
          const SizedBox(height: 2),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(time, style: AppText.bodySm.copyWith(fontSize: 11)),
              if (status != null) ...[
                const SizedBox(width: 2),
                Icon(status, size: 14, color: status == Icons.done_all ? AppColors.primary : AppColors.outline),
              ],
            ],
          ),
        ],
      ),
    );
  }
}
