import 'package:flutter/material.dart';

class AppTheme {
  // Tom Violet dark theme (default per spec)
  static const darkTheme = ThemeData.dark().copyWith(
    useMaterial3: true,
    brightness: Brightness.dark,
    scaffoldBackgroundColor: const Color(0xFF0B0914),
    colorScheme: ColorScheme.dark(
      background: const Color(0xFF0B0914),
      surface: const Color(0xFF221C40),
      onBackground: const Color(0xFF130F26),
      onSurface: const Color(0xFFE4E2FF),
      primary: const Color(0xFFA898FF), // accent
      secondary: const Color(0xFFFFB38A), // coral
      error: Colors.red,
    ),
    textTheme: TextTheme(
      displayLarge: const TextStyle(
        fontFamily: 'BricolageGrotesque',
        fontWeight: FontWeight.w800,
        color: Color(0xFFE4E2FF),
        fontSize: 32,
      ),
      bodyLarge: const TextStyle(
        fontFamily: 'Inter',
        fontWeight: FontWeight.w400,
        color: Color(0xFFE4E2FF),
        fontSize: 16,
      ),
      bodyMedium: const TextStyle(
        fontFamily: 'Inter',
        fontWeight: FontWeight.w500,
        color: Color(0xFFE4E2FF),
        fontSize: 14,
      ),
    ),
    iconTheme: const IconThemeData(color: Color(0xFFB3ACD6)),
    floatingActionButtonTheme: const FABButtonThemeData(
      backgroundColor: Color(0xFFA898FF),
    ),
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      selectedItemColor: Color(0xFFA898FF),
      unselectedItemColor: Color(0xFFB3ACD6),
    ),
  );
}
