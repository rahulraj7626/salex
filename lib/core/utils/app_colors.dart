import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // Primary palette
  static const Color primary = Color(0xFF2563EB); // Blue
  static const Color secondary = Color(0xFF3B82F6); // Lighter blue
  static const Color primaryLight = Color(0xFF60A5FA);

  // Backgrounds
  static const Color background = Color(0xFFFFFFFF); // White
  static const Color surface = Color(0xFFF8FAFC); // Slate 50
  static const Color surfaceAccent = Color(0xFFE2E8F0); // Slate 200

  // Text
  static const Color textPrimary = Color(0xFF111827); // Gray 900
  static const Color textSecondary = Color(0xFF4B5563); // Gray 600
  static const Color textMuted = Color(0xFF9CA3AF); // Gray 400

  // State colors
  static const Color success = Color(0xFF22C55E); // Green
  static const Color warning = Color(0xFFF59E0B); // Amber
  static const Color error = Color(0xFFEF4444); // Red
  
  // Legacy aliases for backward compatibility
  static const Color accent = success;

  // Borders & Dividers
  static const Color border = Color(0xFFE2E8F0); // Slate 200
  static const Color borderFocused = primary;

  // Overlays
  static Color glassBackground = const Color(0xFFFFFFFF).withValues(alpha: 0.8);
}
