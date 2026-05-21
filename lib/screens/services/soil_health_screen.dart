import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../providers/app_providers.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_spacing.dart';
import '../../widgets/async_value_view.dart';
import '../../widgets/gov_alert_banner.dart';
import '../../widgets/gov_app_bar.dart';
import '../../widgets/gov_buttons.dart';
import '../../widgets/gov_card.dart';
import '../../widgets/responsive_page.dart';

class SoilHealthScreen extends ConsumerWidget {
  const SoilHealthScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: const GovAppBar(title: 'Soil Health', showBack: true),
      body: ResponsivePage(
        child: AsyncValueView(
          value: ref.watch(soilProvider),
          data: (nutrients) => ListView(
            children: [
              const GovAlertBanner(
                title: 'Soil Health Card',
                message:
                    'Latest soil test: 12 Jan 2026. Fertilizer advice is based on paddy crop selection.',
                severity: AlertSeverity.info,
              ),
              const SizedBox(height: AppSpacing.md),
              GridView.count(
                crossAxisCount: MediaQuery.sizeOf(context).width > 700 ? 4 : 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisSpacing: AppSpacing.sm,
                mainAxisSpacing: AppSpacing.sm,
                childAspectRatio: 1.25,
                children: nutrients
                    .map(
                      (nutrient) => GovCard(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              nutrient.name,
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            const SizedBox(height: AppSpacing.xs),
                            Text(
                              '${nutrient.value} ${nutrient.unit}',
                              style: Theme.of(context).textTheme.titleLarge
                                  ?.copyWith(
                                    color: AppColors.primary,
                                    fontWeight: FontWeight.w900,
                                  ),
                            ),
                            Text(nutrient.status),
                          ],
                        ),
                      ),
                    )
                    .toList(),
              ),
              const SizedBox(height: AppSpacing.md),
              GovCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Fertilizer Recommendation',
                      style: TextStyle(fontWeight: FontWeight.w900),
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    const Text(
                      'Apply Urea at 40 kg per acre and DAP at 20 kg per acre. Use lime application for acidic patches if confirmed by local soil testing lab.',
                    ),
                    const SizedBox(height: AppSpacing.md),
                    GovPrimaryButton(
                      label: 'Find Nearby Soil Testing Labs',
                      icon: Icons.location_on_outlined,
                      onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(
                            'Nearby soil lab lookup request has been recorded.',
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              const GovCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Manual Soil Test Entry',
                      style: TextStyle(fontWeight: FontWeight.w900),
                    ),
                    SizedBox(height: AppSpacing.sm),
                    TextField(
                      decoration: InputDecoration(labelText: 'pH Level'),
                    ),
                    SizedBox(height: AppSpacing.sm),
                    TextField(
                      decoration: InputDecoration(
                        labelText: 'Organic Carbon (%)',
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
