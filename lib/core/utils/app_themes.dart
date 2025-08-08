import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:recipe/core/basic_features.dart';

class AppThemes {
  static appThemeData(String fontFamily) => {
    AppTheme.lightTheme: ThemeData(
      scaffoldBackgroundColor: ColorConst.whiteColor,
      brightness: Brightness.light,
      colorScheme: lightThemeColors(),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        elevation: 20,
        backgroundColor: ColorConst.onBottomNavBackgroundLight,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: ColorConst.onPrimaryContainerLight,
        unselectedItemColor: ColorConst.onSecondaryColorLight,
        selectedLabelStyle: fontStyleMedium10,
        unselectedLabelStyle: fontStyleMedium10,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: ColorConst.primaryColorLight,
        elevation: 0.0,
        systemOverlayStyle: SystemUiOverlayStyle(
          statusBarColor: Colors.transparent,
          statusBarIconBrightness: Brightness.dark,
        ),
      ),
      fontFamily: fontFamily,
      dividerColor: ColorConst.dividerLightColor,
      textButtonTheme: TextButtonThemeData(style: TextButton.styleFrom(foregroundColor: ColorConst.whiteColor)),
      textTheme: TextTheme(
        headlineLarge: TextStyle(
          fontSize: Dimensions.sp18,
          color: ColorConst.textColorBlack,
          fontWeight: FontAsset.regular,
        ),
        headlineMedium: TextStyle(
          fontSize: Dimensions.sp16,
          color: ColorConst.textColorBlack,
          fontWeight: FontAsset.regular,
        ),
        bodyLarge: TextStyle(
          fontSize: Dimensions.sp14,
          color: ColorConst.textColorBlack,
          fontWeight: FontAsset.regular,
        ),
        bodyMedium: TextStyle(
          fontSize: Dimensions.sp12,
          color: ColorConst.textColorBlack,
          fontWeight: FontAsset.regular,
        ),
        bodySmall: TextStyle(
          fontSize: Dimensions.sp10,
          color: ColorConst.textColorBlack,
          fontWeight: FontAsset.regular,
        ),
      ),
    ),

    AppTheme.darkTheme: ThemeData(
      scaffoldBackgroundColor: ColorConst.blackColor,
      fontFamily: fontFamily,
      brightness: Brightness.dark,
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        elevation: 20,
        backgroundColor: ColorConst.onBottomNavBackgroundDark,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: ColorConst.primaryContainerLight,
        unselectedItemColor: ColorConst.onSecondaryColorLight,
        selectedLabelStyle: fontStyleMedium10,
        unselectedLabelStyle: fontStyleMedium10,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: ColorConst.primaryColorDark,
        elevation: 0.0,
        systemOverlayStyle: SystemUiOverlayStyle(
          statusBarColor: Colors.transparent,
          statusBarIconBrightness: Brightness.light,
        ),
      ),
      dividerColor: ColorConst.dividerDarkColor,
      colorScheme: darkThemeColors(),
      textTheme: TextTheme(
        headlineLarge: TextStyle(
          fontSize: Dimensions.sp18,
          color: ColorConst.textColorWhite,
          fontWeight: FontAsset.regular,
        ),
        headlineMedium: TextStyle(
          fontSize: Dimensions.sp16,
          color: ColorConst.textColorWhite,
          fontWeight: FontAsset.regular,
        ),
        bodyLarge: TextStyle(
          fontSize: Dimensions.sp14,
          color: ColorConst.textColorWhite,
          fontWeight: FontAsset.regular,
        ),
        bodyMedium: TextStyle(
          fontSize: Dimensions.sp12,
          color: ColorConst.textColorWhite,
          fontWeight: FontAsset.regular,
        ),
        bodySmall: TextStyle(
          fontSize: Dimensions.sp10,
          color: ColorConst.textColorWhite,
          fontWeight: FontAsset.regular,
        ),
      ),
    ),
  };
}

enum AppTheme { lightTheme, darkTheme }

ColorScheme lightThemeColors() {
  return ColorScheme(
    brightness: Brightness.light,
    primary: ColorConst.primaryColorLight,           // Primary green
    onPrimary:  ColorConst.onPrimaryColorLight,         // White for contrast
    secondary: ColorConst.secondaryColorLight,         // Secondary orange
    onSecondary: ColorConst.onSecondaryColorLight,       // Black for contrast
    primaryContainer: ColorConst.primaryContainerLight,  // Light green container
    onPrimaryContainer: ColorConst.onPrimaryContainerLight,
    error: Color(0xFFB3261E),             // Material red error
    onError: Color(0xFFFFFFFF),
    background: ColorConst.primaryColorLight,        // Light background
    onBackground: ColorConst.blackColor,
    surface: ColorConst.textGradientOrangeColor,           // White surface
    onSurface: ColorConst.blackColor,
  );
}

ColorScheme darkThemeColors() {
  return const ColorScheme(
    brightness: Brightness.dark,
    primary: ColorConst.primaryColorDark,            // Lighter tint of primary for dark
    onPrimary: ColorConst.onPrimaryColorDark,
    secondary: ColorConst.secondaryColorDark,          // Softer orange
    onSecondary: ColorConst.onSecondaryColorDark,
    primaryContainer: ColorConst.primaryContainerDark,   // Deeper green container
    onPrimaryContainer: ColorConst.onPrimaryContainerDark,
    error: Color(0xFFF2B8B5),              // Soft red
    onError: Color(0xFF601410),
    background: ColorConst.primaryColorDark,         // Typical dark background
    onBackground: ColorConst.whiteColor,
    surface: ColorConst.textGradientOrangeColor,            // Slightly lighter than bg
    onSurface: ColorConst.whiteColor,
  );
}
