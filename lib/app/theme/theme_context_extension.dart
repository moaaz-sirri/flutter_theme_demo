import 'package:flutter/material.dart';

import 'app_color_tokens.dart';
import 'app_elevation_tokens.dart';

extension ThemeContextExtension on BuildContext {
  ThemeData get theme => Theme.of(this);

  AppColorTokens get colors {
    final tokens = theme.extension<AppColorTokens>();
    assert(
      tokens != null,
      'AppColorTokens must be added to ThemeData.extensions.',
    );
    return tokens!;
  }

  AppElevationTokens get elevations {
    final tokens = theme.extension<AppElevationTokens>();
    assert(
      tokens != null,
      'AppElevationTokens must be added to ThemeData.extensions.',
    );
    return tokens!;
  }
}
