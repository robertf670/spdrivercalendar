import 'package:flutter_test/flutter_test.dart';
import 'package:spdrivercalendar/services/zone_board_service.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(ZoneBoardService.clearCache);

  test('13/14 Monday takes the second bus from 251 and hands both over', () async {
    final board = await ZoneBoardService.getBoardForDuty(
      dutyTitle: '13/14',
      date: DateTime(2026, 12, 11), // Friday
    );

    expect(board, isNotNull);
    expect(
      board!.sections[0].entries.map((entry) => entry.action).toList(),
      [
        'Report',
        'Depart Garage',
        'Route',
        'Arrive',
        'Break',
        'Hands over to 258',
      ],
    );
    expect(
      board.sections[1].entries.map((entry) => entry.action).toList(),
      [
        'Takes up from 251',
        'Route',
        'Route',
        'Arrive',
        'Hands over to 254',
        'Finish',
      ],
    );
  });

  test('13/14 Saturday and Sunday name the buses from the sheet', () async {
    final saturday = await ZoneBoardService.getBoardForDuty(
      dutyTitle: '13/14',
      date: DateTime(2026, 12, 12),
    );
    expect(
      saturday!.sections[0].entries.map((entry) => entry.action).toList(),
      [
        'Report',
        'Takes up from 252',
        'Route',
        'Route',
        'Arrive',
        'Break',
        'Hands over to 222',
      ],
    );
    expect(
      saturday.sections[1].entries.map((entry) => entry.action).toList(),
      [
        'Takes up from 253',
        'Route',
        'Route',
        'Arrive',
        'Hands over to 222',
        'Finish',
      ],
    );

    final sunday = await ZoneBoardService.getBoardForDuty(
      dutyTitle: '13/14',
      date: DateTime(2026, 12, 13),
    );
    final sundayActions = sunday!.sections
        .expand((section) => section.entries)
        .map((entry) => entry.action)
        .toList();
    expect(sundayActions, contains('Takes up from 251'));
    expect(sundayActions, contains('Hands over to 208'));
    expect(sundayActions, contains('Takes up from 219'));
    expect(sundayActions.where((action) => action.startsWith('Hands over')), [
      'Hands over to 208',
    ]);
  });

  test('Monday 212 and 213 follow the swapped boards', () async {
    final duty212 = await ZoneBoardService.getBoardForDuty(
      dutyTitle: '13/12',
      date: DateTime(2026, 12, 11),
    );
    final actions212 = duty212!.sections
        .expand((section) => section.entries)
        .map((entry) => entry.action)
        .toList();
    expect(actions212, contains('Hands over to 202'));
    expect(actions212, contains('Takes up from 213'));
    expect(actions212, contains('Hands over to 223'));
    expect(actions212, isNot(contains('Takes up from 212')));

    final duty213 = await ZoneBoardService.getBoardForDuty(
      dutyTitle: '13/13',
      date: DateTime(2026, 12, 11),
    );
    final actions213 = duty213!.sections
        .expand((section) => section.entries)
        .map((entry) => entry.action)
        .toList();
    expect(actions213, contains('Hands over to 212'));
    expect(actions213, contains('Takes up from 255'));
    expect(actions213, contains('Hands over to 224'));
  });

  test('Saturday 13/07 takes Mountjoy from 206 and hands it to 218', () async {
    final board = await ZoneBoardService.getBoardForDuty(
      dutyTitle: '13/07',
      date: DateTime(2026, 12, 12),
    );

    final second = board!.sections[1].entries;
    expect(second.first.action, 'Takes up from 206');
    expect(second[1].location, 'Mountjoy Square');
    expect(second[1].time, '11:15');
    expect(second[1].route, '13');
    expect(second.last.action, 'Finish');
    expect(
      second.map((entry) => entry.action),
      contains('Hands over to 218'),
    );
  });
}
