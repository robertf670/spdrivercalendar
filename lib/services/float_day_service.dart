import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:spdrivercalendar/core/constants/app_constants.dart';
import 'package:spdrivercalendar/features/calendar/utils/float_day.dart';

/// Per-day float marks. The shift band is stored; the duty is not.
class FloatDayService {
  static Map<String, String> _days = {};
  static bool _isLoaded = false;

  static String dateToKey(DateTime date) {
    return DateTime(date.year, date.month, date.day).toIso8601String();
  }

  static Future<void> load() async {
    if (_isLoaded) return;
    try {
      final prefs = await SharedPreferences.getInstance();
      final json = prefs.getString(AppConstants.floatDaysStorageKey);
      if (json != null) {
        final decoded = jsonDecode(json) as Map<String, dynamic>?;
        if (decoded != null) {
          _days = {
            for (final entry in decoded.entries)
              if (FloatShift.label(entry.value as String?) != null)
                entry.key: entry.value as String,
          };
        }
      }
      _isLoaded = true;
    } catch (_) {
      _days = {};
      _isLoaded = true;
    }
  }

  static String? typeForDate(DateTime date) => _days[dateToKey(date)];

  static Future<void> setType(DateTime date, String type) async {
    await load();
    if (FloatShift.label(type) == null) return;
    _days[dateToKey(date)] = type;
    await _persist();
  }

  static Future<void> clear(DateTime date) async {
    await load();
    _days.remove(dateToKey(date));
    await _persist();
  }

  static Future<void> _persist() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(
        AppConstants.floatDaysStorageKey,
        jsonEncode(_days),
      );
    } catch (_) {}
  }

  static void invalidateCache() {
    _isLoaded = false;
    _days = {};
  }
}
