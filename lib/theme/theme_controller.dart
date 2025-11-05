import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class ThemeController extends GetxController {

  final _box = GetStorage();  
  final _key = 'IS_DARK_MODE';
  
  ThemeMode getThemeMode(){
    final isDarkMode = _box.read(_key) ?? false;
    if(isDarkMode) {
      return ThemeMode.dark;
    }else {
      return ThemeMode.light;
    }
  }

  void changeTheme() {
    final isDarkMode = !Get.isDarkMode;
    Get.changeThemeMode(Get.isDarkMode ? ThemeMode.light : ThemeMode.dark);
    _box.write(_key, isDarkMode);
  }

}
