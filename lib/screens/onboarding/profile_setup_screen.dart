import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../theme/app_spacing.dart';
import '../../widgets/gov_app_bar.dart';
import '../../widgets/gov_buttons.dart';
import '../../widgets/responsive_page.dart';

class ProfileSetupScreen extends StatefulWidget {
  const ProfileSetupScreen({super.key});

  @override
  State<ProfileSetupScreen> createState() => _ProfileSetupScreenState();
}

class _ProfileSetupScreenState extends State<ProfileSetupScreen> {
  int step = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const GovAppBar(title: 'Complete Profile', showBack: true),
      body: ResponsivePage(
        child: ListView(
          children: [
            Stepper(
              currentStep: step,
              controlsBuilder: (context, details) => const SizedBox.shrink(),
              onStepTapped: (value) => setState(() => step = value),
              steps: [
                Step(
                  title: const Text('Farmer Details'),
                  isActive: step == 0,
                  content: Column(
                    children: [
                      const TextField(
                        decoration: InputDecoration(labelText: 'Full Name'),
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      const TextField(
                        decoration: InputDecoration(
                          labelText: 'Aadhaar Number (Optional)',
                        ),
                        keyboardType: TextInputType.number,
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      DropdownButtonFormField<String>(
                        initialValue: 'Male',
                        decoration: const InputDecoration(labelText: 'Gender'),
                        items: const ['Male', 'Female', 'Other']
                            .map(
                              (item) => DropdownMenuItem(
                                value: item,
                                child: Text(item),
                              ),
                            )
                            .toList(),
                        onChanged: (_) {},
                      ),
                    ],
                  ),
                ),
                Step(
                  title: const Text('Farm Details'),
                  isActive: step == 1,
                  content: Column(
                    children: [
                      const TextField(
                        decoration: InputDecoration(
                          labelText: 'Land Size (acres)',
                        ),
                        keyboardType: TextInputType.number,
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      DropdownButtonFormField<String>(
                        initialValue: 'Black Cotton Soil',
                        decoration: const InputDecoration(
                          labelText: 'Soil Type',
                        ),
                        items:
                            const [
                                  'Black Cotton Soil',
                                  'Red Soil',
                                  'Alluvial Soil',
                                  'Laterite Soil',
                                ]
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
                      Wrap(
                        spacing: AppSpacing.xs,
                        children: const [
                          FilterChip(
                            label: Text('Paddy'),
                            selected: true,
                            onSelected: null,
                          ),
                          FilterChip(
                            label: Text('Cotton'),
                            selected: true,
                            onSelected: null,
                          ),
                          FilterChip(
                            label: Text('Pulses'),
                            selected: true,
                            onSelected: null,
                          ),
                          FilterChip(
                            label: Text('Maize'),
                            selected: false,
                            onSelected: null,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.lg),
            GovPrimaryButton(
              label: step == 0 ? 'Continue' : 'Save & Continue',
              onPressed: () {
                if (step == 0) {
                  setState(() => step = 1);
                } else {
                  context.go('/home');
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
