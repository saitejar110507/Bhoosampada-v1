import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../providers/app_providers.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_spacing.dart';
import '../../widgets/async_value_view.dart';
import '../../widgets/gov_card.dart';
import '../../widgets/gov_data_table.dart';
import '../../widgets/responsive_page.dart';
import '../../widgets/section_header.dart';

class MarketScreen extends ConsumerWidget {
  const MarketScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final prices = ref.watch(marketProvider);

    return ResponsivePage(
      child: ListView(
        children: [
          Text(
            'Market Prices',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              color: AppColors.primary,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          Wrap(
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.sm,
            children: [
              SizedBox(
                width: 180,
                child: _Dropdown(
                  label: 'State',
                  value: 'Telangana',
                  values: const ['Telangana'],
                ),
              ),
              SizedBox(
                width: 180,
                child: _Dropdown(
                  label: 'District',
                  value: 'Hyderabad',
                  values: const ['Hyderabad', 'Ranga Reddy'],
                ),
              ),
              SizedBox(
                width: 180,
                child: _Dropdown(
                  label: 'Crop',
                  value: 'Paddy',
                  values: const ['Paddy', 'Cotton'],
                ),
              ),
              SizedBox(
                width: 180,
                child: _Dropdown(
                  label: 'Date',
                  value: '21 May 2026',
                  values: const ['21 May 2026'],
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          AsyncValueView(
            value: prices,
            data: (prices) => Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                GovCard(
                  child: GovDataTable(
                    columns: const [
                      'Market',
                      'Variety',
                      'Min',
                      'Max',
                      'Modal',
                      'Change',
                    ],
                    rows: prices
                        .map(
                          (price) => [
                            price.market,
                            price.variety,
                            'Rs. ${price.minPrice}',
                            'Rs. ${price.maxPrice}',
                            'Rs. ${price.modalPrice}',
                            '${price.changePercent > 0 ? '+' : ''}${price.changePercent}%',
                          ],
                        )
                        .toList(),
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
                const SectionHeader(title: 'Price Trend vs MSP'),
                GovCard(
                  child: SizedBox(
                    height: 240,
                    child: LineChart(
                      LineChartData(
                        minY: 1700,
                        maxY: 2300,
                        gridData: const FlGridData(show: true),
                        titlesData: const FlTitlesData(
                          topTitles: AxisTitles(
                            sideTitles: SideTitles(showTitles: false),
                          ),
                          rightTitles: AxisTitles(
                            sideTitles: SideTitles(showTitles: false),
                          ),
                        ),
                        lineBarsData: [
                          LineChartBarData(
                            color: AppColors.primary,
                            barWidth: 3,
                            spots: const [
                              FlSpot(1, 1880),
                              FlSpot(2, 1840),
                              FlSpot(3, 1900),
                              FlSpot(4, 1860),
                              FlSpot(5, 1920),
                              FlSpot(6, 1890),
                              FlSpot(7, 1980),
                            ],
                          ),
                          LineChartBarData(
                            color: AppColors.agriculture,
                            barWidth: 2,
                            dashArray: [6, 4],
                            spots: const [
                              FlSpot(1, 2040),
                              FlSpot(2, 2040),
                              FlSpot(3, 2040),
                              FlSpot(4, 2040),
                              FlSpot(5, 2040),
                              FlSpot(6, 2040),
                              FlSpot(7, 2040),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
                GovCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Transport & Net Realization Estimator',
                        style: TextStyle(fontWeight: FontWeight.w900),
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      const Text(
                        'Nearest mandi: Erragadda • Estimated transport cost: Rs. 120 per quintal',
                      ),
                      const SizedBox(height: AppSpacing.xs),
                      Text(
                        'Estimated net realization: Rs. 1,770 per quintal',
                        style: Theme.of(context).textTheme.titleMedium
                            ?.copyWith(
                              color: AppColors.agriculture,
                              fontWeight: FontWeight.w900,
                            ),
                      ),
                    ],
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

class _Dropdown extends StatelessWidget {
  const _Dropdown({
    required this.label,
    required this.value,
    required this.values,
  });

  final String label;
  final String value;
  final List<String> values;

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      initialValue: value,
      decoration: InputDecoration(labelText: label),
      items: values
          .map((item) => DropdownMenuItem(value: item, child: Text(item)))
          .toList(),
      onChanged: (_) {},
    );
  }
}
