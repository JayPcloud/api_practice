import 'package:flutter/material.dart';
import 'package:theme_practice/theme/custom_themes/text_theme.dart';

class AppTheme {
  static ThemeData lightMode = ThemeData(
    scaffoldBackgroundColor: Colors.white,
    appBarTheme: AppBarTheme(backgroundColor: Colors.blue),
    primaryColor: Colors.blue,
    bottomNavigationBarTheme: BottomNavigationBarThemeData(),
    colorScheme: ColorScheme(
      brightness: Brightness.light,
      primary: Colors.blue,
      onPrimary: Colors.white,
      secondary: Colors.blueGrey,
      onSecondary: Colors.white,
      error: Colors.red,
      onError: Colors.white,
      surface: Colors.grey,
      onSurface: Colors.black,
    ),
    textTheme: AppTextTheme.light,
  );

  static ThemeData darkMode = ThemeData(
    scaffoldBackgroundColor: Colors.black12,
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.grey,
    ),
    primaryColor: Colors.blue,
    bottomNavigationBarTheme: BottomNavigationBarThemeData(),
    colorScheme: ColorScheme(
      brightness: Brightness.dark,
      primary: Colors.blue,
      onPrimary: Colors.white,
      secondary: Colors.blueGrey,
      onSecondary: Colors.white,
      error: Colors.red,
      onError: Colors.white,
      surface: Colors.grey,
      onSurface: Colors.black,
    ),
    textTheme: AppTextTheme.dark,
  );
}
