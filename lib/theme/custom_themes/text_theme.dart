import 'package:flutter/material.dart';

class AppTextTheme {

  static TextTheme light = TextTheme(
    bodySmall: TextStyle(color: Colors.black, fontSize: 13),
    titleLarge: TextStyle(color: Colors.black, fontSize: 15, fontWeight: FontWeight.bold)
    
  );

  static TextTheme dark = TextTheme(
    bodySmall: TextStyle(color: Colors.white, fontSize: 13),
    titleLarge: TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.bold)
  );

}