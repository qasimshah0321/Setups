import 'package:flutter/material.dart';

import '../../app/routes.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';
import '../../widgets/common.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  bool _obscure = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(Gap.page),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: Gap.section),
                    const BrandMark(),
                    const SizedBox(height: Gap.xl),
                    Text('Welcome back', style: AppText.displayLg),
                    const SizedBox(height: Gap.sm),
                    Text(
                      'Sign in to manage your bids, listings, and secure orders.',
                      style: AppText.bodyLg.copyWith(color: AppColors.onSurfaceVariant),
                    ),
                    const SizedBox(height: Gap.xl),
                    SurfaceCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          const LabeledField(
                            label: 'Email address',
                            hint: 'elena.vance@example.com',
                            keyboardType: TextInputType.emailAddress,
                          ),
                          const SizedBox(height: Gap.lg),
                          LabeledField(
                            label: 'Password',
                            hint: 'Enter your password',
                            obscure: _obscure,
                            suffix: IconButton(
                              icon: Icon(
                                _obscure ? Icons.visibility_outlined : Icons.visibility_off_outlined,
                                size: 20,
                                color: AppColors.onSurfaceVariant,
                              ),
                              onPressed: () => setState(() => _obscure = !_obscure),
                            ),
                          ),
                          Align(
                            alignment: Alignment.centerRight,
                            child: TextButton(
                              onPressed: () => showComingSoon(context, 'Password reset'),
                              child: Text('Forgot Password?', style: AppText.labelMd.copyWith(color: AppColors.primary)),
                            ),
                          ),
                          const SizedBox(height: Gap.xs),
                          PrimaryButton(
                            'Sign In',
                            onPressed: () => Navigator.pushNamedAndRemoveUntil(context, Routes.main, (_) => false),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: Gap.lg),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("Don't have an account? ", style: AppText.bodyMd.copyWith(color: AppColors.onSurfaceVariant)),
                  GestureDetector(
                    onTap: () => Navigator.pushReplacementNamed(context, Routes.accountType),
                    child: Text('Sign Up', style: AppText.labelLg.copyWith(color: AppColors.primary)),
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
