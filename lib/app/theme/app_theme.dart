import 'package:flutter/material.dart';

import 'app_color_tokens.dart';
import 'app_elevation_tokens.dart';
import 'app_icon_tokens.dart';
import 'app_motion.dart';
import 'app_radius.dart';
import 'app_spacing.dart';
import 'app_typography.dart';

class AppTheme {
  const AppTheme._();

  static ThemeData light() => _buildTheme(Brightness.light);

  static ThemeData dark() => _buildTheme(Brightness.dark);

  static ThemeData _buildTheme(Brightness brightness) {
    final colors = brightness == Brightness.light
        ? AppColorTokens.light()
        : AppColorTokens.dark();
    final elevations = brightness == Brightness.light
        ? AppElevationTokens.light()
        : AppElevationTokens.dark();

    final colorScheme = ColorScheme.fromSeed(
      seedColor: colors.primary,
      brightness: brightness,
    ).copyWith(
      primary: colors.primary,
      onPrimary: colors.onPrimary,
      secondary: colors.secondary,
      onSecondary: colors.onSecondary,
      surface: colors.surface,
      onSurface: colors.textPrimary,
      onSurfaceVariant: colors.textSecondary,
      error: colors.error,
      outline: colors.outline,
      shadow: elevations.shadowColor,
    );

    final baseTheme = ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: colors.background,
      canvasColor: colors.background,
      splashFactory: InkRipple.splashFactory,
      extensions: [colors, elevations],
      pageTransitionsTheme: const PageTransitionsTheme(
        builders: {
          TargetPlatform.android: FadeForwardsPageTransitionsBuilder(),
          TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
          TargetPlatform.macOS: CupertinoPageTransitionsBuilder(),
          TargetPlatform.linux: FadeForwardsPageTransitionsBuilder(),
          TargetPlatform.windows: FadeForwardsPageTransitionsBuilder(),
        },
      ),
    );

    final textTheme = AppTypography.textTheme(baseTheme.textTheme, colors);
    final outlineBorder = BorderSide(color: colors.outline);

