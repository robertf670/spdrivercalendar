import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:spdrivercalendar/features/calendar/widgets/universal_board_timeline.dart';
import 'package:spdrivercalendar/models/universal_board.dart';
import 'package:spdrivercalendar/services/timetable_lookup.dart';

void main() {
  testWidgets('a departure time opens the timetable and an arrival does not', (tester) async {
    await tester.binding.setSurfaceSize(const Size(320, 640));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    String? openedRoute;
    String? openedTime;
    String? openedPlace;
    final board = UniversalBoard(
      shift: '13/14',
      duty: '214',
      sections: [
        BoardSection(
          type: 'firstHalf',
          entries: [
            BoardEntry(action: 'Report', time: '06:56'),
            BoardEntry(
              action: 'Route',
              time: '07:54',
              location: 'Grange Castle',
              route: '13',
            ),
            BoardEntry(
              action: 'Arrive',
              time: '10:02',
              location: 'Mountjoy Square',
            ),
          ],
        ),
      ],
    );

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: UniversalBoardTimeline(
            board: board,
            serviceDate: DateTime(2026, 12, 11),
            onOpenTimetable: ({
              required String route,
              required String leaveTime,
              required DateTime date,
              String? fromPlace,
            }) async {
              openedRoute = route;
              openedTime = leaveTime;
              openedPlace = fromPlace;
              return TimetableOpenResult.opened;
            },
          ),
        ),
      ),
    );

    expect(find.widgetWithText(InkWell, '07:54'), findsOneWidget);
    expect(find.widgetWithText(InkWell, '10:02'), findsNothing);
    expect(find.widgetWithText(InkWell, '06:56'), findsNothing);

    await tester.tap(find.text('07:54'));
    await tester.pump();

    expect(openedRoute, '13');
    expect(openedTime, '07:54');
    expect(openedPlace, 'Grange Castle');
    expect(tester.takeException(), isNull);
  });

  testWidgets('tapping a take-up number opens that duty', (tester) async {
    await tester.binding.setSurfaceSize(const Size(320, 640));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    String? opened;
    final board = UniversalBoard(
      shift: 'PZ1/08',
      duty: '8',
      sections: [
        BoardSection(
          type: 'secondHalf',
          entries: [
            BoardEntry(action: 'Takes up from 152'),
          ],
        ),
      ],
    );

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: UniversalBoardTimeline(
            board: board,
            onOpenLinkedDuty: (shift) => opened = shift,
          ),
        ),
      ),
    );

    await tester.tap(find.text('Takes up from 152'));
    await tester.pump();

    expect(opened, 'PZ1/2X');
  });
}
