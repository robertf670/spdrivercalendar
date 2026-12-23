import 'package:flutter_test/flutter_test.dart';
import 'package:spdrivercalendar/features/calendar/utils/overtime_board_section.dart';

void main() {
  test('second-half overtime opens on the second half', () {
    expect(overtimeBoardSection('13/7XB (OT)'), 'secondHalf');
    expect(overtimeBoardSection('PZ1/01B (OT)'), 'secondHalf');
  });

  test('first-half overtime opens on the first half', () {
    expect(overtimeBoardSection('13/7XA (OT)'), 'firstHalf');
  });

  test('a full duty does not jump', () {
    expect(overtimeBoardSection('13/7X'), isNull);
    expect(overtimeBoardSection('PZ1/2X'), isNull);
    expect(overtimeBoardSection('EA Type Training (OT)'), isNull);
  });

  test('a half duty opens on that half', () {
    expect(overtimeBoardSection('PZ1/14A'), 'firstHalf');
    expect(overtimeBoardSection('13/06B'), 'secondHalf');
    expect(overtimeBoardSection('307/01A'), 'firstHalf');
    expect(overtimeBoardSection('807/06B (OT)'), 'secondHalf');
    expect(overtimeBoardSection('307/01'), isNull);
  });

  test('a half duty takes one bus', () {
    expect(titleUsesSingleBus('PZ1/14A'), isTrue);
    expect(titleUsesSingleBus('13/06B'), isTrue);
    expect(titleUsesSingleBus('307/01A'), isTrue);
    expect(titleUsesSingleBus('PZ1/14A (OT)'), isTrue);
    expect(titleUsesSingleBus('PZ1/14'), isFalse);
    expect(titleUsesSingleBus('PZ1/2X'), isFalse);
  });
}
