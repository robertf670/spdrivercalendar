import 'package:spdrivercalendar/core/constants/app_constants.dart';
import 'package:spdrivercalendar/core/services/storage_service.dart';
import 'package:spdrivercalendar/features/statistics/utils/statistics_date_range.dart';

/// Years the work-time week list should leave out.
class HiddenWorkTimeYears {
  const HiddenWorkTimeYears._();

  static Future<Set<int>> load() async {
    return decode(await StorageService.getString(AppConstants.hiddenWorkTimeYearsKey));
  }

  static Future<void> save(Set<int> years) async {
    await StorageService.saveString(
      AppConstants.hiddenWorkTimeYearsKey,
      encode(years),
    );
  }

  static Set<int> decode(String? raw) {
    if (raw == null || raw.trim().isEmpty) return {};
    return raw
        .split(',')
        .map((part) => int.tryParse(part.trim()))
        .whereType<int>()
        .toSet();
  }

  static String encode(Set<int> years) {
    final sorted = years.toList()..sort();
    return sorted.join(',');
  }

  static bool same(Set<int> a, Set<int> b) {
    return a.length == b.length && a.containsAll(b);
  }

  /// Years of shifts whose week has started by [today].
  static Set<int> yearsOnOrBefore(Iterable<DateTime> shiftDates, DateTime today) {
    final day = StatisticsDateRange.calendarDay(today);
    final years = <int>{};
    for (final date in shiftDates) {
      final week = StatisticsDateRange.weekContaining(date);
      if (week.start.isAfter(day)) continue;
      years.add(week.year);
    }
    return years;
  }
}
