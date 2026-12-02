import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:spdrivercalendar/features/statistics/utils/statistics_date_range.dart';
import 'package:spdrivercalendar/features/statistics/widgets/work_week_picker.dart';

void main() {
  testWidgets('week picker fits a 320px phone with large text', (tester) async {
    await tester.binding.setSurfaceSize(const Size(320, 640));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    final weeks = StatisticsDateRange.weeksForYear(2026).take(2).toList();
    await tester.pumpWidget(
      MaterialApp(
        home: MediaQuery(
          data: const MediaQueryData(textScaler: TextScaler.linear(2)),
          child: Scaffold(
            body: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: WorkWeekPicker(
                selected: weeks.first,
                totals: Future.value({
                  weeks.first: const Duration(hours: 41, minutes: 22),
                  weeks[1]: Duration.zero,
                }),
                onChanged: (_) {},
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pump();

    expect(find.text('Week 1 - 2026'), findsWidgets);
    expect(find.text('Week 2 - 2026'), findsNothing);
    expect(find.text('28 Dec 2025 – 3 Jan 2026'), findsOneWidget);
    expect(find.text('41h 22m'), findsOneWidget);
    expect(tester.takeException(), isNull);

    await tester.tap(find.byType(DropdownButton<WorkWeek>));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  });

  testWidgets('open week list stays short on a small phone', (tester) async {
    await tester.binding.setSurfaceSize(const Size(320, 560));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    final weeks = StatisticsDateRange.weeksForYear(2026).take(10).toList();
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: WorkWeekPicker(
            selected: weeks.first,
            totals: Future.value({
              for (final week in weeks) week: const Duration(hours: 40),
            }),
            onChanged: (_) {},
          ),
        ),
      ),
    );
    await tester.pump();

    await tester.tap(find.byType(DropdownButton<WorkWeek>));
    await tester.pumpAndSettle();

    final menu = tester.getSize(find.byType(ListView));
    expect(menu.height, lessThanOrEqualTo(240));
    expect(menu.width, lessThanOrEqualTo(320));
    expect(tester.takeException(), isNull);
  });
}
