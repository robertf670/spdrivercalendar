import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:spdrivercalendar/features/statistics/widgets/service_distance_card.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('view rough distances lists a route at 320px', (tester) async {
    await tester.binding.setSurfaceSize(const Size(320, 1200));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: ServiceDistanceCard(
            totals: Future.value(const {'thisWeek': 0}),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('View rough distances'));
    await tester.pumpAndSettle();

    expect(find.text('Rough distances'), findsOneWidget);
    expect(find.textContaining('NTA GTFS'), findsOneWidget);
    expect(find.text('Zone 1'), findsOneWidget);
    expect(find.text('C1'), findsNothing);
    expect(find.text('23'), findsNothing);
    expect(find.text('Takeda → Mountjoy Square South'), findsNothing);
    expect(find.text('37'), findsNothing);

    await tester.tap(find.text('Zone 1'));
    await tester.pumpAndSettle();
    expect(find.text('C1'), findsOneWidget);
    expect(find.text('39A'), findsOneWidget);

    final list = find.descendant(
      of: find.byType(AlertDialog),
      matching: find.byType(Scrollable),
    );
    await tester.scrollUntilVisible(find.text('Route 13'), 80, scrollable: list);
    expect(find.text('Zone 4'), findsOneWidget);
    expect(
      tester.getTopLeft(find.text('Zone 4')).dy,
      lessThan(tester.getTopLeft(find.text('Route 13')).dy),
    );

    final dialogRect = tester.getRect(find.byType(AlertDialog));
    expect(dialogRect.left, greaterThanOrEqualTo(0));
    expect(dialogRect.right, lessThanOrEqualTo(320));
    expect(tester.takeException(), isNull);
  });
}
