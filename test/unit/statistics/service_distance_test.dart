import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:spdrivercalendar/features/statistics/utils/service_distance.dart';
import 'package:spdrivercalendar/features/statistics/utils/service_distance_stats.dart';
import 'package:spdrivercalendar/models/event.dart';
import 'package:spdrivercalendar/models/universal_board.dart';
import 'package:spdrivercalendar/services/universal_board_service.dart';
import 'package:spdrivercalendar/services/zone_board_service.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(ZoneBoardService.clearCache);

  test('Monday to Friday 13/14 is three full Route 13 trips', () async {
    final board = await ZoneBoardService.getBoardForDuty(
      dutyTitle: '13/14',
      date: DateTime(2026, 12, 21),
    );
    final table = await ServiceDistanceTable.load();

    expect(table.boardTenths(board!.sections), 707);
    expect(formatServiceKm(707), '70.7 km');
    expect(
      table.rows.any(
        (row) =>
            row.route == '13' &&
            row.fromStop == 'Takeda' &&
            row.toStop == 'Mountjoy Square South' &&
            row.tenths == 236 &&
            !row.handover,
      ),
      isTrue,
    );
    expect(
      table.rows.any((row) => row.route == '23' && row.handover && row.tenths == 41),
      isTrue,
    );
  });

  test('Monday to Friday PZ1/44 counts the handover and the rest of the trip', () async {
    final board = await ZoneBoardService.getBoardForDuty(
      dutyTitle: 'PZ1/44',
      date: DateTime(2026, 12, 21),
    );
    final table = await ServiceDistanceTable.load();

    expect(table.boardTenths(board!.sections), 846);
  });

  test('Monday to Friday PZ4/06 counts full trips and both relief points', () async {
    final board = await ZoneBoardService.getBoardForDuty(
      dutyTitle: 'PZ4/06',
      date: DateTime(2026, 12, 21),
    );
    final table = await ServiceDistanceTable.load();

    expect(table.boardTenths(board!.sections), 551);
    expect(
      table.boardTenths(board.sections, onlySection: 'secondHalf'),
      160,
    );
  });

  test('a universal duty counts the new route distances', () async {
    final table = await ServiceDistanceTable.load();
    final mixed = await UniversalBoardService.getBoardByShift('807/12');
    final express = await UniversalBoardService.getBoardByShift('307/04');

    expect(table.legTenths('99', 'Visitor Centre', 'Visitor Centre'), 137);
    expect(table.boardTenths(mixed!.sections, onlySection: 'firstHalf'), 196);
    expect(table.boardTenths(mixed.sections, onlySection: 'secondHalf'), 256);
    expect(table.boardTenths(express!.sections), 683);
  });

  test('a garage run and a special are left out', () async {
    final table = ServiceDistanceTable.parse('''
route,direction_headsign,leg_type,from_stop,to_stop,distance_km
13,Mountjoy Square,full,Takeda,Mountjoy Square South,23.6
13,Grange Castle,full,Mountjoy Square South,Takeda,23.5
''');
    final sections = [
      BoardSection(
        type: 'firstHalf',
        entries: [
          BoardEntry(action: 'Depart Garage', time: '07:04', location: 'Garage'),
          BoardEntry(action: 'Route', time: '07:54', location: 'Grange Castle', route: '13'),
          BoardEntry(action: 'Arrive', time: '10:02', location: 'Mountjoy Square'),
        ],
      ),
      BoardSection(
        type: 'secondHalf',
        entries: [
          BoardEntry(action: 'Route', time: '19:15', location: 'Mountjoy Square', route: '13'),
          BoardEntry(action: 'SPL', time: '20:45', location: 'Grange Castle'),
        ],
      ),
    ];

    expect(table.boardTenths(sections, onlySection: 'firstHalf'), 236);
    expect(table.boardTenths(sections, onlySection: 'secondHalf'), 235);
  });

  test('a spare day adds each assigned duty and a rest day still counts', () async {
    final now = DateTime(2026, 12, 20);
    final full = UniversalBoard(
      shift: '13/14',
      sections: [
        BoardSection(
          type: 'firstHalf',
          entries: [
            BoardEntry(action: 'Route', time: '07:54', location: 'Grange Castle', route: '13'),
            BoardEntry(action: 'Arrive', time: '10:02', location: 'Mountjoy Square'),
          ],
        ),
      ],
    );
    final secondOnly = UniversalBoard(
      shift: 'PZ4/06',
      sections: [
        BoardSection(
          type: 'firstHalf',
          entries: [
            BoardEntry(action: 'Route', time: '05:40', location: 'Charlestown SC', route: '23'),
            BoardEntry(action: 'Arrive', time: '06:30', location: 'Merrion Square'),
          ],
        ),
        BoardSection(
          type: 'secondHalf',
          entries: [
            BoardEntry(action: 'Route', time: '11:40', location: 'Charlestown SC', route: '23'),
            BoardEntry(action: 'Arrive', time: '12:20', location: 'Broadstone'),
          ],
        ),
      ],
    );

    Event event({
      required String id,
      required String title,
      required DateTime date,
      List<AssignedDuty>? duties,
    }) {
      return Event(
        id: id,
        title: title,
        startDate: date,
        startTime: const TimeOfDay(hour: 6, minute: 0),
        endDate: date,
        endTime: const TimeOfDay(hour: 14, minute: 0),
        enhancedAssignedDuties: duties,
      );
    }

    final totals = await ServiceDistanceStats.forCalendar(
      now: now,
      events: {
        DateTime(2026, 12, 21): [
          event(
            id: 'spare',
            title: 'SP0800',
            date: DateTime(2026, 12, 21),
            duties: [
              AssignedDuty(dutyCode: '13/14'),
              AssignedDuty(dutyCode: 'PZ4/06B', isHalfDuty: true, isSecondHalf: true),
            ],
          ),
        ],
        DateTime(2026, 12, 20): [
          event(
            id: 'rest',
            title: '13/14 (OT)',
            date: DateTime(2026, 12, 20),
          ),
        ],
        DateTime(2026, 12, 19): [
          event(
            id: 'off',
            title: 'PZ1/01',
            date: DateTime(2026, 12, 19),
          )..bankHolidayRedundant = true,
        ],
      },
      loadBoard: (code, date) async {
        if (code == '13/14') return full;
        if (code == 'PZ4/06') return secondOnly;
        return null;
      },
    );

    expect(totals['thisWeek'], 236 + 77 + 236);
    expect(totals['lastWeek'], 0);
  });
}
