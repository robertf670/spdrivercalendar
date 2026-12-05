import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:spdrivercalendar/theme/app_bar_color.dart';

void main() {
  test('keeps a separate default for light and dark', () {
    expect(AppBarColorChoice.lightDefault, const Color(0xFF1E88E5));
    expect(AppBarColorChoice.darkDefault, const Color(0xFF1F1F1F));
    expect(
      AppBarColorChoice.resolve(dark: false, stored: null),
      AppBarColorChoice.lightDefault,
    );
    expect(
      AppBarColorChoice.resolve(dark: true, stored: null),
      AppBarColorChoice.darkDefault,
    );
    expect(AppBarColorChoice.resolve(dark: true, stored: 0), AppBarColorChoice.darkDefault);
  });

  test('a light colour does not change the dark bar', () {
    const orange = Color(0xFFEF6C00);

    expect(
      AppBarColorChoice.resolve(dark: false, stored: orange.toARGB32()),
      orange,
    );
    expect(
      AppBarColorChoice.resolve(dark: true, stored: null),
      AppBarColorChoice.darkDefault,
    );
  });

  test('picks readable text for the bar colour', () {
    expect(
      AppBarColorChoice.foregroundFor(AppBarColorChoice.lightDefault),
      Colors.white,
    );
    expect(AppBarColorChoice.foregroundFor(Colors.white), const Color(0xFF1C1C1C));
  });
}
