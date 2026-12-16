import 'package:flutter/material.dart';

import '../../data/mock_data.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';
import '../../widgets/common.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  static const _languages = [
    'English (English)',
    'العربية (Arabic)',
    'اردو (Urdu)',
    'Español (Spanish)',
    'Français (French)',
  ];

  String _primary = _languages[0];
  String _secondary = _languages[1];
  final List<String> _skills = ['Product Design', 'Photography', 'Bike Tune-up'];

  Future<String?> _pickLanguage(String current) {
    return showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      builder: (ctx) {
        var query = '';
        return StatefulBuilder(
          builder: (ctx, setSheet) {
            final list = _languages.where((l) => l.toLowerCase().contains(query.toLowerCase())).toList();
            return Padding(
              padding: EdgeInsets.fromLTRB(Gap.page, 0, Gap.page, MediaQuery.viewInsetsOf(ctx).bottom + Gap.lg),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      Expanded(child: Text('Select language', style: AppText.headlineSm)),
                      IconButton(icon: const Icon(Icons.close), onPressed: () => Navigator.pop(ctx)),
                    ],
                  ),
                  TextField(
                    onChanged: (v) => setSheet(() => query = v),
                    style: AppText.bodyMd,
                    decoration: InputDecoration(
                      hintText: 'Search languages...',
                      prefixIcon: const Icon(Icons.search, size: 20),
                      fillColor: AppColors.surfaceLow,
                      enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(99), borderSide: BorderSide.none),
                      focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(99), borderSide: BorderSide.none),
                    ),
                  ),
                  const SizedBox(height: Gap.sm),
                  for (final l in list)
                    ListTile(
                      title: Text(l, style: AppText.bodyMd),
                      trailing: l == current ? const Icon(Icons.check, color: AppColors.primary) : null,
                      onTap: () => Navigator.pop(ctx, l),
                    ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  Future<void> _addSkill() async {
    final controller = TextEditingController();
    final skill = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Add skill'),
        content: TextField(controller: controller, autofocus: true, decoration: const InputDecoration(hintText: 'e.g. Video Editing')),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
          TextButton(onPressed: () => Navigator.pop(ctx, controller.text.trim()), child: const Text('Add')),
        ],
      ),
    );
    controller.dispose();
    if (skill != null && skill.isNotEmpty && !_skills.contains(skill)) setState(() => _skills.add(skill));
  }

  @override
  Widget build(BuildContext context) {
    Widget langButton(String label, String value, ValueChanged<String> onPicked) => Material(
          color: AppColors.surfaceLow,
          borderRadius: BorderRadius.circular(Radii.base),
          child: InkWell(
            borderRadius: BorderRadius.circular(Radii.base),
            onTap: () async {
              final v = await _pickLanguage(value);
              if (v != null) onPicked(v);
            },
            child: Padding(
              padding: const EdgeInsets.all(Gap.md),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(label, style: AppText.bodySm),
                        Text(value, style: AppText.labelLg),
                      ],
                    ),
                  ),
                  const Icon(Icons.expand_more, color: AppColors.onSurfaceVariant),
                ],
              ),
            ),
          ),
        );

    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TopBar(
              title: 'Edit Profile',
              trailing: FilledButton(
                onPressed: () {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Profile saved')));
                },
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  shape: const StadiumBorder(),
                  visualDensity: VisualDensity.compact,
                ),
                child: Text('Save', style: AppText.labelMd.copyWith(color: AppColors.onPrimary)),
              ),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(Gap.page),
                children: [
                  SurfaceCard(
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Stack(
                              children: [
                                const Avatar(url: Img.avatar, size: 64),
                                Positioned(
                                  right: 0,
                                  bottom: 0,
                                  child: GestureDetector(
                                    onTap: () => showComingSoon(context, 'Photo upload'),
                                    child: Container(
                                      width: 28,
                                      height: 28,
                                      decoration: BoxDecoration(
                                        color: AppColors.primary,
                                        shape: BoxShape.circle,
                                        border: Border.all(color: AppColors.surfaceLowest, width: 2),
                                      ),
                                      child: const Icon(Icons.photo_camera, size: 14, color: AppColors.onPrimary),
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
                                  Text(MockData.userName, style: AppText.headlineSm),
                                  Text('Senior Product Designer', style: AppText.bodySm),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: Gap.lg),
                        const LabeledField(
                          label: 'Location',
                          initialValue: 'Portland, OR, United States',
                          prefixIcon: Icons.location_on_outlined,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: Gap.md),
                  SurfaceCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text('Languages', style: AppText.headlineSm),
                        const SizedBox(height: Gap.md),
                        langButton('Primary language', _primary, (v) => setState(() => _primary = v)),
                        const SizedBox(height: Gap.sm),
                        langButton('Secondary language', _secondary, (v) => setState(() => _secondary = v)),
                      ],
                    ),
                  ),
                  const SizedBox(height: Gap.md),
                  SurfaceCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SectionTitle('Skills', action: '+ Add skill', onAction: _addSkill),
                        const SizedBox(height: Gap.md),
                        Wrap(
                          spacing: Gap.sm,
                          runSpacing: Gap.sm,
                          children: [
                            for (final s in _skills)
                              InputChip(
                                label: Text(s, style: AppText.labelMd.copyWith(color: AppColors.onSecondaryContainer)),
                                backgroundColor: AppColors.secondaryContainer,
                                side: BorderSide.none,
                                shape: const StadiumBorder(),
                                deleteIconColor: AppColors.onSecondaryContainer,
                                onDeleted: () => setState(() => _skills.remove(s)),
                              ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: Gap.md),
                  SurfaceCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Verification documents', style: AppText.headlineSm),
                        const SizedBox(height: Gap.md),
                        Row(
                          children: [
                            Container(
                              width: 40,
                              height: 40,
                              decoration: BoxDecoration(
                                color: AppColors.successContainer,
                                borderRadius: BorderRadius.circular(Radii.sm),
                              ),
                              child: const Icon(Icons.badge_outlined, color: AppColors.success),
                            ),
                            const SizedBox(width: Gap.md),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text("Driver's License", style: AppText.titleMd),
                                  Text('Expires Aug 2029', style: AppText.bodySm),
                                ],
                              ),
                            ),
                            Pill.status(Status.verified),
                          ],
                        ),
                      ],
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
