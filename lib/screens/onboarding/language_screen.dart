import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../constants/app_constants.dart';
import '../../constants/assets.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_spacing.dart';
import '../../widgets/gov_app_bar.dart';
import '../../widgets/gov_buttons.dart';
import '../../widgets/gov_card.dart';
import '../../widgets/responsive_page.dart';

class LanguageScreen extends StatelessWidget {
  const LanguageScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const languages = [
      'English',
      'Hindi',
      'Telugu',
      'Marathi',
      'Bengali',
      'Tamil',
    ];

    return Scaffold(
      appBar: const GovAppBar(title: 'Choose Language'),
      body: ResponsivePage(
        child: ListView(
          children: [
            GovCard(
              child: Column(
                children: [
                  Image.asset(AppAssets.digitalIndia, height: 48),
                  const SizedBox(height: AppSpacing.md),
                  Text(
                    AppConstants.appName,
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      color: AppColors.primary,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  const Text(
                    'Select your preferred interface language. English is enabled for this review build.',
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            ...languages.map(
              (language) => Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.xs),
                child: ListTile(
                  tileColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                    side: const BorderSide(color: AppColors.border),
                  ),
                  leading: CircleAvatar(
                    backgroundColor: language == 'English'
                        ? AppColors.agriculture
                        : AppColors.primaryLight,
                    child: Text(
                      language.substring(0, 2).toUpperCase(),
                      style: TextStyle(
                        color: language == 'English'
                            ? Colors.white
                            : AppColors.primary,
                        fontSize: 12,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                  title: Text(language),
                  trailing: language == 'English'
                      ? const Icon(Icons.check_circle, color: AppColors.success)
                      : const Icon(Icons.chevron_right),
                  onTap: () {},
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            GovPrimaryButton(
              label: 'Continue',
              onPressed: () => context.go('/login'),
            ),
          ],
        ),
      ),
    );
  }
}
