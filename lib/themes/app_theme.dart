import 'package:flutter/material.dart';

class AppTheme {
  static const Color lightBg = Colors.white;
  static const Color darkBg = Color(0xFF0A0E21);

  // Light Theme
  static final light = ThemeData(
    fontFamily: 'Righteous',
    brightness: Brightness.light,
    scaffoldBackgroundColor: lightBg,
    appBarTheme: const AppBarTheme(
      backgroundColor: lightBg,
      foregroundColor: Colors.black,
      elevation: 0,
    ),
    iconTheme: IconThemeData(color: Colors.black),
    textTheme: const TextTheme(
      bodyLarge: TextStyle(color: Colors.black),
      bodyMedium: TextStyle(color: Colors.black87),
      titleLarge: TextStyle(
        color: Colors.black,
        fontWeight: FontWeight.bold,
      ),
    ),
  );

  // Dark Theme
  static final dark = ThemeData(
    fontFamily: 'Righteous',
    brightness: Brightness.dark,
    scaffoldBackgroundColor: darkBg,
    appBarTheme: const AppBarTheme(
      backgroundColor: darkBg,
      foregroundColor: Colors.white,
      elevation: 0,
    ),
    iconTheme: IconThemeData(color: Colors.white),
    textTheme: const TextTheme(
      bodyLarge: TextStyle(color: Colors.white),
      bodyMedium: TextStyle(color: Colors.white70),
      titleLarge: TextStyle(
        color: Colors.white,
        fontWeight: FontWeight.bold,
      ),
    ),
  );
}

// ============================================
// THEME EXTENSION - ADD THIS BELOW
// ============================================

extension AppColors on BuildContext {
  AppColorScheme get colors {
    final isDark = Theme.of(this).brightness == Brightness.dark;
    return isDark ? AppColorScheme.dark() : AppColorScheme.light();
  }
}

class AppColorScheme {
  final Color background;
  final Color cardBackground;
  final Color primaryText;
  final Color secondaryText;
  final Color border;
  final Color imagePlaceholder;
  final Color iconPlaceholder;
  final Color shadowColor;
  final Color emptyStateText;
  final Color emptyStateSubtext;
  final Color stockIndicatorActive;
  final Color stockIndicatorInactive;
  final Color toggleButtonBackground;
  final Color toggleButtonIcon;

  AppColorScheme({
    required this.background,
    required this.cardBackground,
    required this.primaryText,
    required this.secondaryText,
    required this.border,
    required this.imagePlaceholder,
    required this.iconPlaceholder,
    required this.shadowColor,
    required this.emptyStateText,
    required this.emptyStateSubtext,
    required this.stockIndicatorActive,
    required this.stockIndicatorInactive,
    required this.toggleButtonBackground,
    required this.toggleButtonIcon,
  });

  // Light Mode Colors
  factory AppColorScheme.light() {
    return AppColorScheme(
      background: Colors.white,
      cardBackground: Colors.white,
      primaryText: Colors.black87,
      secondaryText: Colors.grey.shade600,
      border: Colors.grey.shade400,
      imagePlaceholder: Colors.grey.shade200,
      iconPlaceholder: Colors.grey,
      shadowColor: Colors.black.withOpacity(0.05),
      emptyStateText: Colors.grey.shade700,
      emptyStateSubtext: Colors.grey.shade600,
      stockIndicatorActive: Colors.orange,
      stockIndicatorInactive: Colors.grey,
      toggleButtonBackground: Colors.black,
      toggleButtonIcon: Colors.white,
    );
  }

  // Dark Mode Colors
  factory AppColorScheme.dark() {
    return AppColorScheme(
      background: const Color(0xFF0A0E21),
      cardBackground: const Color(0xFF0A0E21),
      primaryText: Colors.white,
      secondaryText: Colors.grey.shade400,
      border: Colors.grey.shade800,
      imagePlaceholder: Colors.grey.shade700,
      iconPlaceholder: Colors.grey.shade500,
      shadowColor: Colors.black.withOpacity(0.3),
      emptyStateText: Colors.grey.shade400,
      emptyStateSubtext: Colors.grey.shade500,
      stockIndicatorActive: Colors.orange,
      stockIndicatorInactive: Colors.grey.shade500,
      toggleButtonBackground: Colors.white,
      toggleButtonIcon: Colors.black,
    );
  }
}