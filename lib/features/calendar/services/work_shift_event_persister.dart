import 'package:flutter/material.dart';
import 'package:spdrivercalendar/core/constants/training_constants.dart';
import 'package:spdrivercalendar/features/calendar/dialogs/work_shift_dialog.dart';
import 'package:spdrivercalendar/features/calendar/services/event_service.dart';
import 'package:spdrivercalendar/features/calendar/services/roster_service.dart';
import 'package:spdrivercalendar/features/calendar/services/shift_service.dart';
import 'package:spdrivercalendar/features/calendar/services/zone2_duties.dart';
import 'package:spdrivercalendar/features/calendar/utils/overtime_half_timing.dart';
import 'package:spdrivercalendar/features/calendar/utils/spare_meal.dart';
import 'package:spdrivercalendar/features/calendar/utils/work_shift_duty_repeat.dart';
import 'package:spdrivercalendar/features/calendar/utils/work_shift_title.dart';
import 'package:spdrivercalendar/features/calendar/utils/zone1_shift_roster.dart';
import 'package:spdrivercalendar/features/calendar/utils/zone2_shift_roster.dart';
import 'package:spdrivercalendar/features/calendar/utils/zone4_shift_roster.dart';
import 'package:spdrivercalendar/features/calendar/widgets/custom_training_form.dart';
import 'package:spdrivercalendar/models/bank_holiday.dart';
import 'package:spdrivercalendar/models/event.dart';
import 'package:spdrivercalendar/services/jamestown_feature_service.dart';

typedef WorkShiftTimesLookup = Future<Map<String, dynamic>?> Function(
  String zone,
  String shiftNumber,
  DateTime shiftDate,
);

typedef WorkShiftEventSink = Future<void> Function(Event event);
typedef WorkShiftEventsForDay = List<Event> Function(DateTime date);
typedef WorkShiftBankHolidayLookup = BankHoliday? Function(DateTime date);
typedef WorkShiftCreatedCallback = Future<void> Function(Event event);

/// Outcome of persisting an Add Work Shift selection.
enum WorkShiftPersistStatus {
  success,
  missingCustomTrainingTimes,
  shiftTimesUnavailable,
}

class WorkShiftPersistResult {
  const WorkShiftPersistResult({
    required this.status,
    this.primaryEvent,
  });

  final WorkShiftPersistStatus status;
  final Event? primaryEvent;
}

/// Creates work-shift events (including weekly / roster auto-fill repeats).
///
/// UI (dialog dismiss, snackbars, setState) stays with the caller.
class WorkShiftEventPersister {
  WorkShiftEventPersister({
    required WorkShiftTimesLookup lookupShiftTimes,
    WorkShiftEventSink? addEvent,
    WorkShiftEventsForDay? eventsForDay,
    WorkShiftBankHolidayLookup? bankHolidayForDate,
    WorkShiftCreatedCallback? onEventCreated,
    DateTime Function()? now,
  })  : _lookupShiftTimes = lookupShiftTimes,
        _addEvent = addEvent ?? EventService.addEvent,
        _eventsForDay = eventsForDay ?? EventService.getEventsForDay,
        _bankHolidayForDate = bankHolidayForDate ??
            ((date) =>
                ShiftService.getBankHoliday(date, ShiftService.bankHolidays)),
        _onEventCreated = onEventCreated,
        _now = now ?? DateTime.now;

  final WorkShiftTimesLookup _lookupShiftTimes;
  final WorkShiftEventSink _addEvent;
  final WorkShiftEventsForDay _eventsForDay;
  final WorkShiftBankHolidayLookup _bankHolidayForDate;
  final WorkShiftCreatedCallback? _onEventCreated;
  final DateTime Function() _now;

