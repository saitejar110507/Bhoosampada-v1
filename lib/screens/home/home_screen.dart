import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../providers/app_providers.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_spacing.dart';
import '../../utils/responsive.dart';
import '../../widgets/async_value_view.dart';
import '../../widgets/gov_alert_banner.dart';
import '../../widgets/gov_card.dart';
import '../../widgets/responsive_page.dart';
import '../../widgets/section_header.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profile = ref.watch(profileProvider);
    final weather = ref.watch(weatherProvider);
    final advisories = ref.watch(advisoriesProvider);

    return ResponsivePage(
      child: ListView(
        children: [
          AsyncValueView(
            value: profile,
            data: (profile) => Text(
              'Namaste, ${profile.name}',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w900,
                color: AppColors.primary,
              ),
            ),
            loading: const SkeletonBlock(height: 34),
          ),
          const SizedBox(height: AppSpacing.xs),
          const Text('Here is your agriculture dashboard for today.'),
          const SizedBox(height: AppSpacing.md),
          LayoutBuilder(
            builder: (context, constraints) {
              final wide = constraints.maxWidth > 760;
              return Flex(
                direction: wide ? Axis.horizontal : Axis.vertical,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    flex: wide ? 1 : 0,
                    child: AsyncValueView(
                      value: weather,
                      data: (weather) => GovCard(
                        onTap: () => context.push('/weather-detail'),
                        child: Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text('Today Weather'),
                                  Text(
                                    '${weather.temperature} C',
                                    style: Theme.of(context)
                                        .textTheme
                                        .displaySmall
                                        ?.copyWith(
                                          fontWeight: FontWeight.w900,
                                          color: AppColors.primary,
                                        ),
                                  ),
                                  Text(
                                    '${weather.condition} • ${weather.location}',
                                  ),
                                  const SizedBox(height: AppSpacing.xs),
                                  const Text('View 5-Day Forecast'),
                                ],
                              ),
                            ),
                            const Icon(
                              Icons.wb_cloudy_outlined,
                              size: 64,
                              color: AppColors.saffron,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  if (wide)
                    const SizedBox(width: AppSpacing.md)
                  else
                    const SizedBox(height: AppSpacing.md),
                  Expanded(
                    flex: wide ? 1 : 0,
                    child: AsyncValueView(
                      value: advisories,
                      data: (items) => GovCard(
                        onTap: () => context.push('/advisory-detail'),
                        child: Row(
                          children: [
                            const Icon(
                              Icons.eco_outlined,
                              color: AppColors.agriculture,
                              size: 42,
                            ),
                            const SizedBox(width: AppSpacing.md),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    items.first.title,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w900,
                                    ),
                                  ),
                                  const SizedBox(height: AppSpacing.xs),
                                  Text(items.first.detail),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
          const SizedBox(height: AppSpacing.md),
          const GovAlertBanner(
            title: 'Weather Advisory',
            message:
                'Heavy rainfall expected within 48 hours. Delay sowing in low-lying fields.',
          ),
          const SizedBox(height: AppSpacing.md),
          SectionHeader(
            title: 'Quick Actions',
            actionLabel: 'View All',
            onAction: () => context.go('/services'),
          ),
          GridView.count(
            crossAxisCount: Responsive.gridColumns(context, mobile: 3),
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisSpacing: AppSpacing.sm,
            mainAxisSpacing: AppSpacing.sm,
            childAspectRatio: 1.05,
            children: [
              _QuickAction(
                Icons.eco_outlined,
                'Crop Advisory',
                () => context.go('/advisory'),
              ),
              _QuickAction(
                Icons.storefront_outlined,
                'Market Prices',
                () => context.go('/market'),
              ),
              _QuickAction(
                Icons.cloud_outlined,
                'Weather',
                () => context.push('/weather-detail'),
              ),
              _QuickAction(
                Icons.map_outlined,
                'Land Records',
                () => context.push('/land-records'),
              ),
              _QuickAction(
                Icons.science_outlined,
                'Soil Health',
                () => context.push('/soil'),
              ),
              _QuickAction(
                Icons.support_agent_outlined,
                'Expert Connect',
                () => context.push('/expert'),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          const SectionHeader(title: 'Crop Calendar Preview'),
          AsyncValueView(
            value: ref.watch(calendarProvider),
            data: (items) => Column(
              children: items.take(3).map((item) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                  child: GovCard(
                    child: Row(
                      children: [
                        SizedBox(
                          width: 76,
                          child: Text(
                            item.period,
                            style: const TextStyle(fontWeight: FontWeight.w800),
                          ),
                        ),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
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
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}

class _QuickAction extends StatelessWidget {
  const _QuickAction(this.icon, this.label, this.onTap);

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GovCard(
      onTap: onTap,
      padding: const EdgeInsets.all(AppSpacing.sm),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: AppColors.primary, size: 30),
          const SizedBox(height: AppSpacing.xs),
          Text(
            label,
            textAlign: TextAlign.center,
            style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 12),
          ),
        ],
      ),
    );
  }
}
