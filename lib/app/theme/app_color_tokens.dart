import 'package:flutter/material.dart';

@immutable
class AppColorTokens extends ThemeExtension<AppColorTokens> {
  const AppColorTokens({
    required this.primary,
    required this.onPrimary,
    required this.secondary,
    required this.onSecondary,
    required this.background,
    required this.surface,
    required this.surfaceContainer,
    required this.error,
    required this.success,
    required this.warning,
    required this.textPrimary,
    required this.textSecondary,
    required this.textDisabled,
    required this.outline,
    required this.hover,
    required this.pressed,
    required this.disabled,
  });

  final Color primary;
  final Color onPrimary;
  final Color secondary;
  final Color onSecondary;
  final Color background;
  final Color surface;
  final Color surfaceContainer;
  final Color error;
  final Color success;
  final Color warning;
  final Color textPrimary;
  final Color textSecondary;
  final Color textDisabled;
  final Color outline;
  final Color hover;
  final Color pressed;
  final Color disabled;

  factory AppColorTokens.light() {
    return const AppColorTokens(
      primary: Color(0xFF0F766E),
      onPrimary: Color(0xFFFFFFFF),
      secondary: Color(0xFF2563EB),
      onSecondary: Color(0xFFFFFFFF),
      background: Color(0xFFF5F7FB),
      surface: Color(0xFFFFFFFF),
      surfaceContainer: Color(0xFFEAF0F7),
      error: Color(0xFFB42318),
      success: Color(0xFF15803D),
      warning: Color(0xFFD97706),
      textPrimary: Color(0xFF111827),
      textSecondary: Color(0xFF667085),
      textDisabled: Color(0xFF98A2B3),
      outline: Color(0xFFD0D5DD),
      hover: Color(0x140F766E),
      pressed: Color(0x290F766E),
      disabled: Color(0xFFE4E7EC),
    );
  }

  factory AppColorTokens.dark() {
    return const AppColorTokens(
      primary: Color(0xFF5EEAD4),
      onPrimary: Color(0xFF042F2C),
      secondary: Color(0xFF93C5FD),
      onSecondary: Color(0xFF082F49),
      background: Color(0xFF09121A),
      surface: Color(0xFF0F1C24),
      surfaceContainer: Color(0xFF172A36),
      error: Color(0xFFFDA29B),
      success: Color(0xFF86EFAC),
      warning: Color(0xFFFCD34D),
      textPrimary: Color(0xFFF3F7FB),
      textSecondary: Color(0xFFB3C0CC),
      textDisabled: Color(0xFF7C8B9A),
      outline: Color(0xFF304050),
      hover: Color(0x145EEAD4),
      pressed: Color(0x295EEAD4),
      disabled: Color(0xFF22303C),
    );
  }

  @override
  AppColorTokens copyWith({
    Color? primary,
    Color? onPrimary,
    Color? secondary,
    Color? onSecondary,
    Color? background,
    Color? surface,
    Color? surfaceContainer,
    Color? error,
    Color? success,
    Color? warning,
    Color? textPrimary,
    Color? textSecondary,
    Color? textDisabled,
    Color? outline,
    Color? hover,
    Color? pressed,
    Color? disabled,
  }) {
    return AppColorTokens(
      primary: primary ?? this.primary,
      onPrimary: onPrimary ?? this.onPrimary,
      secondary: secondary ?? this.secondary,
      onSecondary: onSecondary ?? this.onSecondary,
      background: background ?? this.background,
      surface: surface ?? this.surface,
      surfaceContainer: surfaceContainer ?? this.surfaceContainer,
      error: error ?? this.error,
      success: success ?? this.success,
      warning: warning ?? this.warning,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      textDisabled: textDisabled ?? this.textDisabled,
      outline: outline ?? this.outline,
      hover: hover ?? this.hover,
      pressed: pressed ?? this.pressed,
      disabled: disabled ?? this.disabled,
    );
  }

  @override
  AppColorTokens lerp(ThemeExtension<AppColorTokens>? other, double t) {
    if (other is! AppColorTokens) {
      return this;
    }

    return AppColorTokens(
      primary: Color.lerp(primary, other.primary, t) ?? primary,
      onPrimary: Color.lerp(onPrimary, other.onPrimary, t) ?? onPrimary,
      secondary: Color.lerp(secondary, other.secondary, t) ?? secondary,
      onSecondary: Color.lerp(onSecondary, other.onSecondary, t) ?? onSecondary,
      background: Color.lerp(background, other.background, t) ?? background,
      surface: Color.lerp(surface, other.surface, t) ?? surface,
      surfaceContainer:
          Color.lerp(surfaceContainer, other.surfaceContainer, t) ??
          surfaceContainer,
      error: Color.lerp(error, other.error, t) ?? error,
      success: Color.lerp(success, other.success, t) ?? success,
      warning: Color.lerp(warning, other.warning, t) ?? warning,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t) ?? textPrimary,
      textSecondary:
          Color.lerp(textSecondary, other.textSecondary, t) ?? textSecondary,
      textDisabled:
          Color.lerp(textDisabled, other.textDisabled, t) ?? textDisabled,
      outline: Color.lerp(outline, other.outline, t) ?? outline,
      hover: Color.lerp(hover, other.hover, t) ?? hover,
      pressed: Color.lerp(pressed, other.pressed, t) ?? pressed,
      disabled: Color.lerp(disabled, other.disabled, t) ?? disabled,
    );
  }
}
