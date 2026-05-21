import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_spacing.dart';
import '../../utils/responsive.dart';
import '../../widgets/gov_card.dart';
import '../../widgets/responsive_page.dart';

class ServicesScreen extends StatelessWidget {
  const ServicesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final services = [
      _Service(
        Icons.map_outlined,
        'Land Records',
        'View land details and ROR',
        '/land-records',
      ),
      _Service(
        Icons.account_balance_outlined,
        'Government Schemes',
        'Check eligibility and apply',
        '/schemes',
      ),
      _Service(
        Icons.science_outlined,
        'Soil Health Card',
        'Nutrient status and advisory',
        '/soil',
      ),
      _Service(
        Icons.health_and_safety_outlined,
        'Crop Insurance',
        'PMFBY information and support',
        '/schemes',
      ),
      _Service(
        Icons.support_agent_outlined,
        'Expert Connect',
        'Talk to KVK experts',
        '/expert',
      ),
      _Service(
        Icons.notifications_active_outlined,
        'Alerts',
        'Weather and scheme notifications',
        '/notifications',
      ),
    ];

    return ResponsivePage(
      child: GridView.count(
        crossAxisCount: Responsive.gridColumns(context),
        crossAxisSpacing: AppSpacing.sm,
        mainAxisSpacing: AppSpacing.sm,
        childAspectRatio: MediaQuery.sizeOf(context).width < 380 ? .95 : 1.05,
        children: services
            .map(
              (service) => GovCard(
                onTap: () => context.push(service.path),
                padding: const EdgeInsets.all(AppSpacing.sm),
                child: Column(
                  children: [
                    Icon(service.icon, color: AppColors.primary, size: 34),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      service.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontWeight: FontWeight.w900,
                        fontSize: 13,
                        height: 1.15,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xxs),
                    Expanded(
                      child: Center(
                        child: Text(
                          service.subtitle,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          textAlign: TextAlign.center,
                          style: const TextStyle(fontSize: 12, height: 1.15),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            )
            .toList(),
      ),
    );
  }
}

class _Service {
  const _Service(this.icon, this.title, this.subtitle, this.path);

  final IconData icon;
  final String title;
  final String subtitle;
  final String path;
}
