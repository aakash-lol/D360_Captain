import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:d360captain/utils/d360_colors.dart';

void main() {
  test('D360Colors exposes the core black & gold palette', () {
    expect(D360Colors.goldDark, const Color(0xFFFFD700));
    expect(D360Colors.goldPressed, const Color(0xFFB8960C));
    expect(D360Colors.blackBase, const Color(0xFF0A0A0A));
    expect(D360Colors.darkCard, const Color(0xFF141414));
    expect(D360Colors.goldLight, const Color(0xFFC9960C));
    expect(D360Colors.creamBase, const Color(0xFFFAF8F3));
    expect(D360Colors.textPrimaryDark, const Color(0xFFF5F5F5));
    expect(D360Colors.textSecondaryDark, const Color(0xFF9E9E9E));
  });
}
