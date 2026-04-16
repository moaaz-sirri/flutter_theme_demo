import 'package:flutter/material.dart';

import 'app_color_tokens.dart';

class AppTypography {
  const AppTypography._();

  static const String fontFamily = 'Roboto';

  static TextTheme textTheme(TextTheme base, AppColorTokens colors) {
    TextStyle style({
      required double size,
      required FontWeight weight,
      required double height,
      required double letterSpacing,
      Color? color,
    }) {
      return TextStyle(
        fontFamily: fontFamily,
        fontSize: size,
        fontWeight: weight,
        height: height,
        letterSpacing: letterSpacing,
        color: color,
      );
    }

    return base.copyWith(
      headlineLarge: style(
        size: 32,
        weight: FontWeight.w700,
        height: 1.2,
        letterSpacing: -0.5,
        color: colors.textPrimary,
      ),
      headlineMedium: style(
        size: 28,
        weight: FontWeight.w700,
        height: 1.25,
        letterSpacing: -0.4,
        color: colors.textPrimary,
      ),
      titleLarge: style(
        size: 20,
        weight: FontWeight.w700,
        height: 1.3,
        letterSpacing: -0.2,
        color: colors.textPrimary,
      ),
      titleMedium: style(
        size: 16,
        weight: FontWeight.w600,
        height: 1.35,
        letterSpacing: -0.1,
        color: colors.textPrimary,
      ),
      bodyMedium: style(
        size: 14,
        weight: FontWeight.w400,
        height: 1.5,
        letterSpacing: 0.1,
        color: colors.textPrimary,
      ),
      bodySmall: style(
        size: 12,
        weight: FontWeight.w400,
        height: 1.45,
        letterSpacing: 0.2,
        color: colors.textSecondary,
      ),
      labelLarge: style(
        size: 14,
        weight: FontWeight.w600,
        height: 1.2,
        letterSpacing: 0.2,
        color: colors.textPrimary,
      ),
      labelSmall: style(
        size: 11,
        weight: FontWeight.w600,
        height: 1.2,
        letterSpacing: 0.4,
        color: colors.textSecondary,
      ),
    );
  }
}
