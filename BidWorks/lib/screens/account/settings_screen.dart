import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';
import '../../theme/theme_controller.dart';
import '../../widgets/common.dart';

/// Settings > Appearance: pick a color scheme, preview it, and Save to apply it
/// across the whole app (and keep it after restart).
class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  late AppPalette _pending = AppColors.palette;
  bool _saving = false;

  bool get _changed => _pending.id != AppColors.palette.id;

  Future<void> _save() async {
    setState(() => _saving = true);
    try {
      await ThemeController.save(_pending);
      if (!mounted) return;
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(content: Text('${_pending.name} applied')));
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(const SnackBar(content: Text("Couldn't save your color scheme. Please try again.")));
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const TopBar(title: 'Settings'),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(Gap.page, Gap.sm, Gap.page, Gap.xl),
                children: [
                  Text('APPEARANCE', style: AppText.labelSm.copyWith(color: AppColors.onSurfaceVariant)),
                  const SizedBox(height: Gap.sm),
                  Text('Color scheme', style: AppText.headlineMd),
                  const SizedBox(height: Gap.xs),
                  Text(
                    'Choose the colors used across BidWorks. Tap Save to apply it to every screen.',
                    style: AppText.bodyMd.copyWith(color: AppColors.onSurfaceVariant),
                  ),
                  const SizedBox(height: Gap.lg),
                  for (final p in AppPalettes.all) ...[
                    _SchemeTile(
                      palette: p,
                      selected: p.id == _pending.id,
                      current: p.id == AppColors.palette.id,
                      onTap: () => setState(() => _pending = p),
                    ),
                    const SizedBox(height: Gap.md),
                  ],
                  const SizedBox(height: Gap.sm),
                  Text('Preview', style: AppText.headlineSm),
                  const SizedBox(height: Gap.sm),
                  _Preview(palette: _pending),
                ],
              ),
            ),
            BottomActionBar(
              child: PrimaryButton(
                _changed ? 'Save' : 'Saved',
                icon: _changed ? null : Icons.check,
                onPressed: _changed && !_saving ? _save : null,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// One selectable scheme: brand gradient chip, name, description and swatches.
class _SchemeTile extends StatelessWidget {
  const _SchemeTile({required this.palette, required this.selected, required this.current, required this.onTap});

  final AppPalette palette;
  final bool selected;
  final bool current;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      selected: selected,
      button: true,
      label: '${palette.name} color scheme${current ? ', current' : ''}',
      child: SurfaceCard(
        onTap: onTap,
        padding: const EdgeInsets.all(Gap.md),
        borderColor: selected ? palette.primary : AppColors.outlineVariant,
        color: selected ? palette.secondaryContainer : AppColors.surfaceLowest,
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                gradient: palette.gradient,
                borderRadius: BorderRadius.circular(Radii.base),
              ),
              child: const Icon(Icons.gavel, color: AppColors.onPrimary, size: 22),
            ),
            const SizedBox(width: Gap.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Flexible(child: Text(palette.name, style: AppText.titleMd, overflow: TextOverflow.ellipsis)),
                      if (current) ...[
                        const SizedBox(width: Gap.sm),
                        Pill('Current', bg: AppColors.surfaceLow, fg: AppColors.onSurfaceVariant),
                      ],
                    ],
                  ),
                  const SizedBox(height: 2),
                  Text(palette.description, style: AppText.bodySm),
                  const SizedBox(height: Gap.sm),
                  Row(
                    children: [
                      for (final c in [palette.primary, palette.primaryDeep, palette.bid, palette.primaryContainer])
                        Container(
                          width: 18,
                          height: 18,
                          margin: const EdgeInsets.only(right: Gap.xs),
                          decoration: BoxDecoration(
                            color: c,
                            shape: BoxShape.circle,
                            border: Border.all(color: AppColors.outlineVariant),
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            ),
            Icon(
              selected ? Icons.radio_button_checked : Icons.radio_button_unchecked,
              color: selected ? palette.primary : AppColors.outline,
            ),
          ],
        ),
      ),
    );
  }
}

/// A miniature listing drawn in the pending scheme, so users see it before saving.
class _Preview extends StatelessWidget {
  const _Preview({required this.palette});

  final AppPalette palette;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      padding: const EdgeInsets.all(Gap.lg),
      decoration: BoxDecoration(
        color: AppColors.surfaceLowest,
        borderRadius: BorderRadius.circular(Radii.md),
        border: Border.all(color: AppColors.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Text('\$3,650', style: AppText.price(22).copyWith(color: AppColors.onSurface)),
              const Spacer(),
              Pill('6 bids', icon: Icons.gavel, bg: palette.bid, fg: palette.onBid),
            ],
          ),
          const SizedBox(height: 2),
          Text('2022 Vespa Primavera 150', style: AppText.bodyMd),
          const SizedBox(height: Gap.sm),
          Row(
            children: [
              Pill('Hot Bids', icon: Icons.local_fire_department, bg: palette.bidContainer, fg: palette.onBidContainer),
              const SizedBox(width: Gap.sm),
              Pill('Vehicles', bg: palette.secondaryContainer, fg: palette.onSecondaryContainer),
            ],
          ),
          const SizedBox(height: Gap.md),
          Row(
            children: [
              Expanded(
                child: SizedBox(
                  height: 44,
                  child: OutlinedButton(
                    onPressed: () {},
                    style: OutlinedButton.styleFrom(
                      foregroundColor: palette.primary,
                      side: const BorderSide(color: AppColors.outlineVariant),
                      shape: const StadiumBorder(),
                    ),
                    child: const Text('Message'),
                  ),
                ),
              ),
              const SizedBox(width: Gap.sm),
              Expanded(
                child: SizedBox(
                  height: 44,
                  child: FilledButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.gavel, size: 18),
                    label: const Text('Place Bid'),
                    style: FilledButton.styleFrom(
                      backgroundColor: palette.bid,
                      foregroundColor: palette.onBid,
                      shape: const StadiumBorder(),
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: Gap.sm),
          SizedBox(
            height: 44,
            child: FilledButton(
              onPressed: () {},
              style: FilledButton.styleFrom(
                backgroundColor: palette.primary,
                foregroundColor: AppColors.onPrimary,
                shape: const StadiumBorder(),
              ),
              child: const Text('Checkout'),
            ),
          ),
        ],
      ),
    );
  }
}
