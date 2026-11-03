import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:d360captain/theme/custom_theme_colors.dart';
import 'package:d360captain/utils/d360_colors.dart';

void main() {
  test('dark custom colours use new semantic palette', () {
    final c = CustomThemeColors.dark();
    expect(c.error, D360Colors.error);
    expect(c.success, D360Colors.success);
    expect(c.warning, D360Colors.warning);
    expect(c.info, D360Colors.info);
  });

  test('ongoing status text colour is gold', () {
    final c = CustomThemeColors.dark();
    expect(c.buttonTextColorMap['ongoing'], D360Colors.goldDark);
  });

  test('light custom colours use new semantic palette', () {
    final c = CustomThemeColors.light();
    expect(c.error, D360Colors.error);
    expect(c.success, D360Colors.success);
    expect(c.buttonTextColorMap['ongoing'], D360Colors.goldDark);
  });
}