  Future<WorkShiftPersistResult> persist({
    required DateTime shiftDate,
    required WorkShiftDialogSelection selection,
    required bool isMFMarkedIn,
    required bool isShiftMarkedIn,
    required String markedInZone,
    required bool jamestownEnabled,
    bool isNightsRoster = false,
    bool zone1RosterEnabled = false,
    List<bool>? zone1CalendarWeekIsRest,
    bool zone2RosterEnabled = false,
    List<bool>? zone2CalendarWeekIsRest,
    bool zone4RosterEnabled = false,
    List<bool>? zone4CalendarWeekIsRest,
  }) async {
    final selectedZone = selection.selectedZone;
    final selectedShiftNumber = selection.selectedShiftNumber;
    final dutyHalf = selection.dutyHalf;
    final isHalfDuty = dutyHalf == 'A' || dutyHalf == 'B';
    var title = buildWorkShiftTitle(
      selectedZone: selectedZone,
      selectedShiftNumber: selectedShiftNumber,
    );
    if (isHalfDuty && title.contains('/')) {
      title = '$title$dutyHalf';
    }

    final resolvedTimes = await _resolveShiftTimes(
      selectedZone: selectedZone,
      selectedShiftNumber: selectedShiftNumber,
      shiftDate: shiftDate,
      customTrainingData: selection.customTrainingData,
    );

    if (resolvedTimes == null) {
      if (selectedZone == 'Training' &&
          selectedShiftNumber == TrainingConstants.customTrainingShiftOption &&
          selection.customTrainingData == null) {
        return const WorkShiftPersistResult(
          status: WorkShiftPersistStatus.missingCustomTrainingTimes,
        );
      }
      return const WorkShiftPersistResult(
        status: WorkShiftPersistStatus.shiftTimesUnavailable,
      );
    }

    final shiftTimes = Map<String, dynamic>.from(resolvedTimes);
    final canSplit = shiftTimes['breakStartTime'] != null &&
        shiftTimes['breakEndTime'] != null;
    if (isHalfDuty && !canSplit) {
      title = buildWorkShiftTitle(
        selectedZone: selectedZone,
        selectedShiftNumber: selectedShiftNumber,
      );
    }
    if (isHalfDuty && canSplit && title.endsWith(dutyHalf!)) {
      final adjusted = adjustOvertimeHalfTimes(
        startTime: shiftTimes['startTime'] as TimeOfDay,
        endTime: shiftTimes['endTime'] as TimeOfDay,
        overtimeHalfType: dutyHalf,
        breakStartTime: shiftTimes['breakStartTime'] as TimeOfDay?,
        breakEndTime: shiftTimes['breakEndTime'] as TimeOfDay?,
      );
      shiftTimes['startTime'] = adjusted.startTime;
      shiftTimes['endTime'] = adjusted.endTime;
      shiftTimes['breakStartTime'] = null;
      shiftTimes['breakEndTime'] = null;
      shiftTimes['workTime'] = _clockDuration(
        adjusted.startTime,
        adjusted.endTime,
      );
      shiftTimes['isNextDay'] =
          _minutes(adjusted.endTime) < _minutes(adjusted.startTime);
    }

    final willFillZone1Roster = !isHalfDuty &&
        zone1RosterEnabled &&
        selection.fillNextZone1Weeks &&
        isShiftMarkedIn &&
        markedInZone == 'Zone 1' &&
        selectedZone == 'Zone 1';
    final willFillZone2Roster = !isHalfDuty &&
        zone2RosterEnabled &&
        selection.fillNext35Weeks &&
        isShiftMarkedIn &&
        Zone2Duties.isZone(markedInZone) &&
        Zone2Duties.isZone(selectedZone);
    final willFillZone4Roster = !isHalfDuty &&
        zone4RosterEnabled &&
        selection.fillNextZone4Weeks &&
        isShiftMarkedIn &&
        markedInZone == 'Zone 4' &&
        selectedZone == 'Zone 4';

    final customTrainingData = selection.customTrainingData;
    final event = Event(
      id: _now().millisecondsSinceEpoch.toString(),
      title: title,
      startDate: shiftDate,
      startTime: shiftTimes['startTime']!,
      endDate: shiftTimes['isNextDay'] == true
          ? _addCalendarDays(shiftDate, 1)
          : shiftDate,
      endTime: shiftTimes['endTime']!,
      breakStartTime: shiftTimes['breakStartTime'] as TimeOfDay?,
      breakEndTime: shiftTimes['breakEndTime'] as TimeOfDay?,
      workTime: shiftTimes['workTime'] as Duration?,
      routes: shiftTimes['routes'] as List<String>?,
      trainingDescription: customTrainingData?.description,
      startLocation: customTrainingData?.location,
      rosterFillSource: willFillZone1Roster
          ? Zone1ShiftRoster.sourceTag
          : willFillZone2Roster
              ? Zone2ShiftRoster.sourceTag
              : willFillZone4Roster
                  ? Zone4ShiftRoster.sourceTag
                  : null,
    );

    await _addEvent(event);

    if (!isHalfDuty && selection.repeatUniEuroThisWeek &&
        isMFMarkedIn &&
        selectedZone == 'Uni/Euro') {
      await _repeatUniEuroThisWeek(
        shiftDate: shiftDate,
        title: title,
        selectedZone: selectedZone,
        selectedShiftNumber: selectedShiftNumber,
        selection: selection,
        fallbackShiftTimes: shiftTimes,
      );
    }

    final isRepeatableDutyZone = WorkShiftDutyRepeat.isRepeatableZone(
      selectedZone,
      jamestownEnabled: jamestownEnabled,
    );
    final zoneMatchesMarkedIn = isNightsRoster ||
        selectedZone == markedInZone ||
        (isMFMarkedIn &&
            JamestownFeatureService.isZone(selectedZone) &&
            jamestownEnabled);
    if (!isHalfDuty &&
        selection.repeatDutyThisWeek &&
        (isShiftMarkedIn || isMFMarkedIn || isNightsRoster) &&
        isRepeatableDutyZone &&
        zoneMatchesMarkedIn) {
      await _repeatDutyThisWeek(
        shiftDate: shiftDate,
        title: title,
        selectedZone: selectedZone,
        selectedShiftNumber: selectedShiftNumber,
        selection: selection,
        fallbackShiftTimes: shiftTimes,
        jamestownEnabled: jamestownEnabled,
      );
    }

    if (!isHalfDuty &&
        selection.fillNext12Weeks &&
        isMFMarkedIn &&
        selectedZone == 'Zone 1') {
      await _fillZone1MfRoster(
        shiftDate: shiftDate,
        selectedZone: selectedZone,
        selectedShiftNumber: selectedShiftNumber,
      );
    }

    if (willFillZone1Roster) {
      await _fillZone1ShiftRoster(
        shiftDate: shiftDate,
        selectedZone: selectedZone,
        selectedShiftNumber: selectedShiftNumber,
        calendarWeekIsRest: zone1CalendarWeekIsRest,
      );
    }

    if (!isHalfDuty &&
        selection.fillNext10Weeks &&
        isShiftMarkedIn &&
        selectedZone == 'Zone 3') {
      await _fillZone3ShiftRoster(
        shiftDate: shiftDate,
        selectedZone: selectedZone,
        selectedShiftNumber: selectedShiftNumber,
      );
    }

    if (willFillZone2Roster) {
      await _fillZone2ShiftRoster(
        shiftDate: shiftDate,
        selectedZone: selectedZone,
        selectedShiftNumber: selectedShiftNumber,
        calendarWeekIsRest: zone2CalendarWeekIsRest,
      );
    }

    if (willFillZone4Roster) {
      await _fillZone4ShiftRoster(
        shiftDate: shiftDate,
        selectedZone: selectedZone,
        selectedShiftNumber: selectedShiftNumber,
        calendarWeekIsRest: zone4CalendarWeekIsRest,
      );
    }

    await _notifyCreated(event);

    return WorkShiftPersistResult(
      status: WorkShiftPersistStatus.success,
      primaryEvent: event,
    );
  }

