/// Calendar-day ranges for Statistics. Compare year/month/day only so UTC
/// event dates and local week bounds do not drop Saturday or include the
/// first day of the next month.
class StatisticsDateRange {
  const StatisticsDateRange._();

  static DateTime calendarDay(DateTime date) =>
      DateTime(date.year, date.month, date.day);

  static bool sameCalendarDay(DateTime a, DateTime b) {
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }

  /// Sunday–Saturday week containing [now].
  static ({DateTime start, DateTime end}) thisWeek(DateTime now) {
    final today = calendarDay(now);
    final start = today.subtract(Duration(days: now.weekday % 7));
    return (start: start, end: start.add(const Duration(days: 6)));
  }

  static ({DateTime start, DateTime end}) lastWeek(DateTime now) {
    final current = thisWeek(now);
    final end = current.start.subtract(const Duration(days: 1));
    return (start: end.subtract(const Duration(days: 6)), end: end);
  }

  /// Sunday–Saturday weeks for [year]. Week 1 contains 1 January.
  /// A week that contains 1 January of the next year belongs to that year.
  static List<WorkWeek> weeksForYear(int year) {
    final jan1 = DateTime(year, 1, 1);
    var sunday = _addDays(jan1, -(jan1.weekday % 7));
    final nextJan1 = DateTime(year + 1, 1, 1);
    final weeks = <WorkWeek>[];
    var number = 1;
    while (sunday.isBefore(nextJan1)) {
      final saturday = _addDays(sunday, 6);
      if (!nextJan1.isBefore(sunday) && !nextJan1.isAfter(saturday)) break;
      weeks.add(WorkWeek(
        number: number,
        year: year,
        start: sunday,
        end: saturday,
      ));
      number++;
      sunday = _addDays(sunday, 7);
    }
    return weeks;
  }

  /// Calendar-day addition. A raw [Duration] shifts an hour across daylight saving.
  static DateTime _addDays(DateTime date, int days) {
    final day = calendarDay(date);
    return DateTime(day.year, day.month, day.day + days);
  }

  /// Weeks in [years] whose Sunday is today or earlier. Later weeks are omitted.
  /// Years are listed newest first, and weeks within a year start at Week 1.
  static List<WorkWeek> weeksOnOrBefore(DateTime today, Iterable<int> years) {
    final day = calendarDay(today);
    final sorted = years.toSet().toList()..sort((a, b) => b.compareTo(a));
    return [
      for (final year in sorted)
        for (final week in weeksForYear(year))
          if (!week.start.isAfter(day)) week,
    ];
  }

  static WorkWeek weekContaining(DateTime date) {
    final day = calendarDay(date);
    final sunday = _addDays(day, -(day.weekday % 7));
    final saturday = _addDays(sunday, 6);
    final year = sunday.year == saturday.year ? sunday.year : saturday.year;
    return weeksForYear(year).firstWhere(
      (week) => !day.isBefore(week.start) && !day.isAfter(week.end),
    );
  }

  /// First of this month through first of next month (exclusive).
  static ({DateTime start, DateTime endExclusive}) thisMonth(DateTime now) {
    final start = DateTime(now.year, now.month, 1);
    return (start: start, endExclusive: DateTime(now.year, now.month + 1, 1));
  }

  static ({DateTime start, DateTime endExclusive}) lastMonth(DateTime now) {
    final current = thisMonth(now);
    return (
      start: DateTime(current.start.year, current.start.month - 1, 1),
      endExclusive: current.start,
    );
  }

  static bool isOnOrBetween(
    DateTime date,
    DateTime start,
    DateTime endInclusive,
  ) {
    final day = calendarDay(date);
    final from = calendarDay(start);
    final to = calendarDay(endInclusive);
    return !day.isBefore(from) && !day.isAfter(to);
  }

  static bool isInHalfOpen(
    DateTime date,
    DateTime start,
    DateTime endExclusive,
  ) {
    final day = calendarDay(date);
    final from = calendarDay(start);
    final until = calendarDay(endExclusive);
    return !day.isBefore(from) && day.isBefore(until);
  }
}

/// One Sunday–Saturday week, labeled for the year that owns 1 January in it.
class WorkWeek {
  const WorkWeek({
    required this.number,
    required this.year,
    required this.start,
    required this.end,
  });

  final int number;
  final int year;
  final DateTime start;
  final DateTime end;

  String get label => 'Week $number - $year';

  String get rangeLabel {
    final showYear = start.year != end.year;
    return '${_day(start, year: showYear)} – ${_day(end, year: showYear)}';
  }

  static const _months = [
    'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
    'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
  ];

  static String _day(DateTime date, {required bool year}) {
    final text = '${date.day} ${_months[date.month - 1]}';
    return year ? '$text ${date.year}' : text;
  }

  @override
  bool operator ==(Object other) {
    return other is WorkWeek &&
        other.number == number &&
        other.year == year &&
        other.start == start &&
        other.end == end;
  }

  @override
  int get hashCode => Object.hash(number, year, start, end);
}
