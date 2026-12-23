import 'package:flutter_test/flutter_test.dart';
import 'package:spdrivercalendar/features/calendar/services/route_service.dart';
import 'package:spdrivercalendar/features/calendar/utils/half_duty_card.dart';
import 'package:spdrivercalendar/features/calendar/utils/overtime_board_section.dart';

void main() {
  test('a half title reads the full duty bill', () {
    expect(dutyBillCode('PZ1/14A'), 'PZ1/14');
    expect(dutyBillCode('13/06B'), '13/06');
    expect(dutyBillCode('307/01A'), '307/01');
    expect(dutyBillCode('PZ1/14A (OT)'), 'PZ1/14');
    expect(dutyBillCode('PZ1/2X'), 'PZ1/2X');
    expect(dutyBillCode('PZ1/14'), 'PZ1/14');
  });

  test('a first half ends at the meal', () {
    final card = halfDutyCardDetails(
      halfSection: 'firstHalf',
      depart: '05:10',
      finish: '14:20',
      report: '04:50',
      signOff: '14:40',
      breakStart: '10:00',
      breakEnd: '10:40',
      startLocation: 'Garage',
      finishLocation: 'Garage',
      breakStartLocation: 'Mountjoy Square',
      breakFinishLocation: 'Mountjoy Square',
      savedWork: const Duration(hours: 5, minutes: 10),
    );
    expect(card.depart, '05:10');
    expect(card.finish, '10:00');
    expect(card.report, '04:50');
    expect(card.signOff, '10:00');
    expect(card.startLocation, 'Garage');
    expect(card.finishLocation, 'Mountjoy Square');
    expect(card.workTime, '5h 10m');
  });

  test('a second half starts after the meal', () {
    final card = halfDutyCardDetails(
      halfSection: 'secondHalf',
      depart: '05:10',
      finish: '14:20',
      report: '04:50',
      signOff: '14:40',
      breakStart: '10:00',
      breakEnd: '10:40',
      startLocation: 'Garage',
      finishLocation: 'Garage',
      breakStartLocation: 'Mountjoy Square',
      breakFinishLocation: 'Mountjoy Square',
      savedWork: const Duration(hours: 4),
    );
    expect(card.depart, '10:40');
    expect(card.finish, '14:20');
    expect(card.report, '10:40');
    expect(card.signOff, '14:40');
    expect(card.startLocation, 'Mountjoy Square');
    expect(card.finishLocation, 'Garage');
    expect(card.workTime, '4h 0m');
  });

  test('a half card shows that half of the route', () {
    final routes = RouteInfo(
      firstRoute: '39A',
      secondRoute: 'C1',
      isWorkout: false,
    );
    expect(routes.formatForHalf('firstHalf'), '39A');
    expect(routes.formatForHalf('secondHalf'), 'C1');
    expect(
      RouteInfo(isWorkout: false, fixedDisplayLabel: '23/24')
          .formatForHalf('firstHalf'),
      '23/24',
    );
  });
}
