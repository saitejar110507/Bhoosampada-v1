import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../providers/app_providers.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_spacing.dart';
import '../../widgets/async_value_view.dart';
import '../../widgets/gov_alert_banner.dart';
import '../../widgets/gov_buttons.dart';
import '../../widgets/gov_card.dart';
import '../../widgets/responsive_page.dart';

class AdvisoryScreen extends ConsumerWidget {
  const AdvisoryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return DefaultTabController(
      length: 3,
      child: Column(
        children: [
          const Material(
            color: Colors.white,
            child: TabBar(
              tabs: [
                Tab(text: 'Crop Calendar'),
                Tab(text: 'Recommendation'),
                Tab(text: 'Alerts'),
              ],
            ),
          ),
          Expanded(
            child: TabBarView(
              children: [
                ResponsivePage(
                  child: AsyncValueView(
                    value: ref.watch(calendarProvider),
                    data: (items) => ListView(
                      children: [
                        const SizedBox(height: AppSpacing.md),
                        Text(
                          'Paddy Crop Calendar - Kharif Season 2026',
                          style: Theme.of(context).textTheme.titleMedium
                              ?.copyWith(fontWeight: FontWeight.w900),
                        ),
                        const SizedBox(height: AppSpacing.md),
                        ...items.map(
                          (item) => Padding(
                            padding: const EdgeInsets.only(
                              bottom: AppSpacing.sm,
                            ),
                            child: GovCard(
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SizedBox(
                                    width: 80,
                                    child: Text(
                                      item.period,
                                      style: const TextStyle(
                                        fontWeight: FontWeight.w900,
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          item.title,
                                          style: const TextStyle(
                                            fontWeight: FontWeight.w800,
                                          ),
                                        ),
                                        Text(item.description),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                ResponsivePage(
                  child: ListView(
                    children: [
                      const SizedBox(height: AppSpacing.md),
                      GovCard(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'AI-based Crop Recommendation',
                              style: TextStyle(fontWeight: FontWeight.w900),
                            ),
                            const SizedBox(height: AppSpacing.md),
                            DropdownButtonFormField<String>(
                              initialValue: 'Black Cotton Soil',
                              decoration: const InputDecoration(
                                labelText: 'Soil Type',
                              ),
                              items:
                                  const [
                                        'Black Cotton Soil',
                                        'Red Soil',
                                        'Alluvial Soil',
                                      ]
                                      .map(
                                        (item) => DropdownMenuItem(
                                          value: item,
                                          child: Text(item),
                                        ),
                                      )
                                      .toList(),
                              onChanged: (_) {},
                            ),
                            const SizedBox(height: AppSpacing.sm),
                            DropdownButtonFormField<String>(
                              initialValue: 'Kharif 2026',
                              decoration: const InputDecoration(
                                labelText: 'Season',
                              ),
                              items: const ['Kharif 2026', 'Rabi 2026']
                                  .map(
                                    (item) => DropdownMenuItem(
                                      value: item,
                                      child: Text(item),
                                    ),
                                  )
                                  .toList(),
                              onChanged: (_) {},
                            ),
                            const SizedBox(height: AppSpacing.md),
                            GovPrimaryButton(
                              label: 'Get Recommendation',
                              onPressed: () => context.push('/advisory-detail'),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: AppSpacing.md),
                      GovCard(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                const Icon(
                                  Icons.grass_outlined,
                                  color: AppColors.agriculture,
                                  size: 42,
                                ),
                                const SizedBox(width: AppSpacing.md),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Recommended Crop',
                                        style: Theme.of(
                                          context,
                                        ).textTheme.labelLarge,
                                      ),
                                      Text(
                                        'Paddy',
                                        style: Theme.of(context)
                                            .textTheme
                                            .headlineSmall
                                            ?.copyWith(
                                              fontWeight: FontWeight.w900,
                                            ),
                                      ),
                                      const Text('Match score: 90%'),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            const Divider(),
                            const Text(
                              'Suitable for black cotton soil, forecast rainfall, and current market demand.',
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                ResponsivePage(
                  child: AsyncValueView(
                    value: ref.watch(advisoriesProvider),
                    data: (items) => ListView(
                      children: [
                        const SizedBox(height: AppSpacing.md),
                        ...items.map(
                          (item) => Padding(
                            padding: const EdgeInsets.only(
                              bottom: AppSpacing.sm,
                            ),
                            child: GovAlertBanner(
                              title: item.title,
                              message: item.detail,
                              severity: item.status == 'Action Required'
                                  ? AlertSeverity.warning
                                  : AlertSeverity.info,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
