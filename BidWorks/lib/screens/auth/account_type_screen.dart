import 'package:flutter/material.dart';

import '../../app/routes.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';
import '../../widgets/common.dart';

class AccountTypeScreen extends StatefulWidget {
  const AccountTypeScreen({super.key});

  @override
  State<AccountTypeScreen> createState() => _AccountTypeScreenState();
}

class _AccountTypeScreenState extends State<AccountTypeScreen> {
  int _selected = 0;

  static const _types = [
    (
      Icons.person_outline,
      'Individual',
      'Freelancer, consultant, or personal seller',
      [
        'Bid on projects and list personal items',
        'Showcase skills, portfolio, and hourly rates',
        'Fast ID verification for escrow payouts',
      ],
    ),
    (
      Icons.apartment_outlined,
      'Company / Business',
      'Dealerships, agencies, and verified stores',
      [
        'Manage bulk inventory and multi-user teams',
        'Display verified business badge on listings',
        'Dedicated invoicing and corporate payouts',
      ],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TopBar(
              // Reached straight from onboarding there is nothing to pop, so go back to it.
              onLeading: () => Navigator.canPop(context)
                  ? Navigator.pop(context)
                  : Navigator.pushReplacementNamed(context, Routes.onboarding),
              trailing: TextButton(
                onPressed: () => Navigator.pushReplacementNamed(context, Routes.signIn),
                child: Text('Sign In', style: AppText.labelLg.copyWith(color: AppColors.primary)),
              ),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(Gap.page),
                children: [
                  Text("Choose how you'd like to register", style: AppText.headlineLg),
                  const SizedBox(height: Gap.sm),
                  Text(
                    'Select the account type that best matches how you buy, sell, or offer services.',
                    style: AppText.bodyMd.copyWith(color: AppColors.onSurfaceVariant),
                  ),
                  const SizedBox(height: Gap.xl),
                  for (var i = 0; i < _types.length; i++) ...[
                    _TypeCard(data: _types[i], selected: _selected == i, onTap: () => setState(() => _selected = i)),
                    const SizedBox(height: Gap.md),
                  ],
                ],
              ),
            ),
            BottomActionBar(
              child: PrimaryButton('Get Started', onPressed: () => Navigator.pushNamed(context, Routes.register)),
            ),
          ],
        ),
      ),
    );
  }
}

class _TypeCard extends StatelessWidget {
  const _TypeCard({required this.data, required this.selected, required this.onTap});

  final (IconData, String, String, List<String>) data;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final (icon, title, caption, perks) = data;
    return SurfaceCard(
      onTap: onTap,
      color: selected ? AppColors.secondaryContainer : AppColors.surfaceLowest,
      borderColor: selected ? AppColors.primary : AppColors.outlineVariant,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: selected ? AppColors.primary : AppColors.surfaceLow,
                  borderRadius: BorderRadius.circular(Radii.base),
                ),
                child: Icon(icon, color: selected ? AppColors.onPrimary : AppColors.onSurfaceVariant),
              ),
              const SizedBox(width: Gap.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: AppText.headlineSm),
                    Text(caption, style: AppText.bodySm),
                  ],
                ),
              ),
              Icon(
                selected ? Icons.check_circle : Icons.radio_button_unchecked,
                color: selected ? AppColors.primary : AppColors.outline,
              ),
            ],
          ),
          const SizedBox(height: Gap.md),
          for (final p in perks)
            Padding(
              padding: const EdgeInsets.only(top: Gap.xs + 2),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(Icons.check, size: 16, color: AppColors.success),
                  const SizedBox(width: Gap.sm),
                  Expanded(child: Text(p, style: AppText.bodyMd)),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
