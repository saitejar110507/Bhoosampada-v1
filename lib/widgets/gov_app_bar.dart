import 'package:flutter/material.dart';

import '../constants/app_constants.dart';
import '../constants/assets.dart';
import '../theme/app_spacing.dart';

class GovAppBar extends StatelessWidget implements PreferredSizeWidget {
  const GovAppBar({
    required this.title,
    this.subtitle,
    this.actions,
    this.showBack = false,
    super.key,
  });

  final String title;
  final String? subtitle;
  final List<Widget>? actions;
  final bool showBack;

  @override
  Size get preferredSize => const Size.fromHeight(64);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      automaticallyImplyLeading: showBack,
      titleSpacing: showBack ? 0 : AppSpacing.md,
      title: Row(
        children: [
          Semantics(
            label: 'Government of India Emblem',
            child: ClipRRect(
              borderRadius: BorderRadius.circular(2),
              child: Image.asset(
                AppAssets.emblem,
                height: 34,
                width: 24,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) =>
                    const Icon(Icons.account_balance),
              ),
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(title, maxLines: 1, overflow: TextOverflow.ellipsis),
                Text(
                  subtitle ?? AppConstants.ministry,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 11,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      actions: actions,
    );
  }
}
