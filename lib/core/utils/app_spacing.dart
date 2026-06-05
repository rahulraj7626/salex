import 'package:flutter/material.dart';

class AppSpacing {
  AppSpacing._();

  static const double spacing4 = 4.0;
  static const double spacing8 = 8.0;
  static const double spacing12 = 12.0;
  static const double spacing16 = 16.0;
  static const double spacing20 = 20.0;
  static const double spacing24 = 24.0;
  static const double spacing28 = 28.0;
  static const double spacing32 = 32.0;
  static const double spacing48 = 48.0;

  // BorderRadius Radii
  static const double radius6 = 6.0;
  static const double radius8 = 8.0;
  static const double radius12 = 12.0;
  static const double radius16 = 16.0;

  // BorderRadius presets
  static const BorderRadius borderRadius6 = BorderRadius.all(
    Radius.circular(radius6),
  );
  static const BorderRadius borderRadius8 = BorderRadius.all(
    Radius.circular(radius8),
  );
  static const BorderRadius borderRadius12 = BorderRadius.all(
    Radius.circular(radius12),
  );
  static const BorderRadius borderRadius16 = BorderRadius.all(
    Radius.circular(radius16),
  );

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
