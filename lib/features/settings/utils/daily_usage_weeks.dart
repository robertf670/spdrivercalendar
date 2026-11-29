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

DateTime _sundayOf(DateTime date) {
  final daysAfterSunday = date.weekday % 7;
  return date.subtract(Duration(days: daysAfterSunday));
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
