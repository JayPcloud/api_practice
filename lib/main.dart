import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'screens/home_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Flutter Demo',
      themeMode: ThemeMode.light,
      theme: ThemeData(
          scaffoldBackgroundColor: Colors.white,
          appBarTheme: AppBarTheme(
            backgroundColor: Colors.blue
          ),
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
              onSurface: Colors.black),
          textTheme: TextTheme(
              bodySmall: TextStyle(color: Colors.black, fontSize: 13))),
      darkTheme: ThemeData(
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
              onSurface: Colors.black),
          textTheme: TextTheme(
              bodySmall: TextStyle(color: Colors.white, fontSize: 13),
              
              )),
      debugShowCheckedModeBanner: false,
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}
