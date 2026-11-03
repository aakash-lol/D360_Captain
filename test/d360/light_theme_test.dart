import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:d360captain/theme/light_theme.dart';
import 'package:d360captain/utils/d360_colors.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  test('light theme uses cream & gold tokens', () {
    expect(light.primaryColor, D360Colors.goldLight);
    expect(light.scaffoldBackgroundColor, D360Colors.creamBase);
    expect(light.cardColor, Colors.white);
    expect(light.hintColor, D360Colors.textSecondaryLight);
    expect(light.colorScheme.primary, D360Colors.goldLight);
    expect(light.colorScheme.onPrimary, Colors.white);
    expect(light.brightness, Brightness.light);
    // primaryColorLight = legible text (NOT a tint) for Captain AppBar titles
    expect(light.primaryColorLight, D360Colors.textPrimaryLight);
  });
}
