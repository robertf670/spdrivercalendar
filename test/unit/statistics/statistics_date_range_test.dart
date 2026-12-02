import 'package:flutter_test/flutter_test.dart';
import 'package:spdrivercalendar/features/statistics/utils/statistics_date_range.dart';

void main() {
  group('StatisticsDateRange weeks', () {
    test('Thursday 24 Sep 2026 is Sunday 20 to Saturday 26', () {
      final week = StatisticsDateRange.thisWeek(DateTime(2026, 9, 24, 10));
      expect(week.start, DateTime(2026, 9, 20));
      expect(week.end, DateTime(2026, 9, 26));
    });

    test('includes Saturday when the event date is UTC', () {
      final week = StatisticsDateRange.thisWeek(DateTime(2026, 9, 24, 10));
      expect(
        StatisticsDateRange.isOnOrBetween(
          DateTime.utc(2026, 9, 26),
          week.start,
          week.end,
        ),
        isTrue,
      );
    });

    test('last week is the previous Sunday to Saturday', () {
      final week = StatisticsDateRange.lastWeek(DateTime(2026, 9, 24, 10));
      expect(week.start, DateTime(2026, 9, 13));
      expect(week.end, DateTime(2026, 9, 19));
    });

    test('week 1 of 2026 contains 1 January and is labeled Week 1 - 2026', () {
      final weeks = StatisticsDateRange.weeksForYear(2026);
      expect(weeks.first.label, 'Week 1 - 2026');
      expect(weeks.first.start, DateTime(2025, 12, 28));
      expect(weeks.first.end, DateTime(2026, 1, 3));
      expect(weeks.first.rangeLabel, '28 Dec 2025 – 3 Jan 2026');
      expect(weeks, hasLength(52));
      expect(weeks.last.start, DateTime(2026, 12, 20));
      expect(weeks.last.end, DateTime(2026, 12, 26));
    });

    test('a Sunday 1 January starts week 1 on that day', () {
      final weeks = StatisticsDateRange.weeksForYear(2023);
      expect(weeks.first.start, DateTime(2023, 1, 1));
      expect(weeks.first.end, DateTime(2023, 1, 7));
    });

    test('2028 has 53 weeks because 1 January is a Saturday', () {
      expect(StatisticsDateRange.weeksForYear(2028), hasLength(53));
    });

    test('the week of 28 December 2025 belongs to 2026', () {
      final week = StatisticsDateRange.weekContaining(DateTime(2025, 12, 28));
      expect(week.label, 'Week 1 - 2026');
      final same = StatisticsDateRange.weeksForYear(2026).first;
      expect(week, same);
    });

    test('2 December 2026 keeps 2025 and drops weeks that have not started', () {
      final today = DateTime(2026, 12, 2);
      final weeks = StatisticsDateRange.weeksOnOrBefore(today, [2025, 2026]);
      final current = StatisticsDateRange.weekContaining(today);

      expect(weeks.first.year, 2026);
      expect(weeks, contains(current));
      expect(weeks.where((week) => week.year == 2025), StatisticsDateRange.weeksForYear(2025));
      expect(weeks.any((week) => week.start.isAfter(today)), isFalse);
      expect(
        weeks.any((week) => week.start == DateTime(2026, 12, 6)),
        isFalse,
      );
    });

    test('24 September 2026 matches the Sunday to Saturday statistics week', () {
      final week = StatisticsDateRange.weekContaining(DateTime(2026, 9, 24, 10));
      final bounds = StatisticsDateRange.thisWeek(DateTime(2026, 9, 24, 10));
      expect(week.start, bounds.start);
      expect(week.end, bounds.end);
    });
  });

  group('StatisticsDateRange months', () {
    test('this month does not include the 1st of next month', () {
      final month = StatisticsDateRange.thisMonth(DateTime(2026, 9, 24));
      expect(month.start, DateTime(2026, 9, 1));
      expect(month.endExclusive, DateTime(2026, 10, 1));
      expect(
        StatisticsDateRange.isInHalfOpen(
          DateTime(2026, 9, 30),
          month.start,
          month.endExclusive,
        ),
        isTrue,
      );
      expect(
        StatisticsDateRange.isInHalfOpen(
          DateTime(2026, 10, 1),
          month.start,
          month.endExclusive,
        ),
        isFalse,
      );
    });

    test('last month in January is December of the previous year', () {
      final month = StatisticsDateRange.lastMonth(DateTime(2026, 1, 15));
      expect(month.start, DateTime(2025, 12, 1));
      expect(month.endExclusive, DateTime(2026, 1, 1));
    });
  });
}
