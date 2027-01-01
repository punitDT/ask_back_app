import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // Tom Violet dark theme (default per spec)
  static ThemeData get darkTheme {
    final base = ThemeData.dark(useMaterial3: true);
    final textTheme = GoogleFonts.interTextTheme(base.textTheme).copyWith(
      displayLarge: GoogleFonts.bricolageGrotesque(
        fontWeight: FontWeight.w800,
        color: const Color(0xFFE4E2FF),
        fontSize: 32.sp,
      ),
      titleLarge: GoogleFonts.bricolageGrotesque(
        fontWeight: FontWeight.w700,
        color: const Color(0xFFE4E2FF),
        fontSize: 22.sp,
      ),
      bodyLarge: GoogleFonts.inter(
        fontWeight: FontWeight.w400,
        color: const Color(0xFFE4E2FF),
        fontSize: 16.sp,
      ),
      bodyMedium: GoogleFonts.inter(
        fontWeight: FontWeight.w500,
        color: const Color(0xFFE4E2FF),
        fontSize: 14.sp,
      ),
      bodySmall: GoogleFonts.inter(
        fontWeight: FontWeight.w400,
        color: const Color(0xFFB3ACD6),
        fontSize: 12.sp,
      ),
    );

    return base.copyWith(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: const Color(0xFF0B0914),
      colorScheme: const ColorScheme.dark(
        surface: Color(0xFF221C40),
        onSurface: Color(0xFFE4E2FF),
        primary: Color(0xFFA898FF), // accent
        secondary: Color(0xFFFFB38A), // coral
        error: Colors.red,
        onPrimary: Color(0xFF130F26),
      ),
      textTheme: textTheme,
      appBarTheme: AppBarTheme(
        backgroundColor: const Color(0xFF221C40),
        foregroundColor: const Color(0xFFE4E2FF),
        elevation: 0,
        centerTitle: false,
        titleTextStyle: textTheme.titleLarge,
      ),
      cardTheme: CardThemeData(
        color: const Color(0xFF221C40),
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16.r),
        ),
      ),
      iconTheme: const IconThemeData(color: Color(0xFFB3ACD6)),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: Color(0xFF130F26),
        selectedItemColor: Color(0xFFA898FF),
        unselectedItemColor: Color(0xFFB3ACD6),
        type: BottomNavigationBarType.fixed,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          minimumSize: Size.fromHeight(48.h),
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
          textStyle: GoogleFonts.inter(fontSize: 15.sp, fontWeight: FontWeight.w600),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        contentPadding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12.r)),
      ),
      dividerColor: const Color(0xFF333047),
    );
  }
}
