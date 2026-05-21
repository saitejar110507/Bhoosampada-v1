import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../constants/assets.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_spacing.dart';
import '../../widgets/gov_app_bar.dart';
import '../../widgets/gov_buttons.dart';
import '../../widgets/gov_card.dart';
import '../../widgets/responsive_page.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const GovAppBar(title: 'Farmer Login', showBack: true),
      body: ResponsivePage(
        child: ListView(
          children: [
            GovCard(
              child: Column(
                children: [
                  Image.asset(AppAssets.icon, height: 96),
                  const SizedBox(height: AppSpacing.md),
                  Text(
                    'Secure access to agriculture services',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  const Text(
                    'Enter your registered mobile number to receive a one-time password.',
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            TextFormField(
              keyboardType: TextInputType.phone,
              autofillHints: const [AutofillHints.telephoneNumber],
              decoration: const InputDecoration(
                labelText: 'Mobile Number',
                prefixIcon: Icon(Icons.phone_android_outlined),
                prefixText: '+91 ',
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            GovPrimaryButton(
              label: 'Send OTP',
              icon: Icons.sms_outlined,
              onPressed: () => context.go('/otp'),
            ),
            const SizedBox(height: AppSpacing.sm),
            GovOutlineButton(
              label: 'Use Aadhaar eKYC (Optional)',
              icon: Icons.verified_user_outlined,
              onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text(
                    'Aadhaar eKYC verification is available in demo mode.',
                  ),
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.xl),
            const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.lock_outline, size: 18, color: AppColors.success),
                SizedBox(width: AppSpacing.xs),
                Flexible(
                  child: Text(
                    'Your data is secure with Government of India',
                    textAlign: TextAlign.center,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
