import 'package:flutter/material.dart';

class AppSpacing {
  AppSpacing._();

  static const double spacing4 = 4.0;
  static const double spacing8 = 8.0;
  static const double spacing12 = 12.0;
  static const double spacing16 = 16.0;
  static const double spacing20 = 20.0;
  static const double spacing24 = 24.0;
  static const double spacing32 = 32.0;
  static const double spacing48 = 48.0;

  // EdgeInsets presets
  static const EdgeInsets all4 = EdgeInsets.all(spacing4);
  static const EdgeInsets all8 = EdgeInsets.all(spacing8);
  static const EdgeInsets all12 = EdgeInsets.all(spacing12);
  static const EdgeInsets all16 = EdgeInsets.all(spacing16);
  static const EdgeInsets all24 = EdgeInsets.all(spacing24);

  static const EdgeInsets horizontal8 = EdgeInsets.symmetric(
    horizontal: spacing8,
  );
  static const EdgeInsets horizontal16 = EdgeInsets.symmetric(
    horizontal: spacing16,
  );
  static const EdgeInsets vertical8 = EdgeInsets.symmetric(vertical: spacing8);
  static const EdgeInsets vertical16 = EdgeInsets.symmetric(
    vertical: spacing16,
  );
}
