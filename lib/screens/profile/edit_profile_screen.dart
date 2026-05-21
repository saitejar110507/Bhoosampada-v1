import 'package:flutter/material.dart';

import '../../theme/app_spacing.dart';
import '../../widgets/gov_app_bar.dart';
import '../../widgets/gov_buttons.dart';
import '../../widgets/gov_card.dart';
import '../../widgets/responsive_page.dart';

class EditProfileScreen extends StatelessWidget {
  const EditProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const GovAppBar(title: 'Edit Profile', showBack: true),
      body: ResponsivePage(
        child: ListView(
          children: [
            GovCard(
              child: Column(
                children: [
                  const TextField(
                    decoration: InputDecoration(labelText: 'Full Name'),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  const TextField(
                    decoration: InputDecoration(labelText: 'Mobile Number'),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  const TextField(
                    decoration: InputDecoration(labelText: 'Location'),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  const TextField(
                    decoration: InputDecoration(labelText: 'Land Size (acres)'),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  GovPrimaryButton(
                    label: 'Save Changes',
                    onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text(
                          'Profile changes have been saved for review.',
                        ),
                      ),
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
