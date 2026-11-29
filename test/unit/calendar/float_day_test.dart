import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:spdrivercalendar/features/calendar/utils/calendar_day_display_text.dart';
import 'package:spdrivercalendar/features/calendar/utils/float_day.dart';
import 'package:spdrivercalendar/models/event.dart';
import 'package:flutter/material.dart';
import 'package:spdrivercalendar/services/float_day_service.dart';

void main() {
  test('float is offered only when Christmas service is not the normal one', () {
    expect(
      canOfferFloatDay(DateTime(2026, 12, 23), isBankHoliday: false),
      isFalse,
    );
    // Thursday running Saturday service.
    expect(
      canOfferFloatDay(DateTime(2026, 12, 24), isBankHoliday: false),
      isTrue,
    );
    // Christmas Day is a normal Friday unless it is a bank holiday.
    expect(
      canOfferFloatDay(DateTime(2026, 12, 25), isBankHoliday: false),
      isFalse,
    );
    expect(
      canOfferFloatDay(DateTime(2026, 12, 25), isBankHoliday: true),
      isTrue,
    );
    // Sunday keeps Sunday service, which is normal for that day.
    expect(
      canOfferFloatDay(DateTime(2026, 12, 27), isBankHoliday: false),
      isFalse,
    );
    // St Stephen's Day on a Saturday runs the Sunday bill.
    expect(
      canOfferFloatDay(DateTime(2026, 12, 26), isBankHoliday: true),
      isTrue,
    );
    expect(
      canOfferFloatDay(DateTime(2027, 1, 1), isBankHoliday: false),
      isFalse,
    );
    expect(
      canOfferFloatDay(DateTime(2027, 1, 1), isBankHoliday: true),
      isTrue,
    );
    expect(
      canOfferFloatDay(DateTime(2027, 1, 2), isBankHoliday: false),
      isFalse,
    );
  });

  test('cell label replaces the roster letter until a duty is added', () {
    expect(
      calendarDayDisplayText(
        events: const [],
        rosterShift: 'E',
        showDutyCodesOnCalendar: true,
        isSwappedRestDay: false,
        isSwappedWorkDay: false,
        floatCellLabel: 'F/E',
      ),
      'F/E',
    );

    final duty = Event(
      id: 'duty',
      title: 'PZ1/09A',
      startDate: DateTime(2026, 12, 24),
      endDate: DateTime(2026, 12, 24),
      startTime: const TimeOfDay(hour: 14, minute: 6),
      endTime: const TimeOfDay(hour: 18, minute: 1),
    );
    expect(
      calendarDayDisplayText(
        events: [duty],
        rosterShift: 'E',
        showDutyCodesOnCalendar: true,
        isSwappedRestDay: false,
        isSwappedWorkDay: false,
        floatCellLabel: 'F/E',
      ),
      isNot('F/E'),
    );
  });

  test('saves and clears a float day', () async {
    SharedPreferences.setMockInitialValues({});
    FloatDayService.invalidateCache();
    addTearDown(FloatDayService.invalidateCache);

    final date = DateTime(2026, 12, 27);
    await FloatDayService.setType(date, FloatShift.early);
    expect(FloatDayService.typeForDate(date), FloatShift.early);
    expect(FloatShift.label(FloatShift.early), 'Float Early');

    await FloatDayService.clear(date);
    expect(FloatDayService.typeForDate(date), isNull);
  });
}
