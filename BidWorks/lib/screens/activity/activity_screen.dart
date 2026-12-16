import 'package:flutter/material.dart';

import '../../app/routes.dart';
import '../../data/mock_data.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';
import '../../widgets/common.dart';
import '../chat/chat_list.dart';
import '../main_shell.dart';

enum ActivityTab { orders, ads, bids, chats }

class ActivityScreen extends StatefulWidget {
  const ActivityScreen({super.key, this.initialTab = ActivityTab.orders});

  final ActivityTab initialTab;

  @override
  State<ActivityScreen> createState() => _ActivityScreenState();
}

class _ActivityScreenState extends State<ActivityScreen> {
  late ActivityTab _tab = widget.initialTab;
  bool _previewEmpty = false;
  final Set<Bid> _withdrawn = {};

  static const _labels = {
    ActivityTab.orders: 'Orders',
    ActivityTab.ads: 'My Ads',
    ActivityTab.bids: 'My Bids',
    ActivityTab.chats: 'Chats',
  };

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(Gap.page, Gap.md, Gap.page, Gap.md),
            child: Row(
              children: [
                Expanded(child: Text('Activity', style: AppText.headlineLg)),
                if (_tab == ActivityTab.bids && !_previewEmpty)
                  Text('${ActivityData.bids.length} bids', style: AppText.bodySm)
                else
                  OutlinedButton(
                    onPressed: () => setState(() => _previewEmpty = !_previewEmpty),
                    style: OutlinedButton.styleFrom(
                      backgroundColor: AppColors.surfaceLowest,
                      side: const BorderSide(color: AppColors.outlineVariant),
                      shape: const StadiumBorder(),
                      visualDensity: VisualDensity.compact,
                    ),
                    child: Text(
                      _previewEmpty ? 'Show data' : 'Preview empty',
                      style: AppText.labelMd.copyWith(color: AppColors.onSurfaceVariant),
                    ),
                  ),
              ],
            ),
          ),
          // Segmented tabs
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: Gap.page),
            child: Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(color: AppColors.surfaceLow, borderRadius: BorderRadius.circular(99)),
              child: Row(
                children: [
                  for (final t in ActivityTab.values)
                    Expanded(
                      child: GestureDetector(
                        onTap: () => setState(() => _tab = t),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 150),
                          padding: const EdgeInsets.symmetric(vertical: Gap.sm),
                          decoration: BoxDecoration(
                            color: _tab == t ? AppColors.surfaceLowest : Colors.transparent,
                            borderRadius: BorderRadius.circular(99),
                            boxShadow: _tab == t
                                ? [BoxShadow(color: AppColors.scrim.withValues(alpha: 0.06), blurRadius: 4, offset: const Offset(0, 1))]
                                : null,
                          ),
                          child: Text(
                            _labels[t]!,
                            textAlign: TextAlign.center,
                            style: AppText.labelMd.copyWith(
                              color: _tab == t ? AppColors.primary : AppColors.onSurfaceVariant,
                            ),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
          const SizedBox(height: Gap.md),
          Expanded(child: _previewEmpty ? _empty() : _content()),
        ],
      ),
    );
  }

  Widget _content() => switch (_tab) {
        ActivityTab.orders => ListView(
            padding: const EdgeInsets.fromLTRB(Gap.page, 0, Gap.page, Gap.xl),
            children: [
              for (final o in ActivityData.orders)
                _RowCard(
                  image: o.listing.image,
                  title: o.listing.title,
                  status: o.status,
                  lines: [money(o.amount), o.party, o.date],
                  onTap: () => Navigator.pushNamed(context, Routes.orderDetail),
                ),
            ],
          ),
        ActivityTab.ads => ListView(
            padding: const EdgeInsets.fromLTRB(Gap.page, 0, Gap.page, Gap.xl),
            children: [
              _RowCard(
                image: MockData.breville.image,
                title: MockData.breville.title,
                status: Status.live,
                lines: const [r'$940', '24 views • 3 bids'],
                onTap: () => Navigator.pushNamed(context, Routes.listingDetail, arguments: MockData.breville),
              ),
            ],
          ),
        ActivityTab.bids => ListView(
            padding: const EdgeInsets.fromLTRB(Gap.page, 0, Gap.page, Gap.xl),
            children: [for (final b in ActivityData.bids) _bidCard(b)],
          ),
        ActivityTab.chats => const ChatList(),
      };

  Widget _bidCard(Bid b) {
    final withdrawn = _withdrawn.contains(b);
    final status = withdrawn ? Status.withdrawn : b.status;
    final highlight = status == Status.pending || status == Status.accepted;
    return Padding(
      padding: const EdgeInsets.only(bottom: Gap.md),
      child: SurfaceCard(
        onTap: () => Navigator.pushNamed(context, Routes.listingDetail, arguments: b.listing),
        child: Column(
          children: [
            Row(
              children: [
                AppImage(b.listing.image, width: 56, height: 56, radius: Radii.sm),
                const SizedBox(width: Gap.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(b.title, style: AppText.titleMd, overflow: TextOverflow.ellipsis),
                      Text(withdrawn ? 'Withdrawn just now' : b.subtitle, style: AppText.bodySm),
                    ],
                  ),
                ),
                Pill.status(status),
              ],
            ),
            const SizedBox(height: Gap.md),
            Container(
              padding: const EdgeInsets.all(Gap.md),
              decoration: BoxDecoration(color: AppColors.surfaceLow, borderRadius: BorderRadius.circular(Radii.base)),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Bid amount', style: AppText.bodySm),
                        Text(money(b.amount, cents: true), style: AppText.headlineSm),
                      ],
                    ),
                  ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('You receive', style: AppText.bodySm),
                        Text(
                          money(b.net, cents: true),
                          style: AppText.headlineSm.copyWith(
                            color: highlight ? AppColors.primary : AppColors.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (status == Status.pending)
                    OutlinedButton(
                      onPressed: () => _confirmWithdraw(b),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppColors.error,
                        side: const BorderSide(color: AppColors.outlineVariant),
                        shape: const StadiumBorder(),
                      ),
                      child: Text('Withdraw', style: AppText.labelMd.copyWith(color: AppColors.error)),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _confirmWithdraw(Bid b) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Withdraw bid?'),
        content: Text('Your bid of ${money(b.amount, cents: true)} on ${b.title} will be withdrawn.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancel')),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Withdraw', style: TextStyle(color: AppColors.error)),
          ),
        ],
      ),
    );
    if (ok == true) setState(() => _withdrawn.add(b));
  }

  Widget _empty() => ListView(
        padding: const EdgeInsets.all(Gap.page),
        children: [
          SurfaceCard(
            padding: const EdgeInsets.all(Gap.xl),
            child: Column(
              children: [
                Container(
                  width: 64,
                  height: 64,
                  decoration: const BoxDecoration(color: AppColors.surfaceLow, shape: BoxShape.circle),
                  child: const Icon(Icons.inbox_outlined, size: 32, color: AppColors.onSurfaceVariant),
                ),
                const SizedBox(height: Gap.lg),
                Text('Nothing here yet', style: AppText.headlineSm),
                const SizedBox(height: Gap.xs),
                Text(
                  'Your active orders, bids, and listings will appear here as soon as you start trading.',
                  textAlign: TextAlign.center,
                  style: AppText.bodyMd.copyWith(color: AppColors.onSurfaceVariant),
                ),
                const SizedBox(height: Gap.lg),
                PrimaryButton('Browse Marketplace', onPressed: () => MainShell.goTo(context, ShellTab.explore)),
              ],
            ),
          ),
        ],
      );
}

class _RowCard extends StatelessWidget {
  const _RowCard({required this.image, required this.title, required this.status, required this.lines, this.onTap});

  final String image;
  final String title;
  final Status status;
  final List<String> lines;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: Gap.md),
      child: SurfaceCard(
        onTap: onTap,
        padding: const EdgeInsets.all(Gap.md),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AppImage(image, width: 64, height: 64, radius: Radii.sm),
            const SizedBox(width: Gap.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(child: Text(title, style: AppText.titleMd, maxLines: 2, overflow: TextOverflow.ellipsis)),
                      const SizedBox(width: Gap.sm),
                      Pill.status(status),
                    ],
                  ),
                  const SizedBox(height: Gap.xs),
                  Text(lines.first, style: AppText.headlineSm),
                  for (final l in lines.skip(1)) Text(l, style: AppText.bodySm),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
