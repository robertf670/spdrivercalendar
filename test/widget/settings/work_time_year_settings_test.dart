import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:spdrivercalendar/features/settings/widgets/work_time_year_settings.dart';

void main() {
  testWidgets('year switches fit a 320px phone', (tester) async {
    await tester.binding.setSurfaceSize(const Size(320, 640));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(
      MaterialApp(
        home: MediaQuery(
          data: const MediaQueryData(textScaler: TextScaler.linear(1.4)),
          child: Scaffold(
            body: WorkTimeYearSettings(
              years: const {2025, 2026},
              hiddenYears: const {2025},
              onYearShown: (_) {},
            ),
          ),
        ),
      ),
    );

    expect(find.text('Work Time Statistics'), findsOneWidget);
    expect(find.text('Show 2026'), findsOneWidget);
    expect(find.text('Show 2025'), findsOneWidget);
    final switches = tester.widgetList<Switch>(find.byType(Switch)).toList();
    expect(switches[0].value, isTrue);
    expect(switches[1].value, isFalse);
    expect(tester.takeException(), isNull);
  });

  testWidgets('year switches fit the settings inset with large text', (tester) async {
    await tester.binding.setSurfaceSize(const Size(320, 640));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(
      const MaterialApp(
        home: MediaQuery(
          data: MediaQueryData(textScaler: TextScaler.linear(2)),
          child: Scaffold(
            body: Padding(
              padding: EdgeInsets.symmetric(horizontal: 40),
              child: WorkTimeYearSettings(
                years: {2025, 2026},
                hiddenYears: {2025},
                onYearShown: _noop,
              ),
            ),
          ),
        ),
      ),
    );

    expect(find.text('Show 2025'), findsOneWidget);
    expect(tester.getSize(find.byType(Switch).first).height, greaterThanOrEqualTo(48));
    expect(tester.takeException(), isNull);
  });
}

void _noop(({int year, bool shown}) _) {}
