import 'package:flutter/material.dart';

import '../../constants/app_constants.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_spacing.dart';
import '../../widgets/gov_app_bar.dart';
import '../../widgets/gov_buttons.dart';
import '../../widgets/gov_card.dart';
import '../../widgets/responsive_page.dart';

class SupportScreen extends StatelessWidget {
  const SupportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const GovAppBar(title: 'Help & Support', showBack: true),
      body: ResponsivePage(
        child: ListView(
          children: [
            GovCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Kisan Call Centre',
                    style: TextStyle(fontWeight: FontWeight.w900),
                  ),
                  Text(
                    AppConstants.helpline,
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      color: AppColors.agriculture,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const Text('Toll free support for agriculture advisory.'),
                  const SizedBox(height: AppSpacing.md),
                  GovPrimaryButton(
                    label: 'Create Grievance Ticket',
                    icon: Icons.assignment_outlined,
                    onPressed: () {},
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            const GovCard(
              child: Column(
                children: [
                  ListTile(
                    title: Text('How to check soil health report?'),
                    trailing: Icon(Icons.chevron_right),
                  ),
                  ListTile(
                    title: Text('How to apply for PM Fasal Bima Yojana?'),
                    trailing: Icon(Icons.chevron_right),
                  ),
                  ListTile(
                    title: Text('How to download land record?'),
                    trailing: Icon(Icons.chevron_right),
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
