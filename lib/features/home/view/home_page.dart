import 'package:flutter/material.dart';

import '../../../app/theme/app_icon_tokens.dart';
import '../../../app/theme/app_motion.dart';
import '../../../app/theme/app_radius.dart';
import '../../../app/theme/app_spacing.dart';
import '../../../app/theme/theme_context_extension.dart';
import '../../../app/widgets/app_section_card.dart';
import '../../../app/widgets/app_state_card.dart';
import '../../forms/view/forms_page.dart';
import '../../settings/view/settings_page.dart';
import '../view_model/home_view_model.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  static const routeName = '/';

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    final colors = context.colors;
    final brightness = theme.brightness;
    const viewModel = HomeViewModel();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Theme Showcase Home'),
        actions: [
          Tooltip(
            message: 'Open the settings page to switch theme mode.',
            child: IconButton(
              icon: const Icon(Icons.settings_outlined),
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute<void>(builder: (_) => const SettingsPage()),
                );
              },
            ),
          ),
        ],
      ),
      body: ListView(
        padding: AppSpacing.screenPadding,
        children: [
          _HeroSection(viewModel: viewModel, brightness: brightness),
          const SizedBox(height: AppSpacing.md),
          AppSectionCard(
            title: 'Color tokens',
            subtitle:
                'Every core UI color comes from the token layer so light and dark themes stay aligned.',
            tooltip:
                'Using named tokens is easier to scale than scattering raw Color values across widgets.',
            child: Column(
              children: [
                _ColorSwatchRow(
                  label: 'Primary',
                  color: colors.primary,
                  value: colors.primary,
                ),
                const SizedBox(height: AppSpacing.sm),
                _ColorSwatchRow(
                  label: 'Secondary',
                  color: colors.secondary,
                  value: colors.secondary,
                ),
                const SizedBox(height: AppSpacing.sm),
                _ColorSwatchRow(
                  label: 'Background',
                  color: colors.background,
                  value: colors.background,
                ),
                const SizedBox(height: AppSpacing.sm),
                _ColorSwatchRow(
                  label: 'Surface',
                  color: colors.surface,
                  value: colors.surface,
                ),
                const SizedBox(height: AppSpacing.sm),
                _ColorSwatchRow(
                  label: 'Success',
                  color: colors.success,
                  value: colors.success,
                ),
                const SizedBox(height: AppSpacing.sm),
                _ColorSwatchRow(
                  label: 'Warning',
                  color: colors.warning,
                  value: colors.warning,
                ),
                const SizedBox(height: AppSpacing.sm),
                _ColorSwatchRow(
                  label: 'Error',
                  color: colors.error,
                  value: colors.error,
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          AppSectionCard(
            title: 'Typography and spacing',
            subtitle:
                'Text styles and gaps come from shared theme values instead of random widget-level tuning.',
            tooltip:
                'Beginner-friendly projects are easier to read when layout rhythm is obvious and predictable.',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('headlineLarge', style: theme.textTheme.headlineLarge),
                const SizedBox(height: AppSpacing.xs),
                Text('titleLarge', style: theme.textTheme.titleLarge),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  'bodyMedium is the default explanatory copy used throughout the app.',
                  style: theme.textTheme.bodyMedium,
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  'labelSmall works well for quiet helper text and annotations.',
                  style: theme.textTheme.labelSmall,
                ),
                const SizedBox(height: AppSpacing.md),
                Wrap(
                  spacing: AppSpacing.xs,
                  runSpacing: AppSpacing.xs,
                  children: const [
                    _SpacingChip(label: '4'),
                    _SpacingChip(label: '8'),
                    _SpacingChip(label: '12'),
                    _SpacingChip(label: '16'),
                    _SpacingChip(label: '24'),
                    _SpacingChip(label: '32'),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          AppSectionCard(
            title: 'Buttons and input patterns',
            subtitle:
                'Primary, secondary, outlined, and text actions all inherit shape, typography, and state layers from ThemeData.',
            tooltip:
                'Button roles become easier to understand when color and elevation rules stay consistent everywhere.',
            child: Column(
              children: [
                FilledButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.rocket_launch_outlined),
                  label: const Text('Primary button'),
                ),
                const SizedBox(height: AppSpacing.sm),
                ElevatedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.layers_outlined),
                  label: const Text('Secondary button'),
                ),
                const SizedBox(height: AppSpacing.sm),
                OutlinedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.border_style_outlined),
                  label: const Text('Outlined button'),
                ),
                const SizedBox(height: AppSpacing.sm),
                const TextField(
                  decoration: InputDecoration(
                    labelText: 'Tutorial field',
                    hintText: 'Theme-aware fill, border, and hint text',
                    prefixIcon: Icon(Icons.draw_outlined),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          AppSectionCard(
            title: 'Cards, dialogs, and sheets',
            subtitle:
                'Common surfaces reuse the same radius and elevation rules, so the app feels related without extra complexity.',
            child: Column(
              children: [
                Card(
                  child: Padding(
                    padding: AppSpacing.cardPadding,
                    child: Row(
                      children: [
                        Icon(Icons.dashboard_customize_outlined, color: colors.primary),
                        const SizedBox(width: AppSpacing.sm),
                        Expanded(
                          child: Text(
                            'This card inherits color, border, and elevation from the app theme.',
                            style: theme.textTheme.bodyMedium,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => _showExampleDialog(context),
                        child: const Text('Open dialog'),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Expanded(
                      child: FilledButton(
                        onPressed: () => _showExampleSheet(context),
                        child: const Text('Open sheet'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          AppSectionCard(
            title: 'States and feedback',
            subtitle:
                'A design system should explain behavior too: loading, empty, and error states are part of the product language.',
            child: Column(
              children: [
                AppStateCard(
                  icon: Icons.hourglass_top_rounded,
                  title: 'Loading state',
                  message:
                      'Keep it lightweight. A small progress indicator with helpful copy is usually enough.',
                  tint: colors.secondary,
                  trailing: const SizedBox(
                    width: AppIconTokens.large,
                    height: AppIconTokens.large,
                    child: CircularProgressIndicator(strokeWidth: 3),
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
                AppStateCard(
                  icon: Icons.inbox_outlined,
                  title: 'Empty state',
                  message:
                      'Use a calm illustration style, clear copy, and one suggested next action.',
                  tint: colors.warning,
                  actionLabel: 'Explore forms demo',
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => const FormsPage(),
                      ),
                    );
                  },
                ),
                const SizedBox(height: AppSpacing.sm),
                AppStateCard(
                  icon: Icons.error_outline,
                  title: 'Error state',
                  message:
                      'Error styling should stand out, but still feel like the same system as the rest of the app.',
                  tint: colors.error,
                  actionLabel: 'Check settings',
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => const SettingsPage(),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          AppSectionCard(
            title: 'Learning paths',
            subtitle:
                'These pages show how the same design tokens can style different screens without extra widget-specific setup.',
            child: Column(
              children: [
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: const Icon(Icons.palette_outlined),
                  title: const Text('Theme settings'),
                  subtitle: const Text(
                    'Switch between light, dark, and system mode for the whole app.',
                  ),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => const SettingsPage(),
                      ),
                    );
                  },
                ),
                const SizedBox(height: AppSpacing.sm),
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: const Icon(Icons.article_outlined),
                  title: const Text('Forms demo'),
                  subtitle: const Text(
                    'See how inputs, validation, selection controls, and loading states consume the same tokens.',
                  ),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => const FormsPage(),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _showExampleDialog(BuildContext context) {
    final theme = context.theme;

    return showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Dialog styling'),
          content: Text(
            'Dialogs pick up the same radius, text theme, and surface styling as cards and sheets.',
            style: theme.textTheme.bodyMedium,
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: const Text('Close'),
            ),
            FilledButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: const Text('Confirm'),
            ),
          ],
        );
      },
    );
  }

  Future<void> _showExampleSheet(BuildContext context) {
    final theme = context.theme;

    return showModalBottomSheet<void>(
      context: context,
      builder: (sheetContext) {
        return Padding(
          padding: AppSpacing.dialogPadding,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Bottom sheet styling', style: theme.textTheme.titleLarge),
              const SizedBox(height: AppSpacing.xs),
              Text(
                'Sheets use the same color system and large top radius to feel connected to the rest of the design system.',
                style: theme.textTheme.bodyMedium,
              ),
              const SizedBox(height: AppSpacing.md),
              FilledButton(
                onPressed: () => Navigator.of(sheetContext).pop(),
                child: const Text('Done'),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _HeroSection extends StatelessWidget {
  const _HeroSection({required this.viewModel, required this.brightness});

  final HomeViewModel viewModel;
  final Brightness brightness;

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    final colors = context.colors;
    final elevations = context.elevations;

    return Tooltip(
      message:
          'The hero section uses theme tokens directly, including motion, color, radius, and elevation.',
      child: AnimatedContainer(
        duration: AppMotion.medium,
        curve: AppMotion.easeInOut,
        padding: const EdgeInsets.all(AppSpacing.lg),
        decoration: BoxDecoration(
          borderRadius: AppRadius.large,
          gradient: LinearGradient(
            colors: [colors.primary, colors.secondary],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          boxShadow: [
            BoxShadow(
              color: elevations.shadowColor,
              blurRadius: 18,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  brightness == Brightness.dark
                      ? Icons.dark_mode_outlined
                      : Icons.light_mode_outlined,
                  color: colors.onPrimary,
                  size: AppIconTokens.large,
                ),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: AnimatedSwitcher(
                    duration: AppMotion.medium,
                    child: Text(
                      viewModel.currentBrightnessLabel(brightness),
                      key: ValueKey(brightness),
                      style: theme.textTheme.headlineMedium?.copyWith(
                        color: colors.onPrimary,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.sm),
            Text(
              viewModel.explanationForBrightness(brightness),
              style: theme.textTheme.bodyMedium?.copyWith(
                color: colors.onPrimary,
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            Wrap(
              spacing: AppSpacing.xs,
              runSpacing: AppSpacing.xs,
              children: [
                for (final topic in HomeViewModel.sampleTopics)
                  Chip(
                    label: Text(topic),
                    backgroundColor: colors.onPrimary.withValues(alpha: 0.14),
                    labelStyle: theme.textTheme.labelLarge?.copyWith(
                      color: colors.onPrimary,
                    ),
                    side: BorderSide.none,
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _SpacingChip extends StatelessWidget {
  const _SpacingChip({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    final colors = context.colors;

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm,
        vertical: AppSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: colors.surfaceContainer,
        borderRadius: AppRadius.small,
        border: Border.all(color: colors.outline),
      ),
      child: Text(label, style: theme.textTheme.labelLarge),
    );
  }
}

class _ColorSwatchRow extends StatelessWidget {
  const _ColorSwatchRow({
    required this.label,
    required this.color,
    required this.value,
  });

  final String label;
  final Color color;
  final Color value;

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    final colors = context.colors;

    return Row(
      children: [
        Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: color,
            borderRadius: AppRadius.small,
            border: Border.all(color: colors.outline),
          ),
        ),
        const SizedBox(width: AppSpacing.sm),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: theme.textTheme.titleMedium),
              Text(
                '#${value.toARGB32().toRadixString(16).padLeft(8, '0').toUpperCase()}',
                style: theme.textTheme.bodySmall,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
