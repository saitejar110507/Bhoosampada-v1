import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../providers/app_providers.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_spacing.dart';
import '../../widgets/async_value_view.dart';
import '../../widgets/gov_alert_banner.dart';
import '../../widgets/gov_app_bar.dart';
import '../../widgets/gov_card.dart';
import '../../widgets/responsive_page.dart';

class WeatherDetailScreen extends ConsumerWidget {
  const WeatherDetailScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final weather = ref.watch(weatherProvider);

    return Scaffold(
      appBar: const GovAppBar(title: 'Weather & Climate', showBack: true),
      body: ResponsivePage(
        child: ListView(
          children: [
            AsyncValueView(
              value: weather,
              data: (weather) => Column(
                children: [
                  GovCard(
                    child: Row(
                      children: [
                        const Icon(
                          Icons.wb_sunny_outlined,
                          color: AppColors.saffron,
                          size: 72,
                        ),
                        const SizedBox(width: AppSpacing.md),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                weather.location,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              Text(
                                '${weather.temperature} C',
                                style: Theme.of(context).textTheme.displaySmall
                                    ?.copyWith(
                                      color: AppColors.primary,
                                      fontWeight: FontWeight.w900,
                                    ),
                              ),
                              Text(
                                '${weather.condition} • Last updated ${DateFormat('dd MMM yyyy, hh:mm a').format(weather.lastUpdated)}',
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  Row(
                    children: [
                      Expanded(
                        child: _Metric('Humidity', '${weather.humidity}%'),
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      Expanded(
                        child: _Metric('Wind', '${weather.windSpeed} km/h'),
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      Expanded(
                        child: _Metric('Rain', '${weather.rainfallChance}%'),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.md),
                  const GovAlertBanner(
                    title: 'Extreme Weather Warning',
                    message:
                        'Unseasonal rain may affect sowing. Protect seed and keep drainage channels open.',
                    severity: AlertSeverity.error,
                  ),
                  const SizedBox(height: AppSpacing.md),
                  GovCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          '5-Day Forecast',
                          style: TextStyle(fontWeight: FontWeight.w900),
                        ),
                        const SizedBox(height: AppSpacing.sm),
                        Row(
                          children: weather.forecast
                              .map(
                                (day) => Expanded(
                                  child: Column(
                                    children: [
                                      Text(
                                        day.day,
                                        style: const TextStyle(
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                      Icon(day.icon, color: AppColors.primary),
                                      Text('${day.high}/${day.low} C'),
                                      Text(
                                        '${day.rainChance}% rain',
                                        style: const TextStyle(fontSize: 11),
                                      ),
                                    ],
                                  ),
                                ),
                              )
                              .toList(),
                        ),
                      ],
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

class _Metric extends StatelessWidget {
  const _Metric(this.label, this.value);

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return GovCard(
      child: Column(
        children: [
          Text(
            value,
            style: const TextStyle(
              fontWeight: FontWeight.w900,
              color: AppColors.primary,
            ),
          ),
          Text(label),
        ],
      ),
    );
  }
}
