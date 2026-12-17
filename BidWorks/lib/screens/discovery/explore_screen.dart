import 'package:flutter/material.dart';

import '../../app/routes.dart';
import '../../data/mock_data.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';
import '../../widgets/common.dart';
import '../../widgets/listing_card.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  /// Set by other tabs (e.g. Home's category shortcuts) to open Explore pre-filtered.
  static final requestedCategory = ValueNotifier<String?>(null);

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  String _query = '';
  String? _category;

  @override
  void initState() {
    super.initState();
    _category = ExploreScreen.requestedCategory.value;
    ExploreScreen.requestedCategory.addListener(_onRequestedCategory);
  }

  @override
  void dispose() {
    ExploreScreen.requestedCategory.removeListener(_onRequestedCategory);
    super.dispose();
  }

  void _onRequestedCategory() {
    final c = ExploreScreen.requestedCategory.value;
    if (c != null) setState(() => _category = c);
  }

  List<Listing> get _results => MockData.all.where((l) {
        final q = _query.trim().toLowerCase();
        final matchesQuery = q.isEmpty || l.title.toLowerCase().contains(q) || l.location.toLowerCase().contains(q);
        final matchesCategory = _category == null || l.category == _category;
        return matchesQuery && matchesCategory;
      }).toList();

  Future<void> _pickCategory() async {
    final picked = await showModalBottomSheet<String?>(
      context: context,
      builder: (ctx) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(title: Text('All categories', style: AppText.labelLg), onTap: () => Navigator.pop(ctx, '')),
            for (final (name, icon) in MockData.categories)
              ListTile(
                leading: Icon(icon, color: AppColors.primary),
                title: Text(name, style: AppText.labelLg),
                trailing: _category == name ? const Icon(Icons.check, color: AppColors.primary) : null,
                onTap: () => Navigator.pop(ctx, name),
              ),
          ],
        ),
      ),
    );
    if (picked != null) setState(() => _category = picked.isEmpty ? null : picked);
  }

  @override
  Widget build(BuildContext context) {
    final results = _results;
    return SafeArea(
      bottom: false,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(Gap.page, Gap.md, Gap.page, 0),
            child: Row(
              children: [
                const BrandMark(size: 32),
                const SizedBox(width: Gap.sm),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('BidWorks', style: AppText.headlineSm),
                      Row(
                        children: [
                          const Icon(Icons.location_on_outlined, size: 14, color: AppColors.onSurfaceVariant),
                          Text('Portland, OR', style: AppText.bodySm),
                        ],
                      ),
                    ],
                  ),
                ),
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
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(Gap.page, Gap.md, Gap.page, Gap.sm),
            child: TextField(
              onChanged: (v) => setState(() => _query = v),
              style: AppText.bodyMd,
              decoration: InputDecoration(
                hintText: 'Search bikes, cameras, scooters...',
                prefixIcon: const Icon(Icons.search, size: 20),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(99),
                  borderSide: const BorderSide(color: AppColors.outlineVariant),
                ),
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
          ),
          SizedBox(
            height: 40,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: Gap.page),
              children: [
                _FilterPill(_category ?? 'Category', active: true, onTap: _pickCategory),
                for (final f in ['Brand', 'Location', 'Price'])
                  _FilterPill(f, onTap: () => showComingSoon(context, '$f filter')),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(Gap.page, Gap.md, Gap.page, Gap.sm),
            child: Row(
              children: [
                Expanded(child: Text('Fresh near you', style: AppText.headlineMd)),
                Text('${results.length} listings', style: AppText.bodySm),
              ],
            ),
          ),
          Expanded(
            child: results.isEmpty
                ? Center(child: Text('No listings match your search', style: AppText.bodyMd))
                : GridView.builder(
                    padding: const EdgeInsets.fromLTRB(Gap.page, 0, Gap.page, Gap.xl),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisSpacing: Gap.sm,
                      crossAxisSpacing: Gap.sm,
                      childAspectRatio: 0.76,
                    ),
                    itemCount: results.length,
                    itemBuilder: (_, i) => ListingGridCard(results[i]),
                  ),
          ),
        ],
      ),
    );
  }
}

class _FilterPill extends StatelessWidget {
  const _FilterPill(this.label, {this.active = false, required this.onTap});

  final String label;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: Gap.sm),
      child: Material(
        color: active ? AppColors.secondaryContainer : AppColors.surfaceLowest,
        shape: StadiumBorder(side: BorderSide(color: active ? AppColors.primary : AppColors.outlineVariant)),
        child: InkWell(
          customBorder: const StadiumBorder(),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: Gap.md),
            child: Row(
              children: [
                Text(label, style: AppText.labelMd.copyWith(color: active ? AppColors.primary : AppColors.onSurface)),
                const SizedBox(width: 2),
                Icon(Icons.expand_more, size: 16, color: active ? AppColors.primary : AppColors.onSurfaceVariant),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