  Future<Map<String, dynamic>?> _resolveShiftTimes({
    required String selectedZone,
    required String selectedShiftNumber,
    required DateTime shiftDate,
    required CustomTrainingFormData? customTrainingData,
  }) async {
    if (selectedZone == '22B/01') {
      return {
        'startTime': const TimeOfDay(hour: 4, minute: 30),
        'endTime': const TimeOfDay(hour: 10, minute: 0),
      };
    }
    if (selectedZone == 'Union' || selectedZone == 'Mentor') {
      return {
        'startTime': const TimeOfDay(hour: 9, minute: 0),
        'endTime': const TimeOfDay(hour: 15, minute: 0),
      };
    }
    if (selectedZone == 'Spare') {
      return SpareMeal.timesForStartClock(selectedShiftNumber);
    }
    if (selectedZone == 'Training' &&
        selectedShiftNumber == TrainingConstants.customTrainingShiftOption) {
      if (customTrainingData == null) return null;
      return customTrainingShiftTimes(customTrainingData);
    }
    return _lookupShiftTimes(selectedZone, selectedShiftNumber, shiftDate);
  }

  Future<void> _repeatUniEuroThisWeek({
    required DateTime shiftDate,
    required String title,
    required String selectedZone,
    required String selectedShiftNumber,
    required WorkShiftDialogSelection selection,
    required Map<String, dynamic> fallbackShiftTimes,
  }) async {
    final weekday = shiftDate.weekday;
    final daysToSunday = weekday == 7 ? 0 : weekday;
    final weekStart = _addCalendarDays(shiftDate, -daysToSunday);

    for (var dayIndex = 0; dayIndex <= 6; dayIndex++) {
      if (!(selection.uniEuroSelectedDays[dayIndex] ?? false)) continue;
      final targetDate = _addCalendarDays(weekStart, dayIndex);
      if (_isSameDay(targetDate, shiftDate)) continue;
      if (_eventsForDay(targetDate).any((e) => e.title == title)) continue;
      if (_bankHolidayForDate(targetDate) != null) continue;

      final targetShiftTimes =
          await _lookupShiftTimes(selectedZone, selectedShiftNumber, targetDate);
      final finalShiftTimes = targetShiftTimes ?? fallbackShiftTimes;

      final weekEvent = Event(
        id: '${title}_${targetDate.millisecondsSinceEpoch}',
        title: title,
        startDate: targetDate,
        startTime: finalShiftTimes['startTime']!,
        endDate: finalShiftTimes['isNextDay'] == true
            ? _addCalendarDays(targetDate, 1)
            : targetDate,
        endTime: finalShiftTimes['endTime']!,
        breakStartTime: finalShiftTimes['breakStartTime'] as TimeOfDay?,
        breakEndTime: finalShiftTimes['breakEndTime'] as TimeOfDay?,
        workTime: finalShiftTimes['workTime'] as Duration?,
        routes: finalShiftTimes['routes'] as List<String>?,
      );

      await _addEvent(weekEvent);
      await _notifyCreated(weekEvent);
    }
  }

