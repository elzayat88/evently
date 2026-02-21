import 'package:_04_evently/utiles/app_colors.dart';
import 'package:_04_evently/utiles/app_style.dart';
import 'package:flutter/material.dart';

class AppTheme {
  static final lightTheme = ThemeData(
    scaffoldBackgroundColor: AppLightColors.background,
      appBarTheme: AppBarTheme(backgroundColor: AppLightColors.background),
    textTheme: TextTheme(
      headlineLarge: AppStyle.semi20Black,
      headlineMedium: AppStyle.medium16Black,
      headlineSmall: AppStyle.regular14gray,
      labelLarge: AppStyle.medium24Blue,
      labelMedium: AppStyle.main18Light,
      labelSmall: AppStyle.textButtoninlight,
      displaySmall: AppStyle.secondaryText16,
      displayMedium: AppStyle.main18Lightt,
      titleSmall: AppStyle.next14Light,
      bodySmall: AppStyle.main14textL,
      bodyLarge: AppStyle.main18Light.copyWith(color: AppLightColors.mainText),
      bodyMedium: AppStyle.main14textL.copyWith(color: AppLightColors.mainColor),
      displayLarge: AppStyle.medium16White
    ),

    cardColor: AppLightColors.mainColor,
    canvasColor: AppLightColors.background,
    hintColor: AppLightColors.inputs,
    primaryColor: AppLightColors.inputs,
    highlightColor: AppLightColors.stroke,

    bottomSheetTheme: BottomSheetThemeData(
      backgroundColor: AppLightColors.background,
    ),

    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: AppLightColors.inputs,
      selectedItemColor: AppLightColors.mainColor,
      unselectedItemColor: AppLightColors.disable,
      selectedLabelStyle: AppStyle.regular12Black,
      unselectedLabelStyle: AppStyle.regular12gray,
    ),


    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: AppLightColors.mainColor,
      shape: StadiumBorder(),
    ),

    inputDecorationTheme: InputDecorationThemeData(
      filled: true,
      fillColor: AppLightColors.inputs,
      hintStyle: AppStyle.regular14gray,
      prefixIconColor: AppLightColors.disable,

      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(width: 2, color: AppLightColors.stroke),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(width: 2, color: AppLightColors.stroke),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(width: 2, color: Colors.red),
      ),

      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(width: 2, color: Colors.redAccent),
      ),
    ),

    dividerColor: AppLightColors.stroke,
    dividerTheme: DividerThemeData(indent: 10, endIndent: 10,),

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        backgroundColor: AppLightColors.inputs,
        side: BorderSide(color: AppLightColors.stroke),
        elevation: 0,
      ),
    ),
  );

  // =====================================================================================
  // =====================================================================================

  static final darkTheme = ThemeData(
    scaffoldBackgroundColor: AppDarkColors.background,
    appBarTheme: AppBarTheme(backgroundColor: AppDarkColors.background),
    textTheme: TextTheme(
      headlineLarge: AppStyle.semi20white,
      headlineMedium: AppStyle.medium16White,
      headlineSmall: AppStyle.regular14White,
      labelLarge: AppStyle.medium24White,
      labelMedium: AppStyle.main18Dark,
      labelSmall: AppStyle.textButtoninDark,
      displaySmall: AppStyle.secondaryText16d,
      displayMedium: AppStyle.main18Darkk,
       titleSmall: AppStyle.next14Dark,
       bodySmall: AppStyle.main14textD,
       bodyLarge: AppStyle.main18Light.copyWith(color: AppDarkColors.mainText),
       bodyMedium: AppStyle.main14textD.copyWith(color: AppDarkColors.mainColor),
       displayLarge: AppStyle.medium16White
    ),


    cardColor: AppDarkColors.mainColor,
    canvasColor: AppDarkColors.background,
    hintColor: AppDarkColors.background,
    primaryColor: AppDarkColors.inputs,
    highlightColor: AppDarkColors.stroke,

    bottomSheetTheme: BottomSheetThemeData(
      backgroundColor: AppDarkColors.background,
    ),
      

    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: AppDarkColors.background,
      selectedItemColor: AppDarkColors.mainColor,
      unselectedItemColor: AppDarkColors.disable,
      selectedLabelStyle: AppStyle.regular12Black,
      unselectedLabelStyle: AppStyle.regular12gray,

    ),
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: AppDarkColors.mainColor,
      shape: StadiumBorder(),
    ),


    inputDecorationTheme: InputDecorationThemeData(
      filled: true,
      fillColor: AppDarkColors.inputs,
      hintStyle: AppStyle.regular14White,
      prefixIconColor: AppDarkColors.secondaryText,
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(width: 2, color: AppDarkColors.stroke),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(width: 2, color: AppDarkColors.stroke),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(width: 2, color: Colors.red),
      ),

      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(width: 2, color: Colors.redAccent),
      ),
    ),

    dividerColor: AppDarkColors.stroke,
    dividerTheme: DividerThemeData(indent: 10, endIndent: 10),

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppDarkColors.inputs,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        side: BorderSide(color: AppDarkColors.stroke),
        elevation: 0,
      ),
    ),
   

  );
}
