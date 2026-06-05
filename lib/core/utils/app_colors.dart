import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // Primary palette (Dark Green Theme)
  static const Color primary = Color(0xFF064E3B); // Deep Emerald/Forest Green
  static const Color secondary = Color(0xFF0F766E); // Teal-700
  static const Color primaryLight = Color(0xFF10B981); // Emerald-500

  // Backgrounds
  static const Color background = Color(0xFFFFFFFF); // Pure White
  static const Color surface = Color(0xFFFFFFFF); // Pure White
  static const Color surfaceAccent = Color(
    0xFFF5F5F5,
  ); // Light gray for disabled fields/accents

  // Text
  static const Color textPrimary = Color(0xFF0A221C); // Deep dark forest-black
  static const Color textSecondary = Color(0xFF334E46); // Muted forest-gray
  static const Color textMuted = Color(0xFF6B8A7E); // Light forest-gray

  // State colors
  static const Color success = Color(0xFF10B981); // Emerald Green
  static const Color warning = Color(0xFFF59E0B); // Amber
  static const Color error = Color(0xFFEF4444); // Red

  // Legacy aliases for backward compatibility
  static const Color accent = Color(0xFF059669); // Emerald-600

  // Borders & Dividers
  static const Color border = Color(0xFFD2E3DB); // Soft light forest-border
  static const Color borderFocused = Color(
    0xFF064E3B,
  ); // Deep green focused border

  // Overlays & Constants
  static Color glassBackground = const Color(0xFFFFFFFF).withValues(alpha: 0.9);
  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF000000);

  // Shadow colors
  static const Color shadow = Color(0x1F000000); // ~12% opacity black
  static const Color shadowHeavy = Color(0x26000000); // ~15% opacity black

  // Dynamic Tag / Category Colors
  static const Color tagGrey = Color(0xFF6B7280);
  static const Color tagIndigo = Color(0xFF6366F1);
  static const Color tagBlue = Color(0xFF3B82F6);
  static const Color tagTeal = Color(0xFF14B8A6);
  static const Color tagAmber = Color(0xFFF59E0B);
  static const Color tagPurple = Color(0xFFA855F7);
  static const Color tagCyan = Color(0xFF06B6D4);
  static const Color tagOrange = Color(0xFFF97316);
  static const Color tagRed = Color(0xFFEF4444);
  static const Color tagPink = Color(0xFFEC4899);
}
