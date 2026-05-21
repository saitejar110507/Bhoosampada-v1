import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';

class GovAlertBanner extends StatelessWidget {
  const GovAlertBanner({
    required this.message,
    this.title = 'Important Advisory',
    this.severity = AlertSeverity.warning,
    super.key,
  });

  final String title;
  final String message;
  final AlertSeverity severity;

  @override
  Widget build(BuildContext context) {
    final color = switch (severity) {
      AlertSeverity.info => AppColors.primaryLight,
      AlertSeverity.success => const Color(0xFFEAF7EF),
      AlertSeverity.warning => AppColors.saffronLight,
      AlertSeverity.error => const Color(0xFFFEE4E2),
    };
    final iconColor = switch (severity) {
      AlertSeverity.info => AppColors.info,
      AlertSeverity.success => AppColors.success,
      AlertSeverity.warning => AppColors.warning,
      AlertSeverity.error => AppColors.error,
    };

    return Semantics(
      liveRegion: true,
      child: Container(
        padding: const EdgeInsets.all(AppSpacing.md),
        decoration: BoxDecoration(
          color: color,
          border: Border.all(color: iconColor.withValues(alpha: .35)),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(Icons.warning_amber_outlined, color: iconColor),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(fontWeight: FontWeight.w800),
                  ),
                  const SizedBox(height: AppSpacing.xxs),
                  Text(message),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

enum AlertSeverity { info, success, warning, error }
