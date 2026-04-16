import 'package:flutter/material.dart';

class AppRadius {
  const AppRadius._();

  static const double smallValue = 12;
  static const double mediumValue = 18;
  static const double largeValue = 28;

  static const BorderRadius small = BorderRadius.all(Radius.circular(smallValue));
  static const BorderRadius medium = BorderRadius.all(
    Radius.circular(mediumValue),
  );
  static const BorderRadius large = BorderRadius.all(Radius.circular(largeValue));

  static const ShapeBorder circle = CircleBorder();
  static const ShapeBorder rectangle = RoundedRectangleBorder();
}
