import 'package:flutter_test/flutter_test.dart';
import 'package:spdrivercalendar/features/settings/utils/daily_usage_weeks.dart';

void main() {
  test('weeks run Sunday to Saturday', () {
    final weeks = buildDailyUsageWeeks(
      today: DateTime(2026, 11, 28),
      countsByDate: const {},
    );

    expect(weeks.map((week) => week.label), ['This week', 'Last week']);
    expect(weeks.first.days.first.date, DateTime(2026, 11, 22));
    expect(weeks.first.days.last.date, DateTime(2026, 11, 28));
    expect(weeks.last.days.first.date, DateTime(2026, 11, 15));
    expect(weeks.last.days.last.date, DateTime(2026, 11, 21));
  });

  test('marks the busiest day and leaves later days empty', () {
    final weeks = buildDailyUsageWeeks(
      today: DateTime(2026, 11, 25),
      countsByDate: const {
        '2026-11-22': 4,
        '2026-11-23': 9,
        '2026-11-24': 9,
        '2026-11-15': 2,
      },
    );

    final thisWeek = weeks.first;
    expect(thisWeek.days.map((day) => day.count), [4, 9, 9, 0, null, null, null]);
    expect(thisWeek.days[1].isHighest, isTrue);
    expect(thisWeek.days[2].isHighest, isTrue);
    expect(thisWeek.days.first.isHighest, isFalse);
    expect(thisWeek.total, 22);

    expect(weeks.last.days.first.count, 2);
    expect(weeks.last.days.first.isHighest, isTrue);
    expect(weeks.last.days.last.count, 0);
  });

  test('this week date keys run from Sunday through today', () {
    expect(
      thisWeekDateKeys(DateTime(2026, 12, 5)),
      [
        '2026-11-29',
        '2026-11-30',
        '2026-12-01',
        '2026-12-02',
        '2026-12-03',
        '2026-12-04',
        '2026-12-05',
      ],
    );
    expect(
      thisWeekDateKeys(DateTime(2026, 12, 2, 15, 30)),
      [
        '2026-11-29',
        '2026-11-30',
        '2026-12-01',
        '2026-12-02',
      ],
    );
    expect(thisWeekDateKeys(DateTime(2026, 11, 29)), ['2026-11-29']);
  });

  test('splits daily usage into web and android under the totals', () {
    final sections = buildDailyUsageSections(
      today: DateTime(2026, 12, 2),
      countsByDate: {
        '2026-11-29': platformCounts(total: 4, web: null, android: null),
        '2026-11-30': platformCounts(total: 6, web: 2, android: 4),
        '2026-12-01': platformCounts(total: 3, web: 3, android: 0),
      },
    );

    expect(sections.total.first.days.map((day) => day.count), [
      4, 6, 3, 0, null, null, null,
    ]);
    expect(sections.web.first.days.map((day) => day.count), [
      0, 2, 3, 0, null, null, null,
    ]);
    expect(sections.android.first.days.map((day) => day.count), [
      4, 4, 0, 0, null, null, null,
    ]);
    expect(sections.web.first.days[2].isHighest, isTrue);
    expect(sections.android.first.days[0].isHighest, isTrue);
    expect(sections.android.first.days[1].isHighest, isTrue);
    expect(sections.total.first.total, 13);
    expect(sections.web.first.total, 5);
    expect(sections.android.first.total, 8);
  });
}
