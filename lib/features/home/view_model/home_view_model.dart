import 'package:flutter/material.dart';

class HomeViewModel {
  const HomeViewModel();

  static const sampleTopics = <String>[
    'Light and dark tokens',
    'Reusable components',
    'Consistent spacing',
  ];

  String currentBrightnessLabel(Brightness brightness) {
    return brightness == Brightness.dark
        ? 'Dark theme active'
        : 'Light theme active';
  }

  String explanationForBrightness(Brightness brightness) {
    if (brightness == Brightness.dark) {
      return 'Dark mode uses softer surfaces, lighter text, and lower shadow intensity so contrast stays comfortable.';
    }

    return 'Light mode uses bright surfaces, darker text, and gentle elevation to keep the hierarchy easy to scan.';
  }
}