  Future<void> _repeatDutyThisWeek({
    required DateTime shiftDate,
    required String title,
    required String selectedZone,
    required String selectedShiftNumber,
    required WorkShiftDialogSelection selection,
    required Map<String, dynamic> fallbackShiftTimes,
    required bool jamestownEnabled,
  }) async {
    final weekday = shiftDate.weekday;
    final daysToSunday = weekday == 7 ? 0 : weekday;
    final weekStart = _addCalendarDays(shiftDate, -daysToSunday);

    for (var dayIndex = 0; dayIndex <= 6; dayIndex++) {
      if (!(selection.selectedDays[dayIndex] ?? false)) continue;
      final targetDate = _addCalendarDays(weekStart, dayIndex);
      if (_isSameDay(targetDate, shiftDate)) continue;
      if (targetDate.weekday == DateTime.saturday ||
          targetDate.weekday == DateTime.sunday) {
        continue;
      }
      if (_eventsForDay(targetDate).any((e) => e.title == title)) continue;

      Map<String, dynamic>? targetShiftTimes;
      if (WorkShiftDutyRepeat.isRepeatableZone(
        selectedZone,
        jamestownEnabled: jamestownEnabled,
      )) {
        targetShiftTimes = await _lookupShiftTimes(
          selectedZone,
          selectedShiftNumber,
          targetDate,
        );
      }
      final finalShiftTimes = targetShiftTimes ?? fallbackShiftTimes;

      final repeatEvent = Event(
        id: '${title}_${targetDate.millisecondsSinceEpoch}',
        title: title,
        startDate: targetDate,
        startTime: finalShiftTimes['startTime']!,
        endDate: finalShiftTimes['isNextDay'] == true
            ? _addCalendarDays(targetDate, 1)
            : targetDate,
        endTime: finalShiftTimes['endTime']!,
        breakStartTime: finalShiftTimes['breakStartTime'] as TimeOfDay?,
        breakEndTime: finalShiftTimes['breakEndTime'] as TimeOfDay?,
        workTime: finalShiftTimes['workTime'] as Duration?,
        routes: finalShiftTimes['routes'] as List<String>?,
      );

      await _addEvent(repeatEvent);
      await _notifyCreated(repeatEvent);
    }
  }

