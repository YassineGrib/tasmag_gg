import 'package:flutter/material.dart';

class AppTheme {  static const Color primaryColor = Color(0xFF6C63FF); // Purple from the button
// static const Color backgroundColor = Color(0xFFF3F3F3);
static const Color backgroundColor = Color(0xFFFAFAFA);



static const Color titleColor = Color(0xFF2D2D2D);
static const Color subtitleColor = Color(0xFF757575);

  // Home Page Colors
  static const Color bannerStart = Color(0xFF6C63FF);
  static const Color bannerEnd = Color(0xFF8B85FF); // Slightly lighter purple
  static const Color cardLightBlue = Color(0xFFE3F2FD);
  static const Color cardLightOrange = Color(0xFFFFE0B2);
  static const Color cardLightPink = Color(0xFFFCE4EC);
  static const Color cardLightPurple = Color(0xFFF3E5F5);

  static const Color progressBlue = Color(0xFF2196F3);
  static const Color progressOrange = Color(0xFFFF9800);
  static const Color progressPink = Color(0xFFE91E63);
  static const Color progressPurple = Color(0xFF9C27B0);

  static ThemeData get lightTheme {
    return ThemeData(
      primaryColor: primaryColor,
      scaffoldBackgroundColor: backgroundColor,
      fontFamily: 'Roboto', // Assuming Roboto or similar sans-serif
      colorScheme: ColorScheme.fromSeed(
        seedColor: primaryColor,
        primary: primaryColor,
        surface: backgroundColor,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryColor,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 32),
          textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
      ),
      textTheme: const TextTheme(
        headlineLarge: TextStyle(
          fontSize: 28,
          fontWeight: FontWeight.bold,
          color: titleColor,
          height: 1.2,
        ),
        headlineMedium: TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.bold,
          color: titleColor,
        ),
        titleLarge: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: titleColor,
        ),
        bodyMedium: TextStyle(fontSize: 16, color: subtitleColor, height: 1.5),
        bodySmall: TextStyle(fontSize: 14, color: subtitleColor),
      ),
      useMaterial3: true,
    );
  }
}
