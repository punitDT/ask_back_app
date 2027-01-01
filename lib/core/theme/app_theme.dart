import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  // Dark
  static const darkBg = Color(0xFF0B0914);
  static const darkSurface = Color(0xFF221C40);
  static const darkInk = Color(0xFF130F26);
  static const darkText = Color(0xFFF4F2FF);
  static const darkMuted = Color(0xFFB3ACD6);
  static const darkAccent = Color(0xFFC4B5FF);
  static const darkCoral = Color(0xFFFFB38A);
  static const darkBorder = Color(0xFF4A4175);

  // Light
  static const lightBg = Color(0xFFF5F3FB);
  static const lightSurface = Color(0xFFFFFFFF);
  static const lightInk = Color(0xFF1A1530);
  static const lightText = Color(0xFF1A1530);
  static const lightMuted = Color(0xFF6B6490);
  static const lightAccent = Color(0xFF6B4CE6);
  static const lightCoral = Color(0xFFE07A4A);
  static const lightBorder = Color(0xFFDDD6F3);
}

class AppTheme {
  static ThemeData get darkTheme => _theme(Brightness.dark);
  static ThemeData get lightTheme => _theme(Brightness.light);

  static const ctaHeight = 52.0;

  static ThemeData _theme(Brightness brightness) {
    final isDark = brightness == Brightness.dark;
    final bg = isDark ? AppColors.darkBg : AppColors.lightBg;
    final surface = isDark ? AppColors.darkSurface : AppColors.lightSurface;
    final ink = isDark ? AppColors.darkInk : AppColors.lightInk;
    final text = isDark ? AppColors.darkText : AppColors.lightText;
    final muted = isDark ? AppColors.darkMuted : AppColors.lightMuted;
    final accent = isDark ? AppColors.darkAccent : AppColors.lightAccent;
    final coral = isDark ? AppColors.darkCoral : AppColors.lightCoral;
    final border = isDark ? AppColors.darkBorder : AppColors.lightBorder;

    final base = ThemeData(brightness: brightness, useMaterial3: true);
    final textTheme = GoogleFonts.interTextTheme(base.textTheme).copyWith(
      displayLarge: GoogleFonts.bricolageGrotesque(
        fontWeight: FontWeight.w800,
        color: text,
        fontSize: 30.sp,
        height: 1.15,
      ),
      titleLarge: GoogleFonts.bricolageGrotesque(
        fontWeight: FontWeight.w800,
        color: text,
        fontSize: 22.sp,
      ),
      titleMedium: GoogleFonts.inter(
        fontWeight: FontWeight.w700,
        color: text,
        fontSize: 16.sp,
      ),
      bodyLarge: GoogleFonts.inter(fontWeight: FontWeight.w500, color: text, fontSize: 15.sp),
      bodyMedium: GoogleFonts.inter(fontWeight: FontWeight.w400, color: text, fontSize: 14.sp),
      bodySmall: GoogleFonts.inter(fontWeight: FontWeight.w400, color: muted, fontSize: 12.sp),
      labelLarge: GoogleFonts.inter(fontWeight: FontWeight.w700, color: text, fontSize: 14.sp),
    );

    final scheme = ColorScheme(
      brightness: brightness,
      primary: accent,
      onPrimary: isDark ? ink : Colors.white,
      secondary: coral,
      onSecondary: isDark ? ink : Colors.white,
      error: const Color(0xFFE35D6A),
      onError: Colors.white,
      surface: surface,
      onSurface: text,
      surfaceContainerHighest: isDark ? const Color(0xFF2D2650) : const Color(0xFFEAE6F7),
      onSurfaceVariant: muted,
      outline: border,
      shadow: Colors.black,
      scrim: Colors.black,
      inverseSurface: text,
      onInverseSurface: bg,
      inversePrimary: accent,
    );

    return base.copyWith(
      colorScheme: scheme,
      scaffoldBackgroundColor: bg,
      textTheme: textTheme,
      appBarTheme: AppBarTheme(
        backgroundColor: bg,
        foregroundColor: text,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: GoogleFonts.bricolageGrotesque(
          fontWeight: FontWeight.w800,
          color: text,
          fontSize: 20.sp,
        ),
      ),
      cardTheme: CardThemeData(
        color: surface,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(22.r),
          side: BorderSide(color: isDark ? Colors.transparent : border),
        ),
      ),
      dividerColor: border,
      iconTheme: IconThemeData(color: muted, size: 22.sp),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: ink,
        selectedItemColor: accent,
        unselectedItemColor: muted,
        type: BottomNavigationBarType.fixed,
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: ink,
        indicatorColor: accent,
        height: 68.h,
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return GoogleFonts.inter(
            fontSize: 11.sp,
            fontWeight: FontWeight.w600,
            color: selected ? accent : muted,
          );
        }),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return IconThemeData(color: selected ? (isDark ? ink : Colors.white) : muted, size: 22.sp);
        }),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: accent,
          foregroundColor: isDark ? ink : Colors.white,
          minimumSize: Size.fromHeight(50.h),
          padding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 14.h),
          elevation: 0,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(26.r)),
          textStyle: GoogleFonts.inter(fontSize: 15.sp, fontWeight: FontWeight.w700),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: text,
          minimumSize: Size.fromHeight(50.h),
          padding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 14.h),
          side: BorderSide(color: border),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(26.r)),
          textStyle: GoogleFonts.inter(fontSize: 15.sp, fontWeight: FontWeight.w700),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: accent,
          textStyle: GoogleFonts.inter(fontSize: 14.sp, fontWeight: FontWeight.w600),
        ),
      ),
      chipTheme: base.chipTheme.copyWith(
        backgroundColor: surface,
        selectedColor: accent,
        labelStyle: GoogleFonts.inter(fontSize: 12.sp, fontWeight: FontWeight.w700, color: text),
        side: BorderSide(color: border),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
        padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 8.h),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: surface,
        contentPadding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 14.h),
        hintStyle: GoogleFonts.inter(color: muted, fontSize: 14.sp),
        labelStyle: GoogleFonts.inter(color: muted, fontSize: 13.sp),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(14.r), borderSide: BorderSide(color: border)),
        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(14.r), borderSide: BorderSide(color: border)),
        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(14.r), borderSide: BorderSide(color: accent, width: 1.4)),
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: isDark ? const Color(0xFF332B5E) : ink,
        contentTextStyle: GoogleFonts.inter(color: Colors.white, fontSize: 13.sp),
        behavior: SnackBarBehavior.floating,
      ),
      listTileTheme: ListTileThemeData(
        iconColor: muted,
        textColor: text,
        contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 4.h),
      ),
    );
  }
}
