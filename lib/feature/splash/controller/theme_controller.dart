import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:d360captain/utils/app_constants.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeController extends GetxController {
  final SharedPreferences sharedPreferences;
  ThemeController({required this.sharedPreferences}) {
    _loadCurrentTheme();
  }

  // Default true so dark mode is active immediately — even before
  // SharedPreferences resolves on the very first frame of a hot restart.
  bool _darkTheme = true;
  bool get darkTheme => _darkTheme;

  void toggleTheme() {
    _darkTheme = !_darkTheme;
    sharedPreferences.setBool(AppConstants.theme, _darkTheme);
    Get.changeThemeMode(_darkTheme ? ThemeMode.dark : ThemeMode.light);
    update();
  }

  void _loadCurrentTheme() {
    _darkTheme = sharedPreferences.getBool(AppConstants.theme) ?? true;
    Get.changeThemeMode(_darkTheme ? ThemeMode.dark : ThemeMode.light);
    update();
  }
}
