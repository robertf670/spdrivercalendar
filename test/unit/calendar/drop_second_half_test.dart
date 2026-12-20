import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:spdrivercalendar/features/calendar/utils/drop_second_half.dart';
import 'package:spdrivercalendar/models/event.dart';

Event duty({
  required String title,
  TimeOfDay? breakStart,
  TimeOfDay? breakEnd,
}) {
  return Event(
    id: '1',
    title: title,
    startDate: DateTime(2026, 12, 21),
    startTime: const TimeOfDay(hour: 6, minute: 0),
    endDate: DateTime(2026, 12, 21),
    endTime: const TimeOfDay(hour: 14, minute: 30),
    breakStartTime: breakStart,
    breakEndTime: breakEnd,
    startBreakLocation: 'Garage',
  );
}

void main() {
  test('a full duty finishes at the meal and keeps the first half', () {
    final updated = dropSecondHalf(
      duty(
        title: 'PZ1/14',
        breakStart: const TimeOfDay(hour: 10, minute: 0),
        breakEnd: const TimeOfDay(hour: 10, minute: 40),
      ),
    );

    expect(updated, isNotNull);
    expect(updated!.title, 'PZ1/14A');
    expect(updated.endTime.hour, 10);
    expect(updated.endTime.minute, 0);
    expect(updated.workTime, const Duration(hours: 4));
    expect(updated.breakStartTime, isNull);
    expect(updated.breakEndTime, isNull);
    expect(updated.startBreakLocation, isNull);
  });

  test('a universal is cut the same way', () {
    final updated = dropSecondHalf(
      duty(
        title: '307/01',
        breakStart: const TimeOfDay(hour: 10, minute: 35),
        breakEnd: const TimeOfDay(hour: 14, minute: 35),
      ),
    );

    expect(updated!.title, '307/01A');
    expect(updated.endTime.hour, 10);
    expect(updated.endTime.minute, 35);
  });

  test('a workout or a duty that is already a half is left alone', () {
    expect(
      dropSecondHalf(duty(title: '807/06')),
      isNull,
    );
    expect(
      dropSecondHalf(
        duty(
          title: 'PZ1/14A',
          breakStart: const TimeOfDay(hour: 10, minute: 0),
          breakEnd: const TimeOfDay(hour: 10, minute: 40),
        ),
      ),
      isNull,
    );
  });
}
