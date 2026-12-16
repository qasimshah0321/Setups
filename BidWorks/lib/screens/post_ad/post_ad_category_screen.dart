import 'package:flutter/material.dart';

import '../../app/routes.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';
import '../../widgets/common.dart';

/// Post Ad step 1: category tree + listing type.
class PostAdCategoryScreen extends StatefulWidget {
  const PostAdCategoryScreen({super.key});

  @override
  State<PostAdCategoryScreen> createState() => _PostAdCategoryScreenState();
}

class _PostAdCategoryScreenState extends State<PostAdCategoryScreen> {
  static const _tree = <(String, IconData, List<String>)>[
    ('Vehicles', Icons.directions_car_outlined, ['Cars & SUVs', 'Motorcycles & Scooters', 'Bicycles & E-Bikes']),
    ('Electronics', Icons.devices_outlined, ['Cameras & Lenses', 'Laptops & Tablets']),
    ('Property', Icons.apartment_outlined, ['Apartments for Rent']),
    ('Services', Icons.handyman_outlined, ['Design & Consulting']),
  ];

  String _expanded = 'Vehicles';
  String _selected = 'Motorcycles & Scooters';
  bool _acceptBids = true;
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final q = _query.toLowerCase();
    final visible = [
      for (final (name, icon, subs) in _tree)
        if (q.isEmpty || name.toLowerCase().contains(q) || subs.any((s) => s.toLowerCase().contains(q)))
          (name, icon, q.isEmpty ? subs : subs.where((s) => s.toLowerCase().contains(q) || name.toLowerCase().contains(q)).toList()),
    ];

    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const StepHeader(step: 1, total: 4, leadingIcon: Icons.close),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(Gap.page),
                children: [
                  Text('Choose category', style: AppText.headlineLg),
                  const SizedBox(height: Gap.xs),
                  Text(
                    'Search or browse the category tree so buyers find your listing faster.',
                    style: AppText.bodyMd.copyWith(color: AppColors.onSurfaceVariant),
                  ),
                  const SizedBox(height: Gap.lg),
                  TextField(
                    onChanged: (v) => setState(() => _query = v),
                    style: AppText.bodyMd,
                    decoration: InputDecoration(
                      hintText: 'Search categories (e.g., Scooters, Cameras)...',
                      prefixIcon: const Icon(Icons.search, size: 20),
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(99)),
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
                  SurfaceCard(
                    padding: EdgeInsets.zero,
                    child: Column(
                      children: [
                        for (var i = 0; i < visible.length; i++) ...[
                          if (i > 0) const Divider(),
                          _categoryNode(visible[i], forceOpen: q.isNotEmpty),
                        ],
                      ],
                    ),
                  ),
                  const SizedBox(height: Gap.xl),
                  Text('Choose listing type', style: AppText.headlineSm),
                  const SizedBox(height: Gap.sm),
                  IntrinsicHeight(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Expanded(
                          child: ChoiceTile(
                            icon: Icons.sell_outlined,
                            title: 'Fixed price',
                            caption: 'Sell immediately at your set price',
                            selected: !_acceptBids,
                            onTap: () => setState(() => _acceptBids = false),
                          ),
                        ),
                        const SizedBox(width: Gap.md),
                        Expanded(
                          child: ChoiceTile(
                            icon: Icons.gavel,
                            title: 'Accept bids',
                            caption: 'Receive offers and compare bids',
                            selected: _acceptBids,
                            onTap: () => setState(() => _acceptBids = true),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            BottomActionBar(
              child: PrimaryButton('Continue', onPressed: () => Navigator.pushNamed(context, Routes.postAdDetails)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _categoryNode((String, IconData, List<String>) node, {bool forceOpen = false}) {
    final (name, icon, subs) = node;
    final open = forceOpen || _expanded == name;
    return Column(
      children: [
        InkWell(
          onTap: () => setState(() => _expanded = open ? '' : name),
          child: Padding(
            padding: const EdgeInsets.all(Gap.md),
            child: Row(
              children: [
                Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: open ? AppColors.secondaryContainer : AppColors.surfaceLow,
                    borderRadius: BorderRadius.circular(Radii.sm),
                  ),
                  child: Icon(icon, size: 20, color: open ? AppColors.primary : AppColors.onSurfaceVariant),
                ),
                const SizedBox(width: Gap.md),
                Expanded(child: Text(name, style: AppText.titleMd)),
                Icon(open ? Icons.expand_less : Icons.expand_more, color: AppColors.onSurfaceVariant),
              ],
            ),
          ),
        ),
        if (open)
          Container(
            color: AppColors.surfaceLow,
            padding: const EdgeInsets.symmetric(vertical: Gap.xs),
            child: Column(
              children: [
                for (final s in subs)
                  InkWell(
                    onTap: () => setState(() => _selected = s),
                    child: Container(
                      margin: const EdgeInsets.symmetric(horizontal: Gap.sm, vertical: 2),
                      padding: const EdgeInsets.symmetric(horizontal: Gap.md, vertical: Gap.sm + 2),
                      decoration: BoxDecoration(
                        color: _selected == s ? AppColors.secondaryContainer : null,
                        borderRadius: BorderRadius.circular(Radii.sm),
                      ),
                      child: Row(
                        children: [
                          const SizedBox(width: 36),
                          Expanded(
                            child: Text(
                              s,
                              style: AppText.bodyMd.copyWith(
                                color: _selected == s ? AppColors.primary : AppColors.onSurface,
                                fontWeight: _selected == s ? FontWeight.w600 : null,
                              ),
                            ),
                          ),
                          if (_selected == s) const Icon(Icons.check_circle, size: 18, color: AppColors.primary),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          ),
      ],
    );
  }
}