  Future<void> _fillZone1MfRoster({
    required DateTime shiftDate,
    required String selectedZone,
    required String selectedShiftNumber,
  }) async {
    await RosterService.loadZone1MFRoster();
    final weekIndex = RosterService.getZone1MFWeekIndex(selectedShiftNumber);
    if (weekIndex == null) return;

    final anchorMonday = RosterService.getMondayOfWeek(shiftDate);
    for (var w = 0; w < 12; w++) {
      final weekStart = _addCalendarDays(anchorMonday, w * 7);
      for (var d = 0; d < 5; d++) {
        final targetDate = _addCalendarDays(weekStart, d);
        if (_isSameDay(targetDate, shiftDate)) continue;
        if (_eventsForDay(targetDate).any((e) => !e.isHoliday)) continue;
        if (_bankHolidayForDate(targetDate) != null) continue;
        final dutyIndex = (weekIndex + w) % 12;
        final dutyCode = RosterService.getZone1MFDutyForWeekIndex(dutyIndex);
        if (dutyCode == null) continue;
        final targetShiftTimes =
            await _lookupShiftTimes(selectedZone, dutyCode, targetDate);
        if (targetShiftTimes == null) continue;
        final rosterEvent = _eventFromTimes(
          id: '${dutyCode}_${targetDate.millisecondsSinceEpoch}',
          title: dutyCode,
          date: targetDate,
          times: targetShiftTimes,
        );
        await _addEvent(rosterEvent);
        await _notifyCreated(rosterEvent);
      }
    }
  }

  Future<void> _fillZone1ShiftRoster({
    required DateTime shiftDate,
    required String selectedZone,
    required String selectedShiftNumber,
    List<bool>? calendarWeekIsRest,
  }) async {
    await RosterService.loadZone1ShiftRoster();
    final dayIndex = shiftDate.weekday % 7;
    final weekIndex = Zone1ShiftRoster.pinWeekIndex(
      weeks: RosterService.zone1ShiftWeeks,
      dayIndex: dayIndex,
      dutyCode: selectedShiftNumber,
      calendarWeekIsRest: calendarWeekIsRest,
    );
    if (weekIndex == null) return;

    final weekStartSunday = RosterService.getSundayOfWeek(shiftDate);
    final cycle = Zone1ShiftRoster.cycleLengthWeeks;
    for (var w = 0; w < Zone1ShiftRoster.fillBlockWeeks; w++) {
      for (var d = 0; d < 7; d++) {
        final targetDate = _addCalendarDays(weekStartSunday, w * 7 + d);
        if (_isSameDay(targetDate, shiftDate)) continue;
        final isWeekend = targetDate.weekday == DateTime.saturday ||
            targetDate.weekday == DateTime.sunday;
        if (!isWeekend && RosterService.isSaturdayService(targetDate)) {
          continue;
        }
        if (_bankHolidayForDate(targetDate) != null) continue;
        if (_eventsForDay(targetDate).any((e) => !e.isHoliday)) continue;
        final duty = RosterService.getZone1ShiftDayDuty(
          (weekIndex + w) % cycle,
          d,
        );
        if (duty == null || duty == 'R') continue;
        final targetShiftTimes =
            await _lookupShiftTimes(selectedZone, duty, targetDate);
        if (targetShiftTimes == null) continue;
        final rosterEvent = _eventFromTimes(
          id: '${duty}_z1_${targetDate.millisecondsSinceEpoch}',
          title: duty,
          date: targetDate,
          times: targetShiftTimes,
          rosterFillSource: Zone1ShiftRoster.sourceTag,
        );
        await _addEvent(rosterEvent);
        await _notifyCreated(rosterEvent);
      }
    }
  }

