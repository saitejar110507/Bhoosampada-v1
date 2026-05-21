import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../providers/app_providers.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_spacing.dart';
import '../../widgets/gov_app_bar.dart';
import '../../widgets/gov_buttons.dart';
import '../../widgets/gov_card.dart';
import '../../widgets/responsive_page.dart';

class LandRecordsScreen extends ConsumerStatefulWidget {
  const LandRecordsScreen({super.key});

  @override
  ConsumerState<LandRecordsScreen> createState() => _LandRecordsScreenState();
}

class _LandRecordsScreenState extends ConsumerState<LandRecordsScreen> {
  final controller = TextEditingController(text: '123/ABC');
  AsyncValue<Object?> record = const AsyncValue.data(null);

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  Future<void> fetch() async {
    setState(() => record = const AsyncValue.loading());
    try {
      final result = await ref
          .read(appRepositoryProvider)
          .landRecord(controller.text);
      setState(() => record = AsyncValue.data(result));
    } catch (error, stackTrace) {
      setState(() => record = AsyncValue.error(error, stackTrace));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const GovAppBar(title: 'Land Records', showBack: true),
      body: ResponsivePage(
        child: ListView(
          children: [
            TextField(
              controller: controller,
              decoration: const InputDecoration(
                labelText: 'Survey Number',
                prefixIcon: Icon(Icons.numbers_outlined),
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            GovPrimaryButton(
              label: 'Fetch Details',
              icon: Icons.search,
              onPressed: fetch,
            ),
            const SizedBox(height: AppSpacing.md),
            record.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (error, _) => GovCard(child: Text(error.toString())),
              data: (data) {
                if (data == null) return const SizedBox.shrink();
                final land = data as dynamic;
                return GovCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Record of Rights Summary',
                        style: TextStyle(fontWeight: FontWeight.w900),
                      ),
                      const Divider(),
                      _Row('Owner Name', land.owner as String),
                      _Row('Survey Number', land.surveyNumber as String),
                      _Row('Extent', land.extent as String),
                      _Row('Soil Type', land.soilType as String),
                      _Row('Village', land.village as String),
                      _Row('Mandal', land.mandal as String),
                      _Row('District', land.district as String),
                      _Row('Mutation Status', land.mutationStatus as String),
                      const SizedBox(height: AppSpacing.md),
                      GovOutlineButton(
                        label: 'Download ROR (PDF)',
                        icon: Icons.download_outlined,
                        onPressed: () =>
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text(
                                  'ROR document request has been recorded.',
                                ),
                              ),
                            ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _Row extends StatelessWidget {
  const _Row(this.label, this.value);

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
      child: Row(
        children: [
          SizedBox(
            width: 150,
            child: Text(
              label,
              style: const TextStyle(fontWeight: FontWeight.w800),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(color: AppColors.textPrimary),
            ),
          ),
        ],
      ),
    );
  }
}
