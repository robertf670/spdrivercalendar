import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:spdrivercalendar/features/calendar/dialogs/universal_board_dialog.dart';
import 'package:spdrivercalendar/models/universal_board.dart';

void main() {
  testWidgets('fits 320px and shows board sections', (tester) async {
    await tester.binding.setSurfaceSize(const Size(320, 800));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    final board = UniversalBoard(
      shift: 'PZ1/01',
      duty: '01',
      sections: [
        BoardSection(
          type: 'firstHalf',
          entries: [
            BoardEntry(
              action: 'Sign On',
              time: '05:30',
              location: 'Depot',
            ),
            BoardEntry(
              action: 'Route',
              time: '05:45',
              location: 'City',
              route: '13',
              notes: 'via Quay',
            ),
          ],
        ),
        BoardSection(
          type: 'secondHalf',
          entries: [
            BoardEntry(
              action: 'Sign Off',
              time: '13:00',
              location: 'Depot',
            ),
          ],
        ),
      ],
    );

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: UniversalBoardDialog(board: board),
        ),
      ),
    );

    await tester.pumpAndSettle();

    final dialogRect = tester.getRect(find.byType(Dialog));
    expect(dialogRect.left, greaterThanOrEqualTo(0));
    expect(dialogRect.right, lessThanOrEqualTo(320));
    expect(find.text('Board PZ1/01'), findsOneWidget);
    expect(find.byTooltip('Share board'), findsOneWidget);
    expect(find.text('Duty 01'), findsOneWidget);
    expect(find.text('First Half'), findsOneWidget);
    expect(find.text('Second Half'), findsOneWidget);
    expect(find.text('Sign On'), findsOneWidget);
    expect(find.text('From City'), findsOneWidget);
    expect(find.text('via Quay'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('handover lines fit a phone with large text', (tester) async {
    await tester.binding.setSurfaceSize(const Size(320, 800));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    final board = UniversalBoard(
      shift: '13/14',
      duty: '214',
      sections: [
        BoardSection(
          type: 'firstHalf',
          entries: [
            BoardEntry(action: 'Break', time: '10:07', location: 'Mountjoy Square'),
            BoardEntry(action: 'Hands over to 258'),
          ],
        ),
        BoardSection(
          type: 'secondHalf',
          entries: [
            BoardEntry(action: 'Takes up from 251'),
            BoardEntry(
              action: 'Route',
              time: '11:06',
              location: 'Mountjoy Square',
              route: '13',
            ),
          ],
        ),
      ],
    );

    await tester.pumpWidget(
      MediaQuery(
        data: const MediaQueryData(
          size: Size(320, 800),
          textScaler: TextScaler.linear(2),
        ),
        child: MaterialApp(
          home: Scaffold(
            body: UniversalBoardDialog(board: board),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    final dialogRect = tester.getRect(find.byType(Dialog));
    expect(dialogRect.left, greaterThanOrEqualTo(0));
    expect(dialogRect.right, lessThanOrEqualTo(320));
    for (final label in ['Hands over to 258', 'Takes up from 251', '11:06']) {
      expect(find.text(label), findsOneWidget);
      final paragraph = tester.renderObject<RenderParagraph>(find.text(label));
      expect(paragraph.didExceedMaxLines, isFalse, reason: label);
    }
    expect(tester.takeException(), isNull);
  });

  testWidgets('large text does not overflow the board', (tester) async {
    await tester.binding.setSurfaceSize(const Size(320, 800));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    final board = UniversalBoard(
      shift: 'PZ1/29X',
      sections: [
        BoardSection(
          type: 'secondHalf',
          entries: [
            BoardEntry(
              action: 'Route',
              time: '17:21',
              location: 'Ringsend',
              route: 'C1',
            ),
          ],
        ),
      ],
    );

    await tester.pumpWidget(
      MediaQuery(
        data: const MediaQueryData(
          size: Size(320, 800),
          textScaler: TextScaler.linear(2),
        ),
        child: MaterialApp(
          home: Scaffold(
            body: UniversalBoardDialog(board: board),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('17:21'), findsOneWidget);
    expect(find.text('C1'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('overtime second half opens on that section', (tester) async {
    await tester.binding.setSurfaceSize(const Size(320, 640));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    final board = UniversalBoard(
      shift: '13/7X',
      duty: '257',
      sections: [
        BoardSection(
          type: 'firstHalf',
          entries: [
            for (var i = 0; i < 16; i++)
              BoardEntry(
                action: 'Route',
                time: '08:${i.toString().padLeft(2, '0')}',
                location: 'Mountjoy Square',
                route: '13',
              ),
          ],
        ),
        BoardSection(
          type: 'secondHalf',
          entries: [
            BoardEntry(
              action: 'Takes up',
              time: '14:06',
              location: 'Mountjoy Square',
            ),
          ],
        ),
      ],
    );

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: UniversalBoardDialog(
            board: board,
            focusSection: 'secondHalf',
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    final viewport = tester.getRect(find.byType(SingleChildScrollView));
    final secondHalf = tester.getRect(find.text('Second Half'));
    final position = tester.state<ScrollableState>(find.byType(Scrollable)).position;
    expect(position.pixels, greaterThan(0));
    expect(secondHalf.top, greaterThanOrEqualTo(viewport.top));
    expect(secondHalf.bottom, lessThanOrEqualTo(viewport.bottom));
    expect(tester.takeException(), isNull);
  });
}
