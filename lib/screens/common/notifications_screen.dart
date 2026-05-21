import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../providers/app_providers.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_spacing.dart';
import '../../widgets/async_value_view.dart';
import '../../widgets/gov_app_bar.dart';
import '../../widgets/gov_card.dart';
import '../../widgets/responsive_page.dart';

class NotificationsScreen extends ConsumerWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: const GovAppBar(title: 'Notifications', showBack: true),
      body: ResponsivePage(
        child: AsyncValueView(
          value: ref.watch(notificationsProvider),
          data: (notifications) => ListView(
            children: [
              Wrap(
                spacing: AppSpacing.xs,
                children: const [
                  FilterChip(
                    label: Text('All'),
                    selected: true,
                    onSelected: null,
                  ),
                  FilterChip(
                    label: Text('Advisory'),
                    selected: false,
                    onSelected: null,
                  ),
                  FilterChip(
                    label: Text('Scheme'),
                    selected: false,
                    onSelected: null,
                  ),
                  FilterChip(
                    label: Text('Weather'),
                    selected: false,
                    onSelected: null,
                  ),
                  FilterChip(
                    label: Text('Market'),
                    selected: false,
                    onSelected: null,
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.md),
              ...notifications.map(
                (item) => Padding(
                  padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                  child: GovCard(
                    child: ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: Icon(item.icon, color: AppColors.primary),
                      title: Text(
                        item.title,
                        style: const TextStyle(fontWeight: FontWeight.w900),
                      ),
                      subtitle: Text(item.message),
                      trailing: Text(
                        item.time,
                        style: const TextStyle(fontSize: 12),
                      ),
                    ),
                  ),
                ),
              ),
              TextButton(
                onPressed: () {},
                child: const Text('Mark all as read'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
