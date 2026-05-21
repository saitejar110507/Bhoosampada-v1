import 'package:flutter/material.dart';

import '../../theme/app_spacing.dart';
import '../../widgets/gov_app_bar.dart';
import '../../widgets/gov_buttons.dart';
import '../../widgets/gov_card.dart';
import '../../widgets/responsive_page.dart';

class SchemeApplyScreen extends StatelessWidget {
  const SchemeApplyScreen({required this.schemeName, super.key});

  final String schemeName;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: GovAppBar(title: schemeName, showBack: true),
      body: ResponsivePage(
        child: ListView(
          children: [
            GovCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Eligibility Check',
                    style: TextStyle(fontWeight: FontWeight.w900),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  DropdownButtonFormField<String>(
                    initialValue: '2 - 5 acres',
                    decoration: const InputDecoration(labelText: 'Land Size'),
                    items:
                        const ['Below 2 acres', '2 - 5 acres', 'Above 5 acres']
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
                  const TextField(
                    decoration: InputDecoration(labelText: 'Survey Number'),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  const TextField(
                    decoration: InputDecoration(
                      labelText: 'Bank Account Last 4 Digits',
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  GovPrimaryButton(
                    label: 'Submit Application',
                    icon: Icons.check_circle_outline,
                    onPressed: () => showDialog<void>(
                      context: context,
                      builder: (context) => AlertDialog(
                        title: const Text('Application Saved'),
                        content: const Text(
                          'Your application details have been saved for review.',
                        ),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(context),
                            child: const Text('Close'),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            const GovCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Document Checklist',
                    style: TextStyle(fontWeight: FontWeight.w900),
                  ),
                  ListTile(
                    leading: Icon(Icons.check_circle_outline),
                    title: Text('Aadhaar Number'),
                  ),
                  ListTile(
                    leading: Icon(Icons.check_circle_outline),
                    title: Text('Bank Account'),
                  ),
                  ListTile(
                    leading: Icon(Icons.check_circle_outline),
                    title: Text('Land Record'),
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