  Future<void> _fillZone3ShiftRoster({
    required DateTime shiftDate,
    required String selectedZone,
    required String selectedShiftNumber,
  }) async {
    await RosterService.loadZone3ShiftRoster();
    final dayIndex = shiftDate.weekday % 7;
    final weekIndex =
        RosterService.getZone3ShiftWeekIndex(dayIndex, selectedShiftNumber);
    if (weekIndex == null) return;

    final weekStartSunday = RosterService.getSundayOfWeek(shiftDate);
    for (var w = 0; w < 10; w++) {
      for (var d = 0; d < 7; d++) {
        final targetDate = _addCalendarDays(weekStartSunday, w * 7 + d);
        if (_isSameDay(targetDate, shiftDate)) continue;
        final duty =
            RosterService.getZone3ShiftDayDuty((weekIndex + w) % 10, d);
        if (duty == null || duty == 'R') continue;
        if (_eventsForDay(targetDate).any((e) => !e.isHoliday)) continue;
        if (_bankHolidayForDate(targetDate) != null) continue;
        if (RosterService.isSaturdayService(targetDate)) continue;
        final targetShiftTimes =
            await _lookupShiftTimes(selectedZone, duty, targetDate);
        if (targetShiftTimes == null) continue;
        final rosterEvent = _eventFromTimes(
          id: '${duty}_${targetDate.millisecondsSinceEpoch}',
          title: duty,
          date: targetDate,
          times: targetShiftTimes,
        );
        await _addEvent(rosterEvent);
        await _notifyCreated(rosterEvent);
      }
    }
  }

  Future<void> _fillZone2ShiftRoster({
    required DateTime shiftDate,
    required String selectedZone,
    required String selectedShiftNumber,
    List<bool>? calendarWeekIsRest,
  }) async {
    await RosterService.loadZone2ShiftRoster();
    final dayIndex = shiftDate.weekday % 7;
    final weekIndex = Zone2ShiftRoster.pinWeekIndex(
      weeks: RosterService.zone2ShiftWeeks,
      dayIndex: dayIndex,
      dutyCode: selectedShiftNumber,
      calendarWeekIsRest: calendarWeekIsRest,
    );
    if (weekIndex == null) return;

    final weekStartSunday = RosterService.getSundayOfWeek(shiftDate);
    final cycle = Zone2ShiftRoster.cycleLengthWeeks;
    for (var w = 0; w < Zone2ShiftRoster.fillBlockWeeks; w++) {
      for (var d = 0; d < 7; d++) {
        final targetDate = _addCalendarDays(weekStartSunday, w * 7 + d);
        if (_isSameDay(targetDate, shiftDate)) continue;
        if (!Zone2Duties.canAddShiftsOn(targetDate)) continue;
        final isWeekend = targetDate.weekday == DateTime.saturday ||
            targetDate.weekday == DateTime.sunday;
        if (!isWeekend && RosterService.isSaturdayService(targetDate)) {
          continue;
        }
        if (_bankHolidayForDate(targetDate) != null) continue;
        if (_eventsForDay(targetDate).any((e) => !e.isHoliday)) continue;
        final duty = RosterService.getZone2ShiftDayDuty(
          (weekIndex + w) % cycle,
          d,
        );
        if (duty == null || duty == 'R') continue;
        final targetShiftTimes =
            await _lookupShiftTimes(selectedZone, duty, targetDate);
        if (targetShiftTimes == null) continue;
        final rosterEvent = _eventFromTimes(
          id: '${duty}_z2_${targetDate.millisecondsSinceEpoch}',
          title: duty,
          date: targetDate,
          times: targetShiftTimes,
          rosterFillSource: Zone2ShiftRoster.sourceTag,
        );
        await _addEvent(rosterEvent);
        await _notifyCreated(rosterEvent);
      }
    }
  }

