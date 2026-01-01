import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:meet_dentist_app/constants/colors_constant.dart';
import 'package:meet_dentist_app/constants/sizes_constant.dart';

class AppTheme {
  static ThemeData lightTheme() {
    return ThemeData.light().copyWith(
      primaryColor: AppColors.primaryColor,
      scaffoldBackgroundColor: AppColors.backgroundColor,
      disabledColor: AppColors.disabledColor,
      colorScheme: ColorScheme.light(
        background: AppColors.backgroundColor,
        onBackground: AppColors.whiteColor,
        primary: AppColors.primaryColor,
        surface: AppColors.blackColor,
        onSurface: AppColors.whiteColor,
        outline: AppColors.outlineColor,
        surfaceTint: AppColors.disabledColor,
        error: AppColors.dangerColor,
        tertiary: AppColors.warningColor,
        shadow: AppColors.disabledColor,
        inverseSurface: AppColors.greyColor,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.whiteColor,
        foregroundColor: AppColors.blackColor,
        centerTitle: false,
        elevation: 0,
        titleSpacing: Sizes.s0,
        titleTextStyle: GoogleFonts.plusJakartaSans(
          fontSize: FontSizes.s18,
          fontWeight: FontWeight.w600,
          color: AppColors.blackColor,
        ),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: Colors.transparent,
      ),
      inputDecorationTheme: InputDecorationTheme(
        isDense: true,
        filled: true,
        fillColor: AppColors.whiteColor,
        hintStyle: GoogleFonts.plusJakartaSans(
          fontSize: FontSizes.s14,
          fontWeight: FontWeight.w400,
          letterSpacing: 0.1,
          color: AppColors.greyColor,
        ),
        contentPadding: EdgeInsets.symmetric(
          horizontal: Sizes.s12,
          vertical: Sizes.s16,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(Sizes.s8),
          borderSide: BorderSide(color: AppColors.outlineColor),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(Sizes.s8),
          borderSide: BorderSide(color: AppColors.outlineColor),
        ),
        disabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(Sizes.s8),
          borderSide: BorderSide(color: AppColors.outlineColor),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(Sizes.s8),
          borderSide: BorderSide(color: AppColors.outlineColor),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(Sizes.s8),
          borderSide: BorderSide(color: AppColors.dangerColor),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(Sizes.s8),
          borderSide: BorderSide(color: AppColors.dangerColor),
        ),
      ),
      textTheme:
          TextTheme(
            displayLarge: GoogleFonts.plusJakartaSans(
              fontSize: FontSizes.s32,
              fontWeight: FontWeight.w700,
            ),
            displayMedium: GoogleFonts.plusJakartaSans(
              fontSize: FontSizes.s32,
              fontWeight: FontWeight.w600,
            ),
            displaySmall: GoogleFonts.plusJakartaSans(
              fontSize: FontSizes.s32,
              fontWeight: FontWeight.w400,
            ),
            headlineLarge: GoogleFonts.plusJakartaSans(
              fontSize: FontSizes.s24,
              fontWeight: FontWeight.w700,
            ),
            headlineMedium: GoogleFonts.plusJakartaSans(
              fontSize: FontSizes.s24,
              fontWeight: FontWeight.w600,
            ),
            headlineSmall: GoogleFonts.plusJakartaSans(
              fontSize: FontSizes.s24,
              fontWeight: FontWeight.w500,
            ),
            titleLarge: GoogleFonts.plusJakartaSans(
              fontSize: FontSizes.s18,
              fontWeight: FontWeight.w700,
            ),
            titleMedium: GoogleFonts.plusJakartaSans(
              fontSize: FontSizes.s18,
              fontWeight: FontWeight.w600,
            ),
            titleSmall: GoogleFonts.plusJakartaSans(
              fontSize: FontSizes.s18,
              fontWeight: FontWeight.w400,
            ),
            labelLarge: GoogleFonts.plusJakartaSans(
              fontSize: FontSizes.s14,
              fontWeight: FontWeight.w700,
            ),
            labelMedium: GoogleFonts.plusJakartaSans(
              fontSize: FontSizes.s14,
              fontWeight: FontWeight.w600,
            ),
            labelSmall: GoogleFonts.plusJakartaSans(
              fontSize: FontSizes.s14,
              fontWeight: FontWeight.w400,
              letterSpacing: 0.1,
            ),
            bodyLarge: GoogleFonts.plusJakartaSans(
              fontSize: FontSizes.s10,
              fontWeight: FontWeight.w700,
            ),
            bodyMedium: GoogleFonts.plusJakartaSans(
              fontSize: FontSizes.s10,
              fontWeight: FontWeight.w600,
            ),
            bodySmall: GoogleFonts.plusJakartaSans(
              fontSize: FontSizes.s10,
              fontWeight: FontWeight.w400,
            ),
          ).apply(
            bodyColor: AppColors.blackColor,
            displayColor: AppColors.blackColor,
          ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          padding: EdgeInsets.symmetric(
            horizontal: Sizes.s24,
            vertical: Sizes.s12,
          ),
          backgroundColor: AppColors.primaryColor,
          foregroundColor: AppColors.whiteColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(Sizes.s12),
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.outlineColor.withOpacity(0.5),
          padding: EdgeInsets.symmetric(
            horizontal: Sizes.s24,
            vertical: Sizes.s12,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(Sizes.s12),
          ),
          side: BorderSide(color: AppColors.primaryColor),
        ),
      ),
    );
  }
}
