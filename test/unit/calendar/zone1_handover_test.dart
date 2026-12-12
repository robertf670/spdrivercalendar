import 'package:flutter_test/flutter_test.dart';
import 'package:spdrivercalendar/services/zone_board_service.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(ZoneBoardService.clearCache);

  test('PZ1/04 Monday hands the 10:05 bus to duty 184', () async {
    final board = await ZoneBoardService.getBoardForDuty(
      dutyTitle: 'PZ1/04',
      date: DateTime(2026, 8, 10),
    );

    expect(board, isNotNull);
    final entries = board!.sections.first.entries;
    final arrive = entries.indexWhere(
      (entry) =>
          entry.action == 'Arrive' &&
          entry.time == '10:05' &&
          entry.location == 'B. Walk',
    );
    final handover = entries.indexWhere(
      (entry) => entry.action == 'Hands over to 184',
    );
    expect(arrive, greaterThanOrEqualTo(0));
    expect(handover, arrive + 1);
  });

  test('PZ1/11 Monday names both handovers', () async {
    final board = await ZoneBoardService.getBoardForDuty(
      dutyTitle: 'PZ1/11',
      date: DateTime(2026, 8, 10),
    );

    final actions = board!.sections
        .expand((section) => section.entries)
        .map((entry) => entry.action);
    expect(actions, contains('Hands over to 170'));
    expect(actions, contains('Hands over to 59'));
  });

  test('Sunday PZ1/41 takes the 14:55 bus from duty 168', () async {
    final board = await ZoneBoardService.getBoardForDuty(
      dutyTitle: 'PZ1/41',
      date: DateTime(2026, 8, 9),
    );

    final first = board!.sections.first.entries;
    expect(first.first.action, 'Takes up from 168');
    expect(first[1].action, 'Route');
    expect(first[1].route, '39A');
    expect(first[1].location, 'B/Walk');
    expect(first[1].time, '14:55');
    expect(board.sections[1].entries[1].action, 'Route');
    expect(board.sections[1].entries[1].route, '39A');
    expect(board.sections[1].entries[1].location, 'B/Walk');
    expect(board.sections[1].entries[1].time, '19:55');
    final arrive = first.indexWhere(
      (entry) =>
          entry.action == 'Arrive' &&
          entry.time == '18:50' &&
          entry.location == 'B/Walk',
    );
    expect(arrive, greaterThanOrEqualTo(0));
    expect(first[arrive + 1].action, 'Hands over to 35');
  });

  test('Saturday PZ1/23 hands the 10:10 bus to duty 15', () async {
    final board = await ZoneBoardService.getBoardForDuty(
      dutyTitle: 'PZ1/23',
      date: DateTime(2026, 8, 8),
    );

    final first = board!.sections.first.entries;
    final arrive = first.indexWhere(
      (entry) =>
          entry.action == 'Arrive' &&
          entry.time == '10:10' &&
          entry.location == 'A/Quay',
    );
    final handover = first.indexWhere(
      (entry) => entry.action == 'Hands over to 15',
    );
    expect(arrive, greaterThanOrEqualTo(0));
    expect(handover, arrive + 1);
  });

  test('Saturday PZ1/10 hands the 08:01 bus to duty 27', () async {
    final board = await ZoneBoardService.getBoardForDuty(
      dutyTitle: 'PZ1/10',
      date: DateTime(2026, 8, 8),
    );

    final first = board!.sections.first.entries;
    final quay = first.indexWhere(
      (entry) =>
          entry.action == 'Arrive' &&
          entry.time == '08:01' &&
          entry.location == 'A/Quay',
    );
    expect(quay, greaterThanOrEqualTo(0));
    expect(first[quay + 1].action, 'Hands over to 27');
    expect(
      board.sections[1].entries.first.action,
      'Takes up from 5',
    );
    expect(
      first.map((entry) => entry.action),
      isNot(contains('Takes up from 5')),
    );
    expect(
      board.sections
          .expand((section) => section.entries)
          .map((entry) => entry.action),
      contains('Hands over to 19'),
    );
  });

  test('Saturday PZ1/08 takes the next bus on the second half', () async {
    final board = await ZoneBoardService.getBoardForDuty(
      dutyTitle: 'PZ1/08',
      date: DateTime(2026, 8, 8),
    );

    expect(
      board!.sections[1].entries.first.action,
      'Takes up from 21',
    );
    expect(
      board.sections.first.entries.map((entry) => entry.action),
      isNot(contains('Takes up from 21')),
    );
  });

  test('Sunday PZ1/57 takes the 16:50 bus from duty 31 at Aston Quay', () async {
    final board = await ZoneBoardService.getBoardForDuty(
      dutyTitle: 'PZ1/57',
      date: DateTime(2026, 8, 9),
    );

    final first = board!.sections.first.entries;
    expect(first[0].action, 'Takes up from 31');
    expect(first[1].action, 'Route');
    expect(first[1].route, '39A');
    expect(first[1].location, 'A/Quay');
    expect(first[1].time, '16:50');
    expect(first[2].action, 'Route');
    expect(first[2].route, '39A');
    expect(first[2].time, '18:15');
    expect(first[2].location, 'Ongar');

    final second = board.sections[1].entries;
    expect(second[0].action, 'Takes up from 56');
    expect(second[1].action, 'Route');
    expect(second[1].route, '39A');
    expect(second[1].location, 'A/Quay');
    expect(second[1].time, '20:15');
    expect(
      first.map((entry) => entry.action),
      isNot(contains('Takes up from 56')),
    );
  });

  test('Monday PZ1/09 second half finishes at Aston Quay', () async {
    final board = await ZoneBoardService.getBoardForDuty(
      dutyTitle: 'PZ1/09',
      date: DateTime(2026, 8, 10),
    );

    final second = board!.sections[1].entries;
    expect(
      second.map((entry) => entry.action).toList(),
      [
        'Takes up from 160',
        'Route',
        'Route',
        'Arrive',
        'Hands over to 21',
        'Finish',
      ],
    );
    expect(second[1].time, '11:00');
    expect(second[1].location, 'B. Walk');
    expect(second[1].route, '39A');
    expect(second[2].time, '11:50');
    expect(second[2].location, 'Belfield');
    expect(second[2].route, '39A');
    expect(second[3].time, '12:30');
    expect(second[3].location, 'A/Quay');
    expect(second.last.time, '12:50');
  });

  test('Sunday PZ1/33 second half takes 39A from 154 at Bachelors Walk', () async {
    final board = await ZoneBoardService.getBoardForDuty(
      dutyTitle: 'PZ1/33',
      date: DateTime(2026, 8, 9),
    );

    final second = board!.sections[1].entries;
    expect(second[0].action, 'Takes up from 154');
    expect(second[1].action, 'Route');
    expect(second[1].route, '39A');
    expect(second[1].location, 'B/Walk');
    expect(second[1].time, '17:05');
  });

  test('Sunday PZ1/4X takes C2 from 11 at Bachelors Walk', () async {
    final board = await ZoneBoardService.getBoardForDuty(
      dutyTitle: 'PZ1/4X',
      date: DateTime(2026, 8, 9),
    );

    final first = board!.sections.first.entries;
    expect(first[0].action, 'Takes up from 11');
    expect(first[1].route, 'C2');
    expect(first[1].location, 'Bachelors Walk');
    expect(first[1].time, '09:13');
  });

  test('Sunday PZ1/91 takes C1 from 45 at Aston Quay', () async {
    final board = await ZoneBoardService.getBoardForDuty(
      dutyTitle: 'PZ1/91',
      date: DateTime(2026, 8, 9),
    );

    final first = board!.sections.first.entries;
    expect(first[0].action, 'Takes up from 45');
    expect(first[1].route, 'C1');
    expect(first[1].location, 'Aston Quay');
    expect(first[1].time, '18:39');
    expect(first[2].location, 'Adamstown Stn');
    expect(first[2].time, '19:48');
  });

  test('Monday PZ1/93 takes up from 163 at Aston Quay', () async {
    final board = await ZoneBoardService.getBoardForDuty(
      dutyTitle: 'PZ1/93',
      date: DateTime(2026, 8, 10),
    );

    final first = board!.sections.first.entries;
    expect(first[0].action, 'Takes up from 163');
    expect(first[1].action, 'A/Quay');
    expect(first[1].time, '18:53');
  });
}
