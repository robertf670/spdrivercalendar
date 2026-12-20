import 'package:flutter/material.dart';
import 'package:spdrivercalendar/features/calendar/utils/overtime_board_section.dart';
import 'package:spdrivercalendar/features/calendar/utils/overtime_half_timing.dart';
import 'package:spdrivercalendar/models/event.dart';

/// The same duty with only the first half left, or null when it cannot be cut.
///
/// A workout has no meal break, and a duty that is already a half stays as it is.
Event? dropSecondHalf(Event event) {
  final breakStart = event.breakStartTime;
  final breakEnd = event.breakEndTime;
  if (breakStart == null || breakEnd == null) return null;
  if (event.title.toLowerCase().contains('workout')) return null;

  final hadOvertime = RegExp(r'\s*\(OT\)\s*$').hasMatch(event.title.trim());
  var code = event.title.replaceAll(RegExp(r'\s*\(OT\)\s*$'), '').trim();
  final hadShiftPrefix = code.startsWith('Shift: ');
  if (hadShiftPrefix) code = code.substring(7).trim();
  if (!code.contains('/') || overtimeBoardSection(code) != null) return null;

  final adjusted = adjustOvertimeHalfTimes(
    startTime: event.startTime,
    endTime: event.endTime,
    overtimeHalfType: 'A',
    breakStartTime: breakStart,
    breakEndTime: breakEnd,
  );
  final startMinutes = adjusted.startTime.hour * 60 + adjusted.startTime.minute;
  final endMinutes = adjusted.endTime.hour * 60 + adjusted.endTime.minute;
  var minutes = endMinutes - startMinutes;
  final endsNextDay = minutes < 0;
  if (endsNextDay) minutes += 24 * 60;

  var title = '${code}A';
  if (hadShiftPrefix) title = 'Shift: $title';
  if (hadOvertime) title = '$title (OT)';

  final endDate = endsNextDay
      ? DateTime(event.startDate.year, event.startDate.month, event.startDate.day + 1)
      : DateTime(event.startDate.year, event.startDate.month, event.startDate.day);

  return event.copyWith(
    title: title,
    endTime: adjusted.endTime,
    endDate: endDate,
    workTime: Duration(minutes: minutes),
    clearBreaks: true,
  );
}
