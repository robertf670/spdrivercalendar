import 'package:flutter/material.dart';
import 'package:spdrivercalendar/core/constants/app_constants.dart';
import 'package:spdrivercalendar/core/services/storage_service.dart';

/// Stored app bar colours. A null side keeps that theme's own default.
class AppBarColorSelection {
  const AppBarColorSelection({this.light, this.dark});

  final int? light;
  final int? dark;

  bool get usesCustomColor => light != null || dark != null;
}

/// The chosen app bar colours. Light and dark are stored separately.
class AppBarColorChoice {
  AppBarColorChoice._();

  static const Color lightDefault = Color(0xFF1E88E5);
  static const Color darkDefault = Color(0xFF1F1F1F);

  static const List<Color> choices = [
    lightDefault,
    Color(0xFF1565C0),
    Color(0xFF00897B),
    Color(0xFF2E7D32),
    Color(0xFFEF6C00),
    Color(0xFFD32F2F),
    Color(0xFFC2185B),
    Color(0xFF6A1B9A),
    Color(0xFF283593),
    darkDefault,
    Colors.white,
  ];

  static final ValueNotifier<AppBarColorSelection> selected =
      ValueNotifier<AppBarColorSelection>(const AppBarColorSelection());

  static Color resolve({required bool dark, int? stored}) {
    if (stored == null || stored == 0) {
      return dark ? darkDefault : lightDefault;
    }
    return Color(stored);
  }

  static Color foregroundFor(Color background) {
    return background.computeLuminance() > 0.45
        ? const Color(0xFF1C1C1C)
        : Colors.white;
  }

  static Color barColor({required bool dark}) {
    final stored = dark ? selected.value.dark : selected.value.light;
    return resolve(dark: dark, stored: stored);
  }

  static bool get usesCustomColor => selected.value.usesCustomColor;

  static Future<void> load() async {
    final light = await StorageService.getInt(AppConstants.appBarColorKey);
    final dark = await StorageService.getInt(AppConstants.appBarColorDarkKey);
    selected.value = AppBarColorSelection(
      light: light == 0 ? null : light,
      dark: dark == 0 ? null : dark,
    );
  }

  static Future<void> select(Color color, {required bool dark}) async {
    final value = color.toARGB32();
    final current = selected.value;
    selected.value = AppBarColorSelection(
      light: dark ? current.light : value,
      dark: dark ? value : current.dark,
    );
    await StorageService.saveInt(
      dark ? AppConstants.appBarColorDarkKey : AppConstants.appBarColorKey,
      value,
    );
  }

  static Future<void> useDefault({required bool dark}) async {
    final current = selected.value;
    selected.value = AppBarColorSelection(
      light: dark ? current.light : null,
      dark: dark ? null : current.dark,
    );
    await StorageService.remove(
      dark ? AppConstants.appBarColorDarkKey : AppConstants.appBarColorKey,
    );
  }
}
