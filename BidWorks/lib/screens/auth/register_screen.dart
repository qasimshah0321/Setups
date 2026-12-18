import 'package:flutter/material.dart';

import '../../app/routes.dart';
import '../../data/mock_data.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';
import '../../widgets/common.dart';

/// Sign-up after choosing an account type:
/// 1 Personal info, 2 Verify email/phone (OTP screen), 3 Skills & experience,
/// 4 Work mode & ID, 5 Review & submit.
/// Step 2 is its own screen; it opens after step 1 so the user verifies the
/// contact details they just entered, and the form resumes at step 3.
class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  int _step = 1;
  final Set<String> _skills = {'Product Design', 'Photography', 'Bike Tune-up'};
  bool _online = true;
  bool _onsite = false;

  void _back() {
    if (_step == 1) {
      Navigator.pop(context);
    } else {
      // Step 2 (verification) is already done, so going back from 3 returns to 1.
      setState(() => _step = _step == 3 ? 1 : _step - 1);
    }
  }

  Future<void> _next() async {
    if (_step == 1) {
      final verified = await Navigator.pushNamed(context, Routes.verifyOtp);
      if (verified == true && mounted) setState(() => _step = 3);
    } else if (_step == 5) {
      Navigator.pushNamedAndRemoveUntil(context, Routes.main, (_) => false);
    } else {
      setState(() => _step++);
    }
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: _step == 1,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _back();
      },
      child: Scaffold(
        body: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              StepHeader(step: _step, total: 5, onLeading: _back),
              Expanded(
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 250),
                  child: ListView(
                    key: ValueKey(_step),
                    padding: const EdgeInsets.all(Gap.page),
                    children: switch (_step) {
                      1 => _personal(),
                      3 => _skillsStep(),
                      4 => _workStep(),
                      _ => _review(),
                    },
                  ),
                ),
              ),
              BottomActionBar(child: PrimaryButton(_step == 5 ? 'Create Account' : 'Continue', onPressed: _next)),
            ],
          ),
        ),
      ),
    );
  }

  List<Widget> _intro(String title, String body) => [
        Text(title, style: AppText.headlineLg),
        const SizedBox(height: Gap.sm),
        Text(body, style: AppText.bodyMd.copyWith(color: AppColors.onSurfaceVariant)),
        const SizedBox(height: Gap.xl),
      ];

  List<Widget> _personal() => [
        ..._intro(
          'Personal information',
          'Add a profile photo and your contact details so buyers and clients can trust your profile.',
        ),
        Center(
          child: Stack(
            children: [
              Avatar(url: Img.avatar, size: 96),
              Positioned(
                right: 0,
                bottom: 0,
                child: GestureDetector(
                  onTap: () => showComingSoon(context, 'Photo upload'),
                  child: Container(
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      shape: BoxShape.circle,
                      border: Border.all(color: AppColors.surfaceLowest, width: 2),
                    ),
                    child: const Icon(Icons.photo_camera, size: 16, color: AppColors.onPrimary),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: Gap.sm),
        Center(child: Text('Tap camera to update photo', style: AppText.labelMd.copyWith(color: AppColors.primary))),
        const SizedBox(height: Gap.xl),
        SurfaceCard(
          child: Column(
            children: const [
              LabeledField(label: 'Full name', initialValue: 'Elena Vance'),
              SizedBox(height: Gap.lg),
              LabeledField(
                label: 'Email address',
                initialValue: 'elena.vance@example.com',
                keyboardType: TextInputType.emailAddress,
              ),
              SizedBox(height: Gap.lg),
              LabeledField(label: 'Phone number', initialValue: '+1 (503) 555-0194', keyboardType: TextInputType.phone),
              SizedBox(height: Gap.lg),
              LabeledField(label: 'Password', obscure: true, hint: 'Create a password'),
              SizedBox(height: Gap.lg),
              LabeledField(label: 'Confirm password', obscure: true, hint: 'Repeat your password'),
            ],
          ),
        ),
      ];

  List<Widget> _skillsStep() {
    Widget group(String title, List<String> skills) => Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: AppText.labelMd.copyWith(color: AppColors.onSurfaceVariant)),
            const SizedBox(height: Gap.sm),
            Wrap(
              spacing: Gap.sm,
              runSpacing: Gap.sm,
              children: [
                for (final s in skills)
                  _ToggleChip(
                    label: s,
                    selected: _skills.contains(s),
                    onTap: () => setState(() => _skills.contains(s) ? _skills.remove(s) : _skills.add(s)),
                  ),
              ],
            ),
          ],
        );

    return [
      ..._intro('Skills & experience', 'Select skills to match with service requests and share your background.'),
      SurfaceCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              style: AppText.bodyMd,
              decoration: InputDecoration(
                hintText: 'Search skills (e.g., UI Design, Plumbing)',
                prefixIcon: const Icon(Icons.search, size: 20),
                fillColor: AppColors.surfaceLow,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(99), borderSide: BorderSide.none),
                enabledBorder:
                    OutlineInputBorder(borderRadius: BorderRadius.circular(99), borderSide: BorderSide.none),
              ),
            ),
            const SizedBox(height: Gap.lg),
            group('Design & Creative', ['Product Design', 'Photography', 'Video Editing']),
            const SizedBox(height: Gap.lg),
            group('Tech & Repair', ['Bike Tune-up', 'Laptop Repair']),
          ],
        ),
      ),
      const SizedBox(height: Gap.lg),
      SurfaceCard(
        child: Column(
          children: const [
            LabeledField(label: 'Job title', initialValue: 'Senior Product Designer & Photographer'),
            SizedBox(height: Gap.lg),
            LabeledField(label: 'Years of experience', initialValue: '6', keyboardType: TextInputType.number),
            SizedBox(height: Gap.lg),
            LabeledField(
              label: 'Professional summary',
              maxLines: 3,
              initialValue: 'Experienced designer and vintage camera/bike collector based in Portland.',
            ),
            SizedBox(height: Gap.lg),
            LabeledField(label: 'Portfolio & LinkedIn URLs', initialValue: 'https://linkedin.com/in/elenavance'),
          ],
        ),
      ),
    ];
  }

  List<Widget> _workStep() => [
        ..._intro('Work mode & ID check', 'Choose how you work and upload a government ID for your verified badge.'),
        SurfaceCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text('Preferred work type', style: AppText.labelMd.copyWith(color: AppColors.onSurfaceVariant)),
              const SizedBox(height: Gap.sm),
              Row(
                children: [
                  Expanded(
                    child: ChoiceTile(
                      icon: Icons.laptop_mac,
                      title: 'Online',
                      selected: _online,
                      onTap: () => setState(() => _online = !_online),
                    ),
                  ),
                  const SizedBox(width: Gap.md),
                  Expanded(
                    child: ChoiceTile(
                      icon: Icons.location_on_outlined,
                      title: 'Onsite',
                      selected: _onsite,
                      onTap: () => setState(() => _onsite = !_onsite),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: Gap.lg),
              const LabeledDropdown(
                label: 'City & Country',
                items: ['Portland, United States', 'Seattle, United States', 'Dubai, UAE'],
              ),
            ],
          ),
        ),
        const SizedBox(height: Gap.lg),
        SurfaceCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text('Government ID document', style: AppText.labelMd.copyWith(color: AppColors.onSurfaceVariant)),
              const SizedBox(height: Gap.sm),
              SurfaceCard(
                color: AppColors.surfaceLow,
                onTap: () => showComingSoon(context, 'Document upload'),
                child: Column(
                  children: [
                    Icon(Icons.badge_outlined, color: AppColors.primary, size: 28),
                    const SizedBox(height: Gap.sm),
                    Text("Upload Passport or Driver's License", style: AppText.labelLg),
                    const SizedBox(height: 2),
                    Text('PNG, JPG, or PDF up to 10 MB', style: AppText.bodySm),
                  ],
                ),
              ),
              const SizedBox(height: Gap.lg),
              const LabeledField(label: 'Document expiry date', initialValue: '2029-08-15', prefixIcon: Icons.event),
            ],
          ),
        ),
      ];

  List<Widget> _review() {
    final mode = [if (_online) 'Online', if (_onsite) 'Onsite'].join(' & ');
    return [
      ..._intro('Review & submit', 'Confirm your details before activating your BidWorks Individual account.'),
      SurfaceCard(
        child: Column(
          children: [
            Row(
              children: [
                Avatar(url: Img.avatar, size: 48),
                const SizedBox(width: Gap.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Elena Vance', style: AppText.headlineSm),
                      Text('Senior Product Designer • Portland, US', style: AppText.bodySm),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: Gap.md),
            const Divider(),
            const SizedBox(height: Gap.sm),
            const InfoRow('Account Type', 'Individual'),
            InfoRow('Work Mode', mode.isEmpty ? 'Not set' : mode),
            InfoRow('Skills', '${_skills.length} selected'),
            InfoRow(
              'ID Verification',
              '',
              valueWidget: Pill('Ready to Verify', bg: AppColors.successContainer, fg: AppColors.onSuccessContainer),
            ),
          ],
        ),
      ),
    ];
  }
}

class _ToggleChip extends StatelessWidget {
  const _ToggleChip({required this.label, required this.selected, required this.onTap});

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 100),
        padding: const EdgeInsets.symmetric(horizontal: Gap.md, vertical: Gap.sm),
        decoration: BoxDecoration(
          color: selected ? AppColors.primary : AppColors.surfaceLow,
          borderRadius: BorderRadius.circular(99),
          border: Border.all(color: selected ? AppColors.primary : AppColors.outlineVariant),
        ),
        child: Text(label, style: AppText.labelMd.copyWith(color: selected ? AppColors.onPrimary : AppColors.onSurface)),
      ),
    );
  }
}
