import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:d360captain/utils/d360_colors.dart';
import 'package:d360captain/utils/d360_gradients.dart';

void main() {
  test('gold gradient runs brand blue -> blue800', () {
    expect(D360Gradients.gold.colors.first, D360Colors.brandBlue);
    expect(D360Gradients.gold.colors.last, D360Colors.blue800);
    expect(D360Gradients.gold.colors.length, 2);
  });

  test('hero gradient has two stops', () {
    expect(D360Gradients.hero.colors.length, 2);
    expect(D360Gradients.hero.colors.first, const Color(0xFF0052FF));
  });

  test('goldSheen overlay starts with a translucent white highlight', () {
    expect(D360Gradients.goldSheen.colors.first, const Color(0x22FFFFFF));
  });
}
