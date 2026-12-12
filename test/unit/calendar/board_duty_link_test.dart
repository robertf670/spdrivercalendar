import 'package:flutter_test/flutter_test.dart';
import 'package:spdrivercalendar/features/calendar/utils/board_duty_link.dart';

void main() {
  test('a Zone 1 take-up number is that duty board', () {
    expect(handoverDutyNumber('Takes up from 152'), 152);
    expect(shiftForDutyNumber('PZ1/08', 152), 'PZ1/2X');
    expect(shiftForDutyNumber('PZ1/44', 5), 'PZ1/05');
    expect(shiftForDutyNumber('PZ1/09', 168), 'PZ1/18X');
    expect(shiftForDutyNumber('PZ1/91', 100), 'PZ1/100');
  });

  test('Zone 4 and Route 13 numbers keep their hundreds', () {
    expect(handoverDutyNumber('Hands over to 403'), 403);
    expect(shiftForDutyNumber('PZ4/06', 452), 'PZ4/2X');
    expect(shiftForDutyNumber('PZ4/20', 406), 'PZ4/06');
    expect(shiftForDutyNumber('PZ4/06', 471), 'PZ4/1N');
    expect(shiftForDutyNumber('13/07', 251), '13/1X');
    expect(shiftForDutyNumber('13/14', 206), '13/06');
  });

  test('a trip row is not a duty link', () {
    expect(handoverDutyNumber('Route'), isNull);
    expect(handoverDutyNumber('Takes up at 16:50'), isNull);
  });
}
