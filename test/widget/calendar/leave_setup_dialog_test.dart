import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:spdrivercalendar/features/calendar/dialogs/annual_leave_setup_dialog.dart';
import 'package:spdrivercalendar/features/calendar/dialogs/days_in_lieu_setup_dialog.dart';

void main() {
  Future<void> open(WidgetTester tester, Widget dialog) async {
    await tester.binding.setSurfaceSize(const Size(320, 640));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(
      MaterialApp(
        home: Builder(
          builder: (context) {
            return TextButton(
              onPressed: () {
                showDialog<void>(
                  context: context,
                  builder: (_) => dialog,
                );
              },
              child: const Text('Open'),
            );
          },
        ),
      ),
    );
    await tester.tap(find.text('Open'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
  }

  testWidgets('annual leave actions fit a 320px phone', (tester) async {
    await open(tester, const AnnualLeaveSetupDialog());

    expect(find.text('Skip (Set to 0)'), findsOneWidget);
    expect(find.text('Save'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('days in lieu actions fit a 320px phone', (tester) async {
    await open(tester, const DaysInLieuSetupDialog());

    expect(find.text('Skip (Set to 0)'), findsOneWidget);
    expect(find.text('Save'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
