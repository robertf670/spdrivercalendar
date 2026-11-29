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
}
