import 'package:flutter/material.dart';

import '../theme/app_spacing.dart';
import '../theme/theme_context_extension.dart';

class AppSectionCard extends StatelessWidget {
  const AppSectionCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.child,
    this.tooltip,
  });

  final String title;
  final String subtitle;
  final String? tooltip;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    final colors = context.colors;

    final card = Card(
      child: Padding(
        padding: AppSpacing.cardPadding,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: theme.textTheme.titleLarge),
            const SizedBox(height: AppSpacing.xs),
            Text(
              subtitle,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: colors.textSecondary,
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            child,
          ],
        ),
      ),
    );

    if (tooltip == null) {
      return card;
    }

    return Tooltip(message: tooltip!, child: card);
  }
}
