import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_spacing.dart';
import '../../widgets/gov_alert_banner.dart';
import '../../widgets/gov_app_bar.dart';
import '../../widgets/gov_buttons.dart';
import '../../widgets/gov_card.dart';
import '../../widgets/responsive_page.dart';

class AdvisoryDetailScreen extends StatelessWidget {
  const AdvisoryDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const GovAppBar(title: 'Advisory Detail', showBack: true),
      body: ResponsivePage(
        child: ListView(
          children: [
            GovCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(
                        Icons.eco_outlined,
                        color: AppColors.agriculture,
                        size: 48,
                      ),
                      const SizedBox(width: AppSpacing.md),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Paddy Advisory',
                              style: Theme.of(context).textTheme.headlineSmall
                                  ?.copyWith(fontWeight: FontWeight.w900),
                            ),
                            const Text(
                              'Kharif Season 2026 • Hyderabad, Telangana',
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const Divider(height: 28),
                  const Text(
                    'Current Stage',
                    style: TextStyle(fontWeight: FontWeight.w800),
                  ),
                  const Text(
                    'Tillering stage. Maintain 2-5 cm water level and apply fertilizer as recommended.',
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            const GovAlertBanner(
              title: 'Recommended Action',
              message:
                  'Apply Urea at 40 kg per acre and MOP at 20 kg per acre as basal dose.',
              severity: AlertSeverity.success,
            ),
            const SizedBox(height: AppSpacing.md),
            GovCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Upcoming Tasks',
                    style: TextStyle(fontWeight: FontWeight.w900),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  _Task(
                    'Irrigation',
                    'Maintain field moisture for the next 3 days.',
                  ),
                  _Task(
                    'Fertilizer',
                    'Apply dose after drainage channels are clear.',
                  ),
                  _Task(
                    'Pest Monitoring',
                    'Check leaves for stem borer symptoms.',
                  ),
                  const SizedBox(height: AppSpacing.md),
                  GovPrimaryButton(
                    label: 'Talk to KVK Expert',
                    icon: Icons.support_agent_outlined,
                    onPressed: () {},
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

class _Task extends StatelessWidget {
  const _Task(this.title, this.subtitle);

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: const Icon(Icons.check_circle_outline, color: AppColors.success),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w800)),
      subtitle: Text(subtitle),
    );
  }
}
