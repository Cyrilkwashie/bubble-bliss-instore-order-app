import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppTheme {
  AppTheme._();

  static ThemeData get lightTheme {
    const poppins = 'Poppins';
    final baseText = ThemeData.light().textTheme.apply(
      fontFamily: poppins,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: AppColors.background,

      // ── Color Scheme ────────────────────────────────────
      colorScheme: const ColorScheme.light(
        primary: AppColors.brand,
        onPrimary: AppColors.inkOnBrand,
        secondary: AppColors.brandDark,
        onSecondary: AppColors.inkOnBrand,
        surface: AppColors.surface,
        onSurface: AppColors.ink,
        error: AppColors.error,
        onError: Colors.white,
      ),

      // ── Typography ──────────────────────────────────────
      textTheme: baseText.copyWith(
        displayLarge: baseText.displayLarge!.copyWith(
          fontSize: 48, fontWeight: FontWeight.w800,
          color: AppColors.ink, letterSpacing: -1.5, height: 1.1,
        ),
        displayMedium: baseText.displayMedium!.copyWith(
          fontSize: 36, fontWeight: FontWeight.w700,
          color: AppColors.ink, letterSpacing: -0.8, height: 1.15,
        ),
        displaySmall: baseText.displaySmall!.copyWith(
          fontSize: 28, fontWeight: FontWeight.w700,
          color: AppColors.ink, letterSpacing: -0.3,
        ),
        headlineLarge: baseText.headlineLarge!.copyWith(
          fontSize: 24, fontWeight: FontWeight.w700, color: AppColors.ink,
        ),
        headlineMedium: baseText.headlineMedium!.copyWith(
          fontSize: 20, fontWeight: FontWeight.w600, color: AppColors.ink,
        ),
        headlineSmall: baseText.headlineSmall!.copyWith(
          fontSize: 17, fontWeight: FontWeight.w600, color: AppColors.ink,
        ),
        titleLarge: baseText.titleLarge!.copyWith(
          fontSize: 18, fontWeight: FontWeight.w600, color: AppColors.ink,
          letterSpacing: 0.15,
        ),
        titleMedium: baseText.titleMedium!.copyWith(
          fontSize: 15, fontWeight: FontWeight.w500,
          color: AppColors.inkSecondary,
        ),
        bodyLarge: baseText.bodyLarge!.copyWith(
          fontSize: 16, fontWeight: FontWeight.w400,
          color: AppColors.inkSecondary, height: 1.55,
        ),
        bodyMedium: baseText.bodyMedium!.copyWith(
          fontSize: 14, fontWeight: FontWeight.w400,
          color: AppColors.inkSecondary, height: 1.5,
        ),
        bodySmall: baseText.bodySmall!.copyWith(
          fontSize: 12, fontWeight: FontWeight.w400,
          color: AppColors.inkTertiary, height: 1.4,
        ),
        labelLarge: baseText.labelLarge!.copyWith(
          fontSize: 15, fontWeight: FontWeight.w600,
          color: AppColors.ink, letterSpacing: 0.3,
        ),
        labelSmall: baseText.labelSmall!.copyWith(
          fontSize: 11, fontWeight: FontWeight.w600,
          color: AppColors.inkTertiary, letterSpacing: 1.2,
        ),
      ),

      // ── Elevated Button ─────────────────────────────────
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.brand,
          foregroundColor: AppColors.inkOnBrand,
          disabledBackgroundColor: AppColors.surfaceHover,
          disabledForegroundColor: AppColors.inkDisabled,
          padding: const EdgeInsets.symmetric(horizontal: 36, vertical: 18),
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          textStyle: const TextStyle(
            fontFamily: poppins,
            fontSize: 16,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.2,
          ),
        ),
      ),

      // ── Outlined Button ──────────────────────────────────
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.ink,
          padding: const EdgeInsets.symmetric(horizontal: 36, vertical: 18),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          side: const BorderSide(color: AppColors.border, width: 1.5),
          textStyle: const TextStyle(
            fontFamily: poppins,
            fontSize: 15,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),

      // ── Card ─────────────────────────────────────────────
      cardTheme: CardThemeData(
        color: AppColors.background,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        margin: EdgeInsets.zero,
      ),

      // ── Divider ──────────────────────────────────────────
      dividerTheme: const DividerThemeData(
        color: AppColors.border,
        thickness: 1,
        space: 0,
      ),

      // ── Icon ─────────────────────────────────────────────
      iconTheme: const IconThemeData(
        color: AppColors.inkSecondary,
        size: 24,
      ),

      // ── Snack Bar ────────────────────────────────────────
      snackBarTheme: SnackBarThemeData(
        backgroundColor: AppColors.ink,
        contentTextStyle: const TextStyle(
          fontFamily: poppins,
          fontSize: 14,
          fontWeight: FontWeight.w500,
          color: Colors.white,
        ),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
        ),
      ),
    );
  }
}
