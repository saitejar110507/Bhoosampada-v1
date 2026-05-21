import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../providers/app_providers.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_spacing.dart';
import '../../widgets/async_value_view.dart';
import '../../widgets/gov_card.dart';
import '../../widgets/responsive_page.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ResponsivePage(
      child: AsyncValueView(
        value: ref.watch(profileProvider),
        data: (profile) => ListView(
          children: [
            GovCard(
              child: Row(
                children: [
                  const CircleAvatar(
                    radius: 34,
                    backgroundColor: AppColors.primaryLight,
                    child: Icon(
                      Icons.person,
                      color: AppColors.primary,
                      size: 36,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          profile.name,
                          style: Theme.of(context).textTheme.titleLarge
                              ?.copyWith(fontWeight: FontWeight.w900),
                        ),
                        Text(profile.mobile),
                        Text(profile.location),
                      ],
                    ),
                  ),
                  Chip(
                    label: const Text('Farmer'),
                    backgroundColor: const Color(0xFFEAF7EF),
                    side: BorderSide.none,
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            GovCard(
              child: Column(
                children: [
                  _ProfileTile(
                    Icons.person_outline,
                    'My Profile',
                    'Edit personal and farm details',
                    () => context.push('/edit-profile'),
                  ),
                  _ProfileTile(
                    Icons.language_outlined,
                    'Language',
                    'English',
                    () => context.go('/language'),
                  ),
                  _ProfileTile(
                    Icons.notifications_outlined,
                    'Notification Settings',
                    'All alerts enabled',
                    () => context.push('/settings'),
                  ),
                  _ProfileTile(
                    Icons.sync_outlined,
                    'Offline Sync Status',
                    'Last synced: 21 May 2026, 10:30 AM',
                    () {},
                  ),
                  _ProfileTile(
                    Icons.privacy_tip_outlined,
                    'Privacy & Security',
                    'Data sharing consent enabled',
                    () => context.push('/settings'),
                  ),
                  _ProfileTile(
                    Icons.help_outline,
                    'Help & FAQ',
                    'Support and grievance assistance',
                    () => context.push('/support'),
                  ),
                  _ProfileTile(
                    Icons.info_outline,
                    'About BHOOSAMPADA',
                    'Version 1.0.0',
                    () {},
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            OutlinedButton.icon(
              onPressed: () => context.go('/login'),
              icon: const Icon(Icons.logout, color: AppColors.error),
              label: const Text(
                'Logout',
                style: TextStyle(color: AppColors.error),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ProfileTile extends StatelessWidget {
  const _ProfileTile(this.icon, this.title, this.subtitle, this.onTap);

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: AppColors.primary),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w800)),
      subtitle: Text(subtitle),
      trailing: const Icon(Icons.chevron_right),
      onTap: onTap,
    );
  }
}
