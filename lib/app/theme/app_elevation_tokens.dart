import 'dart:ui';

import 'package:flutter/material.dart';

@immutable
class AppElevationTokens extends ThemeExtension<AppElevationTokens> {
  const AppElevationTokens({
    required this.low,
    required this.medium,
    required this.high,
    required this.shadowColor,
  });

  final double low;
  final double medium;
  final double high;
  final Color shadowColor;

  factory AppElevationTokens.light() {
    return const AppElevationTokens(
      low: 1,
      medium: 3,
      high: 6,
      shadowColor: Color(0x1A0F172A),
    );
  }

  factory AppElevationTokens.dark() {
    return const AppElevationTokens(
      low: 0,
      medium: 1,
      high: 3,
      shadowColor: Color(0x00000000),
    );
  }

  @override
  AppElevationTokens copyWith({
    double? low,
    double? medium,
    double? high,
    Color? shadowColor,
  }) {
    return AppElevationTokens(
      low: low ?? this.low,
      medium: medium ?? this.medium,
      high: high ?? this.high,
      shadowColor: shadowColor ?? this.shadowColor,
    );
  }

  @override
  AppElevationTokens lerp(ThemeExtension<AppElevationTokens>? other, double t) {
    if (other is! AppElevationTokens) {
      return this;
    }

    return AppElevationTokens(
      low: lerpDouble(low, other.low, t) ?? low,
      medium: lerpDouble(medium, other.medium, t) ?? medium,
      high: lerpDouble(high, other.high, t) ?? high,
      shadowColor:
          Color.lerp(shadowColor, other.shadowColor, t) ?? shadowColor,
    );
  }
}
