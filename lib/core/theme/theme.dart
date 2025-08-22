import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../constant/constant.dart';

class AppTheme {
  static ThemeData get lightTheme {
    final base = ThemeData.light(useMaterial3: true);
    
    return base.copyWith(
      scaffoldBackgroundColor: AppColors.backgroundLight,
      textTheme: GoogleFonts.poppinsTextTheme(base.textTheme.copyWith(
        displayLarge: AppTextStyles.bigSemibold,
        displayMedium: AppTextStyles.bigMedium,
        displaySmall: AppTextStyles.bigReguler,
        bodyLarge: AppTextStyles.mediumSemibold,
        bodyMedium: AppTextStyles.mediumMedium,
        bodySmall: AppTextStyles.mediumReguler,
        titleLarge: AppTextStyles.smallSemibold,
        titleMedium: AppTextStyles.smallMedium,
        titleSmall: AppTextStyles.smallReguler,
      )),

      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: AppColors.bluePrimary,
        foregroundColor: AppColors.textColorPrimary,
      ),

      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.bluePrimary,
          side: BorderSide(color: AppColors.bluePrimary),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          // minimumSize: Size.fromWidth(100),
          textStyle: TextStyle(
            fontFamily: 'Poppins',
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: AppColors.bluePrimary,
          ),
        ),
      ),

      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.bluePrimary,
          foregroundColor: AppColors.textColorTertiary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          // minimumSize: Size.fromWidth(100),
          textStyle: TextStyle(
            fontFamily: 'Poppins',
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: AppColors.textColorPrimary,
          ),
        ),
      ),

      // colorScheme: base.colorScheme.copyWith(
      //   primary: AppColors.bluePrimary,
      //   secondary: AppColors.blueSecondary,
      //   onPrimary: AppColors.textColorPrimary,
      //   onSecondary: AppColors.textColorSecondary,
      //   surface: AppColors.backgroundLight,
      // ),
    );
  }
}
