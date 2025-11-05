import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:theme_practice/theme/theme_controller.dart';
import 'package:theme_practice/theme/theme_data.dart';
import 'screens/home_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await GetStorage.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Get.put(ThemeController());

    return GetMaterialApp(
      title: 'Flutter Demo',
      themeMode: theme.getThemeMode(),
      theme: AppTheme.lightMode,
      darkTheme: AppTheme.darkMode,
      debugShowCheckedModeBanner: false,
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}
