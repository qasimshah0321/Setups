import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';
import '../../widgets/common.dart';

/// Registration step 1 of 5: choose Email/SMS and enter a 6-digit code.
class VerifyOtpScreen extends StatefulWidget {
  const VerifyOtpScreen({super.key});

  @override
  State<VerifyOtpScreen> createState() => _VerifyOtpScreenState();
}

class _VerifyOtpScreenState extends State<VerifyOtpScreen> {
  bool _email = true;
  int _seconds = 42;
  Timer? _timer;
  final _controllers = List.generate(6, (_) => TextEditingController());
  final _nodes = List.generate(6, (_) => FocusNode());

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  void _startTimer() {
    _timer?.cancel();
    setState(() => _seconds = 42);
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (_seconds == 0) return t.cancel();
      setState(() => _seconds--);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    for (final c in _controllers) {
      c.dispose();
    }
    for (final n in _nodes) {
      n.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const StepHeader(step: 2, total: 5, showBar: false),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(Gap.page),
                children: [
                  Text('Verify your identity', style: AppText.headlineLg),
                  const SizedBox(height: Gap.sm),
                  Text(
                    'Choose where to receive your 6-digit verification code.',
                    style: AppText.bodyMd.copyWith(color: AppColors.onSurfaceVariant),
                  ),
                  const SizedBox(height: Gap.xl),
                  Row(
                    children: [
                      Expanded(
                        child: ChoiceTile(
                          icon: Icons.mail_outline,
                          title: 'Email',
                          caption: 'elena...@example.com',
                          selected: _email,
                          onTap: () => setState(() => _email = true),
                        ),
                      ),
                      const SizedBox(width: Gap.md),
                      Expanded(
                        child: ChoiceTile(
                          icon: Icons.sms_outlined,
                          title: 'SMS',
                          caption: '+1 ••• ••• 0194',
                          selected: !_email,
                          onTap: () => setState(() => _email = false),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: Gap.lg),
                  SurfaceCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Enter 6-digit verification code', style: AppText.labelLg),
                        const SizedBox(height: Gap.md),
                        Row(
                          children: [
                            for (var i = 0; i < 6; i++) ...[
                              if (i > 0) const SizedBox(width: Gap.sm),
                              Expanded(child: _otpBox(i)),
                            ],
                          ],
                        ),
                        const SizedBox(height: Gap.lg),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text("Didn't receive a code?", style: AppText.bodySm),
                            GestureDetector(
                              onTap: _seconds == 0 ? _startTimer : null,
                              child: Text(
                                _seconds == 0 ? 'Resend code' : 'Resend in 00:${_seconds.toString().padLeft(2, '0')}',
                                style: AppText.labelMd.copyWith(color: AppColors.primary),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            BottomActionBar(
              // Opened from the register form, which continues at step 3 once this returns true.
              child: PrimaryButton('Verify & Continue', onPressed: () => Navigator.pop(context, true)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _otpBox(int i) {
    // Stitch: 48px tall, 8px corners, large tabular digits, 2px brand border on focus.
    OutlineInputBorder border(Color c, [double w = 1]) => OutlineInputBorder(
          borderRadius: BorderRadius.circular(Radii.sm),
          borderSide: BorderSide(color: c, width: w),
        );
    return SizedBox(
      height: 52,
      child: TextField(
        controller: _controllers[i],
        focusNode: _nodes[i],
        textAlign: TextAlign.center,
        textAlignVertical: TextAlignVertical.center,
        expands: true,
        maxLines: null,
        keyboardType: TextInputType.number,
        maxLength: 1,
        style: AppText.price(22).copyWith(color: AppColors.onSurface),
        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        decoration: InputDecoration(
          counterText: '',
          filled: true,
          fillColor: AppColors.surfaceLowest,
          contentPadding: EdgeInsets.zero,
          enabledBorder: border(AppColors.outlineVariant),
          focusedBorder: border(AppColors.primary, 2),
        ),
        onChanged: (v) {
          if (v.isNotEmpty && i < 5) _nodes[i + 1].requestFocus();
          if (v.isEmpty && i > 0) _nodes[i - 1].requestFocus();
        },
      ),
    );
  }
}
