import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:d360captain/utils/d360_colors.dart';

/// Returns the correct [SystemUiOverlayStyle] for dark or light mode.
class D360SystemChrome {
  D360SystemChrome._();

  static SystemUiOverlayStyle style(bool isDark) {
    if (isDark) {
      return const SystemUiOverlayStyle(
        statusBarColor: Color(0x00000000), // transparent
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.dark, // iOS
        systemNavigationBarColor: D360Colors.blackBase,
        systemNavigationBarIconBrightness: Brightness.light,
      );
    } else {
      return const SystemUiOverlayStyle(
        statusBarColor: Color(0x00000000), // transparent
        statusBarIconBrightness: Brightness.dark,
        statusBarBrightness: Brightness.light, // iOS
        systemNavigationBarColor: D360Colors.creamBase,
        systemNavigationBarIconBrightness: Brightness.dark,
      );
    }
  }
}

