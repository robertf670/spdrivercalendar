/// One day of app opens. [count] is null when the day has not happened yet.
class DailyUsageDay {
  const DailyUsageDay({
    required this.date,
    required this.count,
    required this.isHighest,
  });

  final DateTime date;
  final int? count;
  final bool isHighest;
}

/// Sunday–Saturday usage, matching the roster week.
class DailyUsageWeek {
  const DailyUsageWeek({
    required this.label,
    required this.days,
  });

  final String label;
  final List<DailyUsageDay> days;

  int get total => days.fold(0, (sum, day) => sum + (day.count ?? 0));
}

/// One day's opens, split by where they came from.
class DailyPlatformCounts {
  const DailyPlatformCounts({
    required this.total,
    required this.web,
    required this.android,
  });

  final int total;
  final int web;
  final int android;
}

/// Combined weeks, then the same weeks for the web app and for Android.
class DailyUsageSections {
  const DailyUsageSections({
    required this.total,
    required this.web,
    required this.android,
  });

  final List<DailyUsageWeek> total;
  final List<DailyUsageWeek> web;
  final List<DailyUsageWeek> android;

  static const empty = DailyUsageSections(total: [], web: [], android: []);
}

/// A day saved before platform counts existed is counted as Android.
DailyPlatformCounts platformCounts({
  required int total,
  int? web,
  int? android,
}) {
  if (web == null && android == null) {
    return DailyPlatformCounts(total: total, web: 0, android: total);
  }
  return DailyPlatformCounts(
    total: total,
    web: web ?? 0,
    android: android ?? 0,
  );
}

/// Builds this week and last week from daily totals.
///
/// [countsByDate] keys are `yyyy-MM-dd`. A past day with no entry counts as 0.
/// Days after [today] stay empty.
List<DailyUsageWeek> buildDailyUsageWeeks({
  required DateTime today,
  required Map<String, int> countsByDate,
}) {
  final day = DateTime(today.year, today.month, today.day);
  final thisSunday = _sundayOf(day);
  final lastSunday = thisSunday.subtract(const Duration(days: 7));
  return [
    _week('This week', thisSunday, day, countsByDate),
    _week('Last week', lastSunday, day, countsByDate),
  ];
}

DailyUsageSections buildDailyUsageSections({
  required DateTime today,
  required Map<String, DailyPlatformCounts> countsByDate,
}) {
  Map<String, int> pick(int Function(DailyPlatformCounts counts) read) {
    return {
      for (final entry in countsByDate.entries) entry.key: read(entry.value),
    };
  }

  return DailyUsageSections(
    total: buildDailyUsageWeeks(
      today: today,
      countsByDate: pick((counts) => counts.total),
    ),
    web: buildDailyUsageWeeks(
      today: today,
      countsByDate: pick((counts) => counts.web),
    ),
    android: buildDailyUsageWeeks(
      today: today,
      countsByDate: pick((counts) => counts.android),
    ),
  );
}

DateTime _sundayOf(DateTime date) {
  final daysAfterSunday = date.weekday % 7;
  return DateTime(date.year, date.month, date.day - daysAfterSunday);
}

/// `yyyy-MM-dd` keys from this week's Sunday through [today].
/// Days after [today] are left out.
List<String> thisWeekDateKeys(DateTime today) {
  final day = DateTime(today.year, today.month, today.day);
  final sunday = _sundayOf(day);
  final keys = <String>[];
  for (var date = sunday;
      !date.isAfter(day);
      date = DateTime(date.year, date.month, date.day + 1)) {
    keys.add(_dateKey(date));
  }
  return keys;
}

String _dateKey(DateTime date) {
  final month = date.month.toString().padLeft(2, '0');
  final day = date.day.toString().padLeft(2, '0');
  return '${date.year}-$month-$day';
}

DailyUsageWeek _week(
  String label,
  DateTime sunday,
  DateTime today,
  Map<String, int> countsByDate,
) {
  final counts = <int?>[];
  for (var i = 0; i < 7; i++) {
    final date = sunday.add(Duration(days: i));
    if (date.isAfter(today)) {
      counts.add(null);
    } else {
      counts.add(countsByDate[_dateKey(date)] ?? 0);
    }
  }
  final happened = counts.whereType<int>();
  final highest = happened.isEmpty ? 0 : happened.reduce((a, b) => a > b ? a : b);
  final days = <DailyUsageDay>[];
  for (var i = 0; i < 7; i++) {
    final count = counts[i];
    days.add(
      DailyUsageDay(
        date: sunday.add(Duration(days: i)),
        count: count,
        isHighest: count != null && highest > 0 && count == highest,
      ),
    );
  }
  return DailyUsageWeek(label: label, days: days);
}
