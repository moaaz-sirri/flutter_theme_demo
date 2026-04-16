import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../app/theme/app_spacing.dart';
import '../../../app/theme/theme_context_extension.dart';
import '../../../app/widgets/app_section_card.dart';
import '../../theme/bloc/theme_cubit.dart';
import '../../theme/model/theme_option.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  static const routeName = '/settings';

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    final colors = context.colors;

    return Scaffold(
      appBar: AppBar(title: const Text('Theme Settings')),
      body: BlocBuilder<ThemeCubit, ThemeOption>(
        builder: (context, selectedTheme) {
          return RadioGroup<ThemeOption>(
            groupValue: selectedTheme,
            onChanged: (value) {
              if (value != null) {
                context.read<ThemeCubit>().changeTheme(value);
              }
            },
            child: ListView(
              padding: AppSpacing.screenPadding,
              children: [
                AppSectionCard(
                  title: 'Theme mode',
                  subtitle:
                      'Use `ThemeMode.light`, `ThemeMode.dark`, and `ThemeMode.system` to control the whole app from one place.',
                  tooltip:
                      'The Cubit is intentionally small so the theme logic stays easy to follow.',
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Select a theme mode',
                        style: theme.textTheme.headlineMedium,
                      ),
                      const SizedBox(height: AppSpacing.xs),
                      Text(
                        'Changing one option rebuilds MaterialApp with the corresponding design tokens.',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: colors.textSecondary,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.md),
                      for (final option in ThemeOption.values) ...[
                        Card(
                          child: RadioListTile<ThemeOption>(
                            value: option,
                            title: Text(option.label),
                            subtitle: Text(option.description),
                            secondary: Tooltip(
                              message: option.description,
                              child: Icon(_iconForTheme(option)),
                            ),
                          ),
                        ),
                        if (option != ThemeOption.values.last)
                          const SizedBox(height: AppSpacing.sm),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  IconData _iconForTheme(ThemeOption option) {
    switch (option) {
      case ThemeOption.light:
        return Icons.light_mode_outlined;
      case ThemeOption.dark:
        return Icons.dark_mode_outlined;
      case ThemeOption.system:
        return Icons.phone_android_outlined;
    }
  }
}
