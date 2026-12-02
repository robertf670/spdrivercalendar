import 'package:flutter_test/flutter_test.dart';
import 'package:spdrivercalendar/features/statistics/utils/hidden_work_time_years.dart';

void main() {
  test('lists years that have started and skips a future year', () {
    final years = HiddenWorkTimeYears.yearsOnOrBefore(
      [
        DateTime(2025, 11, 12),
        DateTime(2026, 9, 24),
        DateTime(2027, 2, 1),
      ],
      DateTime(2026, 12, 2),
    );

    expect(years, {2025, 2026});
  });

  test('stores hidden years as a sorted list', () {
    expect(HiddenWorkTimeYears.encode({2026, 2025}), '2025,2026');
    expect(HiddenWorkTimeYears.decode('2025, 2026'), {2025, 2026});
    expect(HiddenWorkTimeYears.decode(null), isEmpty);
    expect(
      HiddenWorkTimeYears.same(
        HiddenWorkTimeYears.decode('2025'),
        {2025},
      ),
      isTrue,
    );
  });
}
