import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:spdrivercalendar/features/calendar/dialogs/marked_in_setup_dialog.dart';
import 'package:spdrivercalendar/features/calendar/utils/marked_in_status.dart';

void main() {
  Future<void> open(
    WidgetTester tester, {
    Size surfaceSize = const Size(320, 800),
  }) async {
    await tester.binding.setSurfaceSize(surfaceSize);
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Builder(
            builder: (context) {
              return TextButton(
                onPressed: () {
                  showDialog<MarkedInSetupResult>(
                    context: context,
                    builder: (_) => const MarkedInSetupDialog(),
                  );
                },
                child: const Text('Open'),
              );
            },
          ),
        ),
      ),
    );
    await tester.tap(find.text('Open'));
    await tester.pumpAndSettle();
  }

  testWidgets('asks spare or marked in on a phone width', (tester) async {
    await open(tester);

    expect(find.text('Are you marked in or spare?'), findsOneWidget);
    expect(find.text('Spare'), findsOneWidget);
    expect(find.text('Marked In'), findsOneWidget);
    expect(find.text('Zone'), findsNothing);
    final dialog = tester.getRect(find.byType(AlertDialog));
    expect(dialog.left, greaterThanOrEqualTo(0));
    expect(dialog.right, lessThanOrEqualTo(320));
    expect(tester.takeException(), isNull);
  });

  testWidgets('spare closes without a zone', (tester) async {
    await open(tester);
    await tester.tap(find.text('Spare'));
    await tester.pumpAndSettle();

    expect(find.text('Are you marked in or spare?'), findsNothing);
  });

  testWidgets('marked in shows the status and zone', (tester) async {
    await open(tester);
    await tester.tap(find.text('Marked In'));
    await tester.pumpAndSettle();

    expect(find.text('Status'), findsOneWidget);
    expect(find.text('Zone'), findsOneWidget);
    expect(find.text(MarkedInStatus.shift), findsWidgets);
    expect(tester.takeException(), isNull);
  });
}
