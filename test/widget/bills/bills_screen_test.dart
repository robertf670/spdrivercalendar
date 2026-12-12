import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:spdrivercalendar/features/bills/screens/bills_screen.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('jump chips, expand a duty, and open its board',
      (tester) async {
    tester.view.physicalSize = const Size(320, 800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      MaterialApp(
        home: BillsScreen(
          now: DateTime(2026, 9, 11),
          initialZone: 'Zone 1',
          initialDayType: 'M-F',
        ),
      ),
    );

    await _pumpUntil(
      tester,
      () => find.text('01–20').evaluate().isNotEmpty,
    );

    expect(find.text('Bills & Boards'), findsOneWidget);
    expect(find.textContaining('send me a message'), findsOneWidget);
    expect(find.widgetWithText(ActionChip, '01–20'), findsOneWidget);
    expect(find.widgetWithText(ActionChip, '61–80'), findsOneWidget);
    expect(tester.takeException(), isNull);

    await tester.ensureVisible(find.widgetWithText(ActionChip, '61–80'));
    await tester.tap(find.widgetWithText(ActionChip, '61–80'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 350));
    expect(find.text('67'), findsOneWidget);

    await tester.tap(find.text('67'));
    await tester.pump();
    expect(find.text('PZ1/67'), findsOneWidget);
    expect(find.text('View board'), findsOneWidget);

    await tester.ensureVisible(find.text('View board'));
    await tester.tap(find.text('View board'));
    await _pumpUntil(
      tester,
      () => find.text('First Half').evaluate().isNotEmpty,
    );
    expect(find.text('See bill'), findsOneWidget);

    await tester.tap(find.text('See bill'));
    await tester.pump();
    expect(find.text('View board'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Zone 2 Sunday Route 13 bill is visible before 10 Oct',
      (tester) async {
    tester.view.physicalSize = const Size(320, 800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      MaterialApp(
        home: BillsScreen(
          now: DateTime(2026, 10, 4),
          initialZone: 'Route 13',
          initialDayType: 'Sun',
        ),
      ),
    );

    await _pumpUntil(
      tester,
      () => find.text('33 duties').evaluate().isNotEmpty,
    );

    expect(find.text('Route 13 coming soon'), findsNothing);
    expect(find.text('33 duties'), findsOneWidget);
    expect(find.widgetWithText(ActionChip, '01–20'), findsOneWidget);

    await tester.tap(find.text('01').first);
    await tester.pump();
    expect(find.text('13/01'), findsOneWidget);
    expect(find.text('View board'), findsOneWidget);

    await tester.ensureVisible(find.text('View board'));
    await tester.tap(find.text('View board'));
    await _pumpUntil(
      tester,
      () => find.text('First Half').evaluate().isNotEmpty,
    );
    expect(find.textContaining('Grange Castle'), findsWidgets);
    expect(find.textContaining('Mountjoy Square'), findsWidgets);
    expect(tester.takeException(), isNull);
  });

  testWidgets('back from a duty or board returns to the list', (tester) async {
    tester.view.physicalSize = const Size(320, 800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      MaterialApp(
        home: BillsScreen(
          now: DateTime(2026, 9, 11),
          initialZone: 'Zone 1',
          initialDayType: 'M-F',
        ),
      ),
    );

    await _pumpUntil(
      tester,
      () => find.text('01–20').evaluate().isNotEmpty,
    );

    await tester.ensureVisible(find.widgetWithText(ActionChip, '61–80'));
    await tester.tap(find.widgetWithText(ActionChip, '61–80'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 350));
    expect(find.text('67'), findsOneWidget);
    await tester.tap(find.text('67'));
    await tester.pump();
    expect(find.text('View board'), findsOneWidget);

    await tester.tap(find.byTooltip('Back'));
    await tester.pump();
    expect(find.text('Bills & Boards'), findsOneWidget);
    expect(find.text('View board'), findsNothing);

    await tester.tap(find.widgetWithText(ActionChip, '61–80'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 350));
    await tester.tap(find.text('67'));
    await tester.pump();
    await tester.ensureVisible(find.text('View board'));
    await tester.tap(find.text('View board'));
    await _pumpUntil(
      tester,
      () => find.text('First Half').evaluate().isNotEmpty,
    );

    await tester.tap(find.byTooltip('Back'));
    await tester.pump();
    expect(find.text('Bills & Boards'), findsOneWidget);
    expect(find.text('Pick a duty'), findsOneWidget);
    expect(find.text('First Half'), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('closing a board returns to the same place in the list',
      (tester) async {
    tester.view.physicalSize = const Size(320, 800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      MaterialApp(
        home: BillsScreen(
          now: DateTime(2026, 9, 11),
          initialZone: 'Zone 1',
          initialDayType: 'M-F',
        ),
      ),
    );

    await _pumpUntil(
      tester,
      () =>
          find.text('Loading duties…').evaluate().isEmpty &&
          find.text('01–20').evaluate().isNotEmpty,
    );
    await tester.tap(find.text('Boards'));
    await tester.pump();
    await _pumpUntil(
      tester,
      () => find.text('45').evaluate().isNotEmpty,
    );

    final list = find.byWidgetPredicate(
      (widget) => widget is Scrollable && widget.axis == Axis.vertical,
    );
    await tester.ensureVisible(find.text('45'));
    await tester.pump();
    final before = tester.state<ScrollableState>(list).position.pixels;
    expect(before, greaterThan(0));

    await tester.tap(find.text('45'));
    await _pumpUntil(
      tester,
      () => find.text('First Half').evaluate().isNotEmpty,
    );

    await tester.tap(find.byTooltip('All boards'));
    await tester.pump();

    final afterAllBoards =
        tester.state<ScrollableState>(list).position.pixels;
    expect(afterAllBoards, closeTo(before, 1));
    expect(tester.getRect(find.text('45')).top, greaterThan(0));
    expect(tester.getRect(find.text('45')).top, lessThan(800));

    await tester.tap(find.text('45'));
    await _pumpUntil(
      tester,
      () => find.text('First Half').evaluate().isNotEmpty,
    );
    await tester.tap(find.byTooltip('Back'));
    await tester.pump();

    final afterBack = tester.state<ScrollableState>(list).position.pixels;
    expect(afterBack, closeTo(before, 1));
    expect(tester.getRect(find.text('45')).top, greaterThan(0));
    expect(tester.getRect(find.text('45')).top, lessThan(800));
    expect(tester.takeException(), isNull);
  });
}

Future<void> _pumpUntil(WidgetTester tester, bool Function() condition) async {
  for (var i = 0; i < 40; i++) {
    await tester.runAsync(() async {
      await Future<void>.delayed(const Duration(milliseconds: 50));
    });
    await tester.pump();
    if (condition()) return;
  }
}