    return baseTheme.copyWith(
      textTheme: textTheme,
      iconTheme: IconThemeData(
        color: colors.textSecondary,
        size: AppIconTokens.medium,
      ),
      disabledColor: colors.textDisabled,
      appBarTheme: AppBarTheme(
        elevation: 0,
        scrolledUnderElevation: elevations.low,
        centerTitle: false,
        backgroundColor: colors.surface,
        foregroundColor: colors.textPrimary,
        shadowColor: elevations.shadowColor,
        surfaceTintColor: colors.primary.withValues(alpha: 0.08),
        titleTextStyle: textTheme.titleLarge,
        iconTheme: IconThemeData(
          color: colors.textPrimary,
          size: AppIconTokens.medium,
        ),
      ),
      cardTheme: CardThemeData(
        color: colors.surface,
        margin: EdgeInsets.zero,
        elevation: elevations.low,
        shadowColor: elevations.shadowColor,
        surfaceTintColor: colors.primary.withValues(alpha: 0.04),
        shape: RoundedRectangleBorder(
          borderRadius: AppRadius.medium,
          side: outlineBorder,
        ),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: colors.surface,
        surfaceTintColor: colors.primary.withValues(alpha: 0.04),
        shape: const RoundedRectangleBorder(borderRadius: AppRadius.medium),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: colors.surface,
        surfaceTintColor: colors.primary.withValues(alpha: 0.04),
        modalBackgroundColor: colors.surface,
        showDragHandle: true,
        dragHandleColor: colors.textSecondary,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(AppRadius.largeValue),
          ),
        ),
      ),
      dividerTheme: DividerThemeData(
        color: colors.outline,
        thickness: 1,
        space: 1,
      ),
      listTileTheme: ListTileThemeData(
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.xs,
        ),
        iconColor: colors.primary,
        textColor: colors.textPrimary,
        shape: const RoundedRectangleBorder(borderRadius: AppRadius.small),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: colors.surfaceContainer,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.md,
        ),
        hintStyle: textTheme.bodyMedium?.copyWith(color: colors.textSecondary),
        labelStyle: textTheme.bodyMedium?.copyWith(color: colors.textSecondary),
        helperStyle: textTheme.bodySmall,
        errorStyle: textTheme.bodySmall?.copyWith(color: colors.error),
        prefixIconColor: colors.textSecondary,
        suffixIconColor: colors.textSecondary,
        border: _inputBorder(colors.outline),
        enabledBorder: _inputBorder(colors.outline),
        focusedBorder: _inputBorder(colors.primary),
        errorBorder: _inputBorder(colors.error),
        focusedErrorBorder: _inputBorder(colors.error),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: _filledButtonStyle(
          backgroundColor: colors.primary,
          foregroundColor: colors.onPrimary,
          disabledBackgroundColor: colors.disabled,
          disabledForegroundColor: colors.textDisabled,
          overlayColor: colors.pressed,
          elevation: elevations.low,
          shadowColor: elevations.shadowColor,
          side: BorderSide.none,
          textTheme: textTheme,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: _filledButtonStyle(
          backgroundColor: colors.surfaceContainer,
          foregroundColor: colors.primary,
          disabledBackgroundColor: colors.disabled,
          disabledForegroundColor: colors.textDisabled,
          overlayColor: colors.hover,
          elevation: elevations.medium,
          shadowColor: elevations.shadowColor,
          side: BorderSide.none,
          textTheme: textTheme,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: _outlinedButtonStyle(colors, textTheme),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: colors.primary,
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.md,
            vertical: AppSpacing.sm,
          ),
          shape: const RoundedRectangleBorder(borderRadius: AppRadius.small),
          textStyle: textTheme.labelLarge,
        ).copyWith(
          overlayColor: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.pressed)) {
              return colors.pressed;
            }

            if (states.contains(WidgetState.hovered)) {
              return colors.hover;
            }

            return null;
          }),
        ),
      ),
      chipTheme: baseTheme.chipTheme.copyWith(
        backgroundColor: colors.surfaceContainer,
        selectedColor: colors.secondary.withValues(alpha: 0.18),
        disabledColor: colors.disabled,
        side: BorderSide(color: colors.outline),
        shape: const RoundedRectangleBorder(borderRadius: AppRadius.small),
        labelStyle: textTheme.labelLarge,
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.sm,
          vertical: AppSpacing.xs,
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: colors.textPrimary,
        contentTextStyle: textTheme.bodyMedium?.copyWith(
          color: colors.surface,
        ),
        actionTextColor: colors.warning,
        shape: const RoundedRectangleBorder(borderRadius: AppRadius.small),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: colors.primary,
        foregroundColor: colors.onPrimary,
        elevation: elevations.medium,
        shape: const RoundedRectangleBorder(borderRadius: AppRadius.medium),
      ),
      progressIndicatorTheme: ProgressIndicatorThemeData(color: colors.primary),
      checkboxTheme: CheckboxThemeData(
        shape: const RoundedRectangleBorder(borderRadius: AppRadius.small),
        side: BorderSide(color: colors.outline),
      ),
      radioTheme: RadioThemeData(
        fillColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.disabled)) {
            return colors.textDisabled;
          }

          if (states.contains(WidgetState.selected)) {
            return colors.primary;
          }

          return colors.textSecondary;
        }),
      ),
      switchTheme: SwitchThemeData(
        trackOutlineColor: const WidgetStatePropertyAll(Colors.transparent),
        thumbColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return colors.primary;
          }

          return colors.outline;
        }),
        trackColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return colors.primary.withValues(alpha: 0.24);
          }

          return colors.surfaceContainer;
        }),
      ),
      tooltipTheme: TooltipThemeData(
        decoration: BoxDecoration(
          color: colors.textPrimary,
          borderRadius: AppRadius.small,
        ),
        textStyle: textTheme.bodySmall?.copyWith(color: colors.surface),
        waitDuration: AppMotion.fast,
      ),
    );
  }

  static OutlineInputBorder _inputBorder(Color color) {
    return OutlineInputBorder(
      borderRadius: AppRadius.medium,
      borderSide: BorderSide(color: color),
    );
  }

  static ButtonStyle _filledButtonStyle({
    required Color backgroundColor,
    required Color foregroundColor,
    required Color disabledBackgroundColor,
    required Color disabledForegroundColor,
    required Color overlayColor,
    required double elevation,
    required Color shadowColor,
    required BorderSide side,
    required TextTheme textTheme,
  }) {
    return ButtonStyle(
      animationDuration: AppMotion.fast,
      minimumSize: const WidgetStatePropertyAll(Size.fromHeight(52)),
      padding: const WidgetStatePropertyAll(
        EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: AppSpacing.sm),
      ),
      textStyle: WidgetStatePropertyAll(textTheme.labelLarge),
      elevation: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.disabled)) {
          return 0;
        }

        if (states.contains(WidgetState.pressed)) {
          return elevation + 1;
        }

        return elevation;
      }),
      shadowColor: WidgetStatePropertyAll(shadowColor),
      shape: const WidgetStatePropertyAll(
        RoundedRectangleBorder(borderRadius: AppRadius.medium),
      ),
      side: WidgetStatePropertyAll(side),
      backgroundColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.disabled)) {
          return disabledBackgroundColor;
        }

        return backgroundColor;
      }),
      foregroundColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.disabled)) {
          return disabledForegroundColor;
        }

        return foregroundColor;
      }),
      overlayColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.pressed) ||
            states.contains(WidgetState.hovered)) {
          return overlayColor;
        }

        return null;
      }),
    );
  }

  static ButtonStyle _outlinedButtonStyle(
    AppColorTokens colors,
    TextTheme textTheme,
  ) {
    return OutlinedButton.styleFrom(
      minimumSize: const Size.fromHeight(52),
      foregroundColor: colors.primary,
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.sm,
      ),
      side: BorderSide(color: colors.outline),
      shape: const RoundedRectangleBorder(borderRadius: AppRadius.medium),
      textStyle: textTheme.labelLarge,
    ).copyWith(
      backgroundColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.disabled)) {
          return colors.disabled;
        }

        return colors.surface;
      }),
      overlayColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.pressed)) {
          return colors.pressed;
        }

        if (states.contains(WidgetState.hovered)) {
          return colors.hover;
        }

        return null;
      }),
      foregroundColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.disabled)) {
          return colors.textDisabled;
        }

        return colors.primary;
      }),
    );
  }
}
