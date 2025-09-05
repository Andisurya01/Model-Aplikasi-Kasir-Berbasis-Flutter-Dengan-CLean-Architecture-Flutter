import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../constant/constant.dart';

class AppTheme {
  static ThemeData get lightTheme {
    final base = ThemeData.light(useMaterial3: true);

    return base.copyWith(
      scaffoldBackgroundColor: AppColors.backgroundLight,
      textTheme: GoogleFonts.poppinsTextTheme(
        base.textTheme.copyWith(
          displayLarge: AppTextStyles.bigSemibold,
          displayMedium: AppTextStyles.bigMedium,
          displaySmall: AppTextStyles.bigReguler,
          bodyLarge: AppTextStyles.mediumSemibold,
          bodyMedium: AppTextStyles.mediumMedium,
          bodySmall: AppTextStyles.mediumReguler,
          titleLarge: AppTextStyles.smallSemibold,
          titleMedium: AppTextStyles.smallMedium,
          titleSmall: AppTextStyles.smallReguler,
        ),
      ),

      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: AppColors.bluePrimary,
        foregroundColor: AppColors.textColorPrimary,
        elevation: 0,
        focusElevation: 0,
        highlightElevation: 0,
      ),

      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.bluePrimary,
          side: BorderSide(color: AppColors.bluePrimary),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          // minimumSize: Size.fromWidth(100),
          textStyle: TextStyle(
            fontFamily: 'Poppins',
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: AppColors.bluePrimary,
          ),
          minimumSize: Size(double.infinity, 50),
        ),
      ),

      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.bluePrimary,
          foregroundColor: AppColors.textColorTertiary,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          // minimumSize: Size.fromWidth(100),
          textStyle: TextStyle(
            fontFamily: 'Poppins',
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: AppColors.textColorPrimary,
          ),
          minimumSize: Size(double.infinity, 50),
        ),
      ),

      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: AppColors.bluePrimary,
          textStyle: TextStyle(
            fontFamily: 'Poppins',
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: AppColors.bluePrimary,
          ),
        ),
      ),
      textSelectionTheme: TextSelectionThemeData(
        cursorColor: AppColors.bluePrimary,
        selectionColor: AppColors.bluePrimary.withOpacity(0.5),
        selectionHandleColor: AppColors.bluePrimary,
      ),
      inputDecorationTheme: InputDecorationTheme(
        // floatingLabelBehavior: FloatingLabelBehavior.values[2],
        filled: true,
        fillColor: AppColors.backgroundLight,
        contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 9),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: AppColors.backgroundGrey),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: AppColors.bluePrimary, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.red, width: 2),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.red, width: 2),
        ),
        labelStyle: TextStyle(
          fontFamily: 'Poppins',
          fontSize: 16,
          fontWeight: FontWeight.w400,
          color: AppColors.textColorPrimary,
        ),
        counterStyle: TextStyle(
          fontFamily: 'Poppins',
          fontSize: 12,
          fontWeight: FontWeight.w400,
          color: AppColors.backgroundDark,
        ),
        errorStyle: TextStyle(
          fontFamily: 'Poppins',
          fontSize: 12,
          fontWeight: FontWeight.w400,
          color: Colors.red,
        ),
        hintStyle: TextStyle(
          fontFamily: 'Poppins',
          fontSize: 16,
          fontWeight: FontWeight.w400,
          color: AppColors.backgroundGrey,
        ),
      ),

      // colorScheme: base.colorScheme.copyWith(
      //   primary: AppColors.bluePrimary,
      //   secondary: AppColors.blueSecondary,
      //   onPrimary: AppColors.textColorPrimary,
      //   onSecondary: AppColors.textColorSecondary,
      //   surface: AppColors.backgroundLight,
      // ),
      iconButtonTheme: IconButtonThemeData(
        style: IconButton.styleFrom(
          foregroundColor: AppColors.primary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),

          backgroundColor: AppColors.backgroundLight,
          // backgroundColor: AppColors.backgroundLight,
          // padding: EdgeInsets.all(8),
          // shape: RoundedRectangleBorder(
          //   borderRadius: BorderRadius.circular(8),
          // ),
        ),
      ),
      dropdownMenuTheme: DropdownMenuThemeData(
        inputDecorationTheme: InputDecorationTheme(
          fillColor: AppColors.backgroundLight,
          filled: true
        ),
        menuStyle: MenuStyle(
          // backgroundColor: AppColors.backgroundLight,
          shape: MaterialStateProperty.all(
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),

          ),
          backgroundColor: WidgetStateColor.fromMap({
            MaterialState.selected: AppColors.bluePrimary,
            MaterialState.hovered: AppColors.bluePrimary.withOpacity(0.5),
            MaterialState.focused: AppColors.bluePrimary,
          }),
        ),
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.backgroundLight,
        foregroundColor: AppColors.textColorPrimary,
        surfaceTintColor: AppColors.backgroundLight,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: AppTextStyles.mediumSemibold.copyWith(
          color: AppColors.textColorPrimary,
        ),
        iconTheme: IconThemeData(
          color: AppColors.primary,
        ),
      ),
    );
  }
}