  Future<void> _fillZone4ShiftRoster({
    required DateTime shiftDate,
    required String selectedZone,
    required String selectedShiftNumber,
    List<bool>? calendarWeekIsRest,
  }) async {
    await RosterService.loadZone4ShiftRoster();
    final dayIndex = shiftDate.weekday % 7;
    final weekIndex = Zone4ShiftRoster.pinWeekIndex(
      weeks: RosterService.zone4ShiftWeeks,
      dayIndex: dayIndex,
      dutyCode: selectedShiftNumber,
      calendarWeekIsRest: calendarWeekIsRest,
    );
    if (weekIndex == null) return;

    final weekStartSunday = RosterService.getSundayOfWeek(shiftDate);
    final length = RosterService.zone4ShiftWeeks.length;
    for (var w = 0; w < length; w++) {
      final rosterWeek = Zone4ShiftRoster.filledWeekIndex(
        pinnedWeek: weekIndex,
        offset: w,
        length: length,
        complete: RosterService.zone4RosterComplete,
      );
      if (rosterWeek == null) continue;
      for (var d = 0; d < 7; d++) {
        final targetDate = _addCalendarDays(weekStartSunday, w * 7 + d);
        if (_isSameDay(targetDate, shiftDate)) continue;
        if (targetDate.isBefore(Zone4ShiftRoster.startsOn)) continue;
        final isWeekend = targetDate.weekday == DateTime.saturday ||
            targetDate.weekday == DateTime.sunday;
        if (!isWeekend && RosterService.isSaturdayService(targetDate)) {
          continue;
        }
        if (_bankHolidayForDate(targetDate) != null) continue;
        if (_eventsForDay(targetDate).any((e) => !e.isHoliday)) continue;
        final duty = RosterService.getZone4ShiftDayDuty(rosterWeek, d);
        if (duty == null || duty == 'R') continue;
        final targetShiftTimes =
            await _lookupShiftTimes(selectedZone, duty, targetDate);
        if (targetShiftTimes == null) continue;
        final rosterEvent = _eventFromTimes(
          id: '${duty}_z4_${targetDate.millisecondsSinceEpoch}',
          title: duty,
          date: targetDate,
          times: targetShiftTimes,
          rosterFillSource: Zone4ShiftRoster.sourceTag,
        );
        await _addEvent(rosterEvent);
        await _notifyCreated(rosterEvent);
      }
    }
  }

  Event _eventFromTimes({
    required String id,
    required String title,
    required DateTime date,
    required Map<String, dynamic> times,
    String? rosterFillSource,
  }) {
    return Event(
      id: id,
      title: title,
      startDate: date,
      startTime: times['startTime']!,
      endDate: times['isNextDay'] == true ? _addCalendarDays(date, 1) : date,
      endTime: times['endTime']!,
      breakStartTime: times['breakStartTime'] as TimeOfDay?,
      breakEndTime: times['breakEndTime'] as TimeOfDay?,
      workTime: times['workTime'] as Duration?,
      routes: times['routes'] as List<String>?,
      rosterFillSource: rosterFillSource,
    );
  }

  Future<void> _notifyCreated(Event event) async {
    final callback = _onEventCreated;
    if (callback != null) {
      await callback(event);
    }
  }

  bool _isSameDay(DateTime a, DateTime b) {
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }

  /// Calendar days, not 24-hour steps, so DST fallback does not shift the date.
  int _minutes(TimeOfDay time) => time.hour * 60 + time.minute;

  Duration _clockDuration(TimeOfDay start, TimeOfDay end) {
    var minutes = _minutes(end) - _minutes(start);
    if (minutes < 0) minutes += 24 * 60;
    return Duration(minutes: minutes);
  }

  DateTime _addCalendarDays(DateTime date, int days) {
    return DateTime(date.year, date.month, date.day + days);
  }
}
