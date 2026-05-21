import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../providers/app_providers.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_spacing.dart';
import '../../widgets/async_value_view.dart';
import '../../widgets/gov_app_bar.dart';
import '../../widgets/gov_buttons.dart';
import '../../widgets/gov_card.dart';
import '../../widgets/responsive_page.dart';

class SchemesScreen extends ConsumerWidget {
  const SchemesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: const GovAppBar(title: 'Government Schemes', showBack: true),
      body: ResponsivePage(
        child: AsyncValueView(
          value: ref.watch(schemesProvider),
          data: (schemes) => ListView(
            children: [
              TextField(
                decoration: InputDecoration(
                  labelText: 'Search schemes',
                  prefixIcon: const Icon(Icons.search),
                  suffixIcon: IconButton(
                    onPressed: () {},
                    icon: const Icon(Icons.filter_list),
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              Wrap(
                spacing: AppSpacing.xs,
                children: const [
                  FilterChip(
                    label: Text('All'),
                    selected: true,
                    onSelected: null,
                  ),
                  FilterChip(
                    label: Text('Central'),
                    selected: false,
                    onSelected: null,
                  ),
                  FilterChip(
                    label: Text('State'),
                    selected: false,
                    onSelected: null,
                  ),
                  FilterChip(
                    label: Text('Eligible'),
                    selected: false,
                    onSelected: null,
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.md),
              ...schemes.map(
                (scheme) => Padding(
                  padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                  child: GovCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const Icon(
                              Icons.account_balance_outlined,
                              color: AppColors.agriculture,
                            ),
                            const SizedBox(width: AppSpacing.sm),
                            Expanded(
                              child: Text(
                                scheme.name,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w900,
                                ),
                              ),
                            ),
                            Chip(
                              label: Text(
                                scheme.isEligible ? 'Eligible' : 'Review',
                              ),
                              backgroundColor: scheme.isEligible
                                  ? const Color(0xFFEAF7EF)
                                  : AppColors.saffronLight,
                            ),
                          ],
                        ),
                        Text(scheme.department),
                        const SizedBox(height: AppSpacing.xs),
                        Text(scheme.description),
                        const SizedBox(height: AppSpacing.md),
                        Row(
                          children: [
                            Expanded(
                              child: GovOutlineButton(
                                label: 'Check Eligibility',
                                onPressed: () => context.push(
                                  '/scheme-apply?name=${Uri.encodeComponent(scheme.name)}',
                                ),
                              ),
                            ),
                            const SizedBox(width: AppSpacing.sm),
                            Expanded(
                              child: GovPrimaryButton(
                                label: 'Apply Now',
                                onPressed: () => context.push(
                                  '/scheme-apply?name=${Uri.encodeComponent(scheme.name)}',
                                ),
                              ),
                            ),
                          ],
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
    );
  }
}
