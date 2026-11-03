import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:d360captain/theme/dark_theme.dart';
import 'package:d360captain/utils/d360_colors.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  test('dark theme uses black & gold tokens', () {
    expect(dark.primaryColor, D360Colors.goldDark);
    expect(dark.scaffoldBackgroundColor, D360Colors.blackBase);
    expect(dark.cardColor, D360Colors.darkCard);
    expect(dark.hintColor, D360Colors.textSecondaryDark);
    expect(dark.colorScheme.primary, D360Colors.goldDark);
    expect(dark.colorScheme.onPrimary, Colors.black);
    expect(dark.colorScheme.secondary, D360Colors.goldDark);
    expect(dark.brightness, Brightness.dark);
    // primaryColorLight must be legible text (NOT a gold tint)
    expect(dark.primaryColorLight, D360Colors.textPrimaryDark);
  });
}
