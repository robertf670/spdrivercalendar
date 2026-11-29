import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:spdrivercalendar/features/calendar/utils/event_day_order.dart';
import 'package:spdrivercalendar/models/event.dart';

Event _event(String id, String title) {
  return Event(
    id: id,
    title: title,
    startDate: DateTime(2026, 11, 28),
    endDate: DateTime(2026, 11, 28),
    startTime: const TimeOfDay(hour: 5, minute: 0),
    endTime: const TimeOfDay(hour: 12, minute: 0),
  );
}

void main() {
  test('overtime stays immediately after the main shift', () {
    final ordered = orderOvertimeAfterMainShift([
      _event('ot', 'PZ1/09A (OT)'),
      _event('note', 'Note'),
      _event('main', 'PZ1/09'),
      _event('later', 'CPC'),
    ]);

    expect(ordered.map((event) => event.id), ['note', 'main', 'ot', 'later']);
  });

  test('several overtime shifts keep their order after the main shift', () {
    final ordered = orderOvertimeAfterMainShift([
      _event('main', 'PZ4/33'),
      _event('ot-b', 'PZ4/12B (OT)'),
      _event('note', 'Note'),
      _event('ot-a', 'PZ4/12A (OT)'),
    ]);

    expect(
      ordered.map((event) => event.id),
      ['main', 'ot-b', 'ot-a', 'note'],
    );
  });

  test('a day with only overtime is left as stored', () {
    final stored = [
      _event('ot', 'PZ1/09A (OT)'),
      _event('note', 'Note'),
    ];

    expect(orderOvertimeAfterMainShift(stored), stored);
  });
}
