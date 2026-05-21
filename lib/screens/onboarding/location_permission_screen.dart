import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_spacing.dart';
import '../../widgets/gov_app_bar.dart';
import '../../widgets/gov_buttons.dart';
import '../../widgets/responsive_page.dart';

class LocationPermissionScreen extends StatelessWidget {
  const LocationPermissionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const GovAppBar(title: 'Location Access', showBack: true),
      body: ResponsivePage(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 120,
              height: 120,
              decoration: const BoxDecoration(
                color: Color(0xFFEAF7EF),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.location_on_outlined,
                size: 72,
                color: AppColors.agriculture,
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            Text(
              'Enable Location',
              style: Theme.of(
                context,
              ).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w900),
            ),
            const SizedBox(height: AppSpacing.md),
            const Text(
              'Location helps provide accurate weather, market prices, crop advisory, and scheme eligibility for your district.',
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSpacing.xl),
            GovPrimaryButton(
              label: 'Allow Location Access',
              onPressed: () => context.go('/profile-setup'),
            ),
            TextButton(
              onPressed: () => context.go('/profile-setup'),
              child: const Text('Not Now'),
            ),
          ],
        ),
      ),
    );
  }
}
