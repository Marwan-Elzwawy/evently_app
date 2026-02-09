import 'package:evently_app/utils/app_assets.dart';
import 'package:evently_app/utils/app_colors.dart';
import 'package:evently_app/utils/app_styles.dart';
import 'package:flutter/material.dart';

class AppTheme {
  static final ThemeData lightTheme = ThemeData(
    scaffoldBackgroundColor: AppColors.backgroundLight,
    textTheme: TextTheme(
      headlineMedium: AppStyles.semi20Black,
      headlineSmall: AppStyles.regular14Light,
      headlineLarge: AppStyles.medium16Black,
      bodyMedium: AppStyles.semi20MainLight,
      bodySmall: AppStyles.semi20TextColor,
      bodyLarge: AppStyles.medium20TextColor,
      displayMedium: AppStyles.medium18White,
      displayLarge: AppStyles.regular14MainLight,
    ),
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: AppColors.whiteColor,
      selectedItemColor: AppColors.mainLight,
      unselectedItemColor: AppColors.disableColor,
    ),
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: AppColors.mainLight,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(50)),
    ),
  );
  static final ThemeData darkTheme = ThemeData(
    scaffoldBackgroundColor: AppColors.backgroundDark,
    textTheme: TextTheme(
      headlineMedium: AppStyles.semi20White,
      headlineSmall: AppStyles.regular14Dark,
      headlineLarge: AppStyles.medium16White,
      bodyMedium: AppStyles.semi20MainLight,
      bodySmall: AppStyles.semi20TextColor,
      bodyLarge: AppStyles.medium20White,
      displayMedium: AppStyles.medium18MainDark,
      displayLarge: AppStyles.regular14MainDark,
    ),
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: AppColors.backgroundDark,
      selectedItemColor: AppColors.mainDark,
      unselectedItemColor: AppColors.disableColor,
    ),
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: AppColors.mainDark,
      shape: StadiumBorder(),
    ),
  );
}
