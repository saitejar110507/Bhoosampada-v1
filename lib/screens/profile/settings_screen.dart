import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';
import '../../widgets/gov_app_bar.dart';
import '../../widgets/gov_card.dart';
import '../../widgets/responsive_page.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const GovAppBar(title: 'Settings', showBack: true),
      body: ResponsivePage(
        child: ListView(
          children: [
            GovCard(
              child: Column(
                children: [
                  SwitchListTile(
                    value: true,
                    onChanged: (_) {},
                    secondary: const Icon(
                      Icons.cloud_outlined,
                      color: AppColors.primary,
                    ),
                    title: const Text('Weather Alerts'),
                    subtitle: const Text(
                      'Notify for severe weather and rainfall.',
                    ),
                  ),
                  SwitchListTile(
                    value: true,
                    onChanged: (_) {},
                    secondary: const Icon(
                      Icons.storefront_outlined,
                      color: AppColors.primary,
                    ),
                    title: const Text('Market Price Alerts'),
                    subtitle: const Text(
                      'Notify when selected crops cross thresholds.',
                    ),
                  ),
                  SwitchListTile(
                    value: true,
                    onChanged: (_) {},
                    secondary: const Icon(
                      Icons.account_balance_outlined,
                      color: AppColors.primary,
                    ),
                    title: const Text('Scheme Deadline Alerts'),
                    subtitle: const Text(
                      'Notify about eligibility and application dates.',
                    ),
                  ),
                  SwitchListTile(
                    value: true,
                    onChanged: (_) {},
                    secondary: const Icon(
                      Icons.security_outlined,
                      color: AppColors.primary,
                    ),
                    title: const Text('Data Sharing Consent'),
                    subtitle: const Text(
                      'Use profile data for personalized advisory.',
                    ),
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
