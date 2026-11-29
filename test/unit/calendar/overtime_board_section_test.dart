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
    expect(overtimeBoardSection('EA Type Training (OT)'), isNull);
  });
}
