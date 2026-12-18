import 'package:flutter/material.dart';

import '../../data/mock_data.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';
import '../../widgets/common.dart';

/// "Place your bid" bottom sheet shown over the listing detail.
Future<void> showPlaceBidSheet(BuildContext context, Listing listing) {
  return showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (_) => _PlaceBidSheet(listing: listing),
  );
}

class _PlaceBidSheet extends StatefulWidget {
  const _PlaceBidSheet({required this.listing});

  final Listing listing;

  @override
  State<_PlaceBidSheet> createState() => _PlaceBidSheetState();
}

class _PlaceBidSheetState extends State<_PlaceBidSheet> {
  static const _feeRate = 0.05;
  late final _amount = TextEditingController(text: '${(widget.listing.price * 0.96 / 10).round() * 10}');
  final _note = TextEditingController();

  double get _bid => double.tryParse(_amount.text.replaceAll(',', '')) ?? 0;

  @override
  void dispose() {
    _amount.dispose();
    _note.dispose();
    super.dispose();
  }

  void _submit() {
    if (_bid < 100) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text(r'Minimum bid is $100')));
      return;
    }
    Navigator.pop(context);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Bid of ${money(_bid, cents: true)} submitted to the seller')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = widget.listing;
    final fee = _bid * _feeRate;
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(Gap.page, 0, Gap.page, Gap.lg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(child: Text('Place your bid', style: AppText.headlineMd)),
                CircleIconButton(Icons.close, size: 36, onTap: () => Navigator.pop(context)),
              ],
            ),
            const SizedBox(height: Gap.lg),
            Container(
              padding: const EdgeInsets.all(Gap.md),
              decoration: BoxDecoration(color: AppColors.surfaceLow, borderRadius: BorderRadius.circular(Radii.base)),
              child: Row(
                children: [
                  AppImage(l.image, width: 48, height: 48, radius: Radii.sm),
                  const SizedBox(width: Gap.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(l.title, style: AppText.titleMd, overflow: TextOverflow.ellipsis),
                        Text(
                          'Asking ${money(l.price)} • Avg bid ${money((l.price * 0.953).round())}',
                          style: AppText.bodySm,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: Gap.lg),
            LabeledField(
              label: 'Bid amount',
              controller: _amount,
              prefix: r'$',
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              onChanged: (_) => setState(() {}),
            ),
            const SizedBox(height: Gap.lg),
            const LabeledDropdown(
              label: 'Delivery time',
              items: [
                'Local pickup within 2 days',
                'Local pickup this weekend',
                'Insured local courier (3–5 days)',
              ],
            ),
            const SizedBox(height: Gap.lg),
            Row(
              children: [
                Expanded(
                  child: Text('Proposal note', style: AppText.labelMd.copyWith(color: AppColors.onSurfaceVariant)),
                ),
                Text('${_note.text.length}/500', style: AppText.bodySm),
              ],
            ),
            const SizedBox(height: Gap.xs + 2),
            TextField(
              controller: _note,
              maxLines: 3,
              maxLength: 500,
              style: AppText.bodyMd,
              onChanged: (_) => setState(() {}),
              decoration: InputDecoration(
                hintText: 'Share pickup availability or any questions for ${widget.listing.seller.name.split(' ').first}...',
                counterText: '',
              ),
            ),
            const SizedBox(height: Gap.lg),
            Container(
              padding: const EdgeInsets.all(Gap.md),
              decoration: BoxDecoration(color: AppColors.surfaceLow, borderRadius: BorderRadius.circular(Radii.base)),
              child: Column(
                children: [
                  InfoRow('Your bid', money(_bid, cents: true)),
                  InfoRow('Platform fee (5%)', money(-fee, cents: true)),
                  const Divider(),
                  InfoRow(
                    'Net payout to seller',
                    money(_bid - fee, cents: true),
                    labelStyle: AppText.labelLg,
                    valueStyle: AppText.headlineSm.copyWith(color: AppColors.primary),
                  ),
                ],
              ),
            ),
            const SizedBox(height: Gap.lg),
            PrimaryButton('Submit Bid', icon: Icons.gavel, color: AppColors.bid, foreground: AppColors.onBid, onPressed: _submit),
          ],
        ),
      ),
    );
  }
}
