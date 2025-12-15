// lib/theme/app_theme.dart

import 'package:flutter/material.dart';

class AppTheme {
  static ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: const Color(0xFF0F0F0F), // Deep Dark Background
    primaryColor: const Color(0xFFD32F2F), // Red Accent
    colorScheme: const ColorScheme.dark(
      primary: Color(0xFFD32F2F),
      secondary: Color(0xFF1E1E1E), // Input Field/Card background
      surface: Color(0xFF0F0F0F),
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.transparent,
      elevation: 0,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFFD32F2F),
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        minimumSize: const Size(double.infinity, 50),
      ),
    ),
    useMaterial3: true,
  );
}