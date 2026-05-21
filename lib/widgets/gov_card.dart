import 'package:flutter/material.dart';

import '../theme/app_spacing.dart';

class GovCard extends StatelessWidget {
  const GovCard({
    required this.child,
    this.padding = const EdgeInsets.all(AppSpacing.md),
    this.onTap,
    this.margin = EdgeInsets.zero,
    super.key,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final VoidCallback? onTap;
  final EdgeInsetsGeometry margin;

  @override
  Widget build(BuildContext context) {
    final content = Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Padding(padding: padding, child: child),
      ),
    );

    if (margin == EdgeInsets.zero) return content;
    return Padding(padding: margin, child: content);
  }
}
