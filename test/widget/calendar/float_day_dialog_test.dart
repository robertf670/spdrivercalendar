import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:spdrivercalendar/features/calendar/dialogs/float_day_dialog.dart';

void main() {
  testWidgets('float choices fit a 320px phone', (tester) async {
    await tester.binding.setSurfaceSize(const Size(320, 640));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(
      const MaterialApp(home: Scaffold(body: FloatDayDialog())),
    );

    expect(find.text('Float Early'), findsOneWidget);
    expect(find.text('Float Relief'), findsOneWidget);
    expect(find.text('Float Late'), findsOneWidget);
    expect(find.text('Float Night'), findsNothing);
    final dialog = tester.getRect(find.byType(AlertDialog));
    expect(dialog.left, greaterThanOrEqualTo(0));
    expect(dialog.right, lessThanOrEqualTo(320));
    expect(tester.takeException(), isNull);
  });
}
