import 'package:flutter/material.dart';

enum ThemeOption {
  light(
    label: 'Light Mode',
    description: 'Always use the light theme.',
    themeMode: ThemeMode.light,
  ),
  dark(
    label: 'Dark Mode',
    description: 'Always use the dark theme.',
    themeMode: ThemeMode.dark,
  ),
  system(
    label: 'Follow System',
    description: 'Match the device theme automatically.',
    themeMode: ThemeMode.system,
  );

  const ThemeOption({
    required this.label,
    required this.description,
    required this.themeMode,
  });

  final String label;
  final String description;
  final ThemeMode themeMode;
}
