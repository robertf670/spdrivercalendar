import 'package:spdrivercalendar/features/calendar/utils/assigned_duty_board_lookup.dart';
import 'package:spdrivercalendar/features/calendar/utils/overtime_board_section.dart';
import 'package:spdrivercalendar/features/statistics/utils/service_distance.dart';
import 'package:spdrivercalendar/features/statistics/utils/statistics_date_range.dart';
import 'package:spdrivercalendar/models/event.dart';
import 'package:spdrivercalendar/models/universal_board.dart';

/// One duty, or one half of a duty, worked on a day.
class ServiceDutySlice {
  const ServiceDutySlice({required this.code, this.section});

  final String code;
  final String? section;
}

/// Duties whose boards count toward the distance estimate.
List<ServiceDutySlice> serviceDutySlices(Event event) {
  if (event.bankHolidayRedundant || event.isHoliday) return const [];

  final spare = event.title.startsWith('SP') || event.title == '22B/01';
  if (spare) {
    final enhanced = event.enhancedAssignedDuties;
    if (enhanced != null && enhanced.isNotEmpty) {
      return [
        for (final duty in enhanced)
          if (AssignedDutyBoardLookup.lookupCode(duty.dutyCode).isNotEmpty)
            ServiceDutySlice(
              code: AssignedDutyBoardLookup.lookupCode(duty.dutyCode),
              section: duty.isHalfDuty == true
                  ? (duty.isSecondHalf == true ? 'secondHalf' : 'firstHalf')
                  : _halfSection(duty.dutyCode),
            ),
      ];
    }
    return [
      for (final duty in event.assignedDuties ?? const <String>[])
        if (AssignedDutyBoardLookup.lookupCode(duty).isNotEmpty)
          ServiceDutySlice(
            code: AssignedDutyBoardLookup.lookupCode(duty),
            section: _halfSection(duty),
          ),
    ];
  }

  var title = event.title.trim();
  if (title.startsWith('Shift: ')) title = title.substring(7).trim();
  final code = AssignedDutyBoardLookup.lookupCode(title);
  if (!code.contains('/')) return const [];
  return [
    ServiceDutySlice(
      code: code,
      section: overtimeBoardSection(event.title) ?? _halfSection(title),
    ),
  ];
}

/// `PZ1/09A` is the first half. `PZ1/2X` stays a full duty.
String? _halfSection(String raw) {
  var code = raw.trim();
  if (code.toUpperCase().startsWith('UNI:')) {
    code = code.substring(4).trim();
  }
  if (code.startsWith('Shift: ')) code = code.substring(7).trim();
  code = code.replaceAll(RegExp(r'\s*\(OT\)\s*$'), '');
  if (RegExp(r'^[1-4]/').hasMatch(code)) code = 'PZ$code';
  final half = RegExp(
    r'^(?:PZ[1-4]/\d+X?|13/\d+X?|811/\d+|\d+/\d+)[AB]$',
  ).hasMatch(code);
  if (!half) return null;
  return code.endsWith('B') ? 'secondHalf' : 'firstHalf';
}

/// Estimated in-service kilometres, in tenths, for the statistics ranges.
///
/// Rest-day duties are included. A spare day adds every duty assigned to it.
class ServiceDistanceStats {
  static Future<Map<String, int>> forCalendar({
    required Map<DateTime, List<Event>> events,
    required DateTime now,
    Future<UniversalBoard?> Function(String code, DateTime date)? loadBoard,
  }) async {
    final table = await ServiceDistanceTable.load();
    final loader = loadBoard ??
        (String code, DateTime date) => AssignedDutyBoardLookup.load(
              assignedDuty: code,
              date: date,
            );
    final thisWeek = StatisticsDateRange.thisWeek(now);
    final lastWeek = StatisticsDateRange.lastWeek(now);
    final thisMonth = StatisticsDateRange.thisMonth(now);
    final lastMonth = StatisticsDateRange.lastMonth(now);
    final thisYear = DateTime(now.year, 1, 1);
    final nextYear = DateTime(now.year + 1, 1, 1);
    final lastYear = DateTime(now.year - 1, 1, 1);

    final totals = {
      'thisWeek': 0,
      'lastWeek': 0,
      'thisMonth': 0,
      'lastMonth': 0,
      'thisYear': 0,
      'lastYear': 0,
    };
    final seen = <String>{};
    final cache = <String, int>{};

    for (final dayEvents in events.values) {
      for (final event in dayEvents) {
        if (!seen.add(event.id)) continue;
        final slices = serviceDutySlices(event);
        if (slices.isEmpty) continue;
        var dayTenths = 0;
        for (final slice in slices) {
          final key =
              '${slice.code}|${StatisticsDateRange.calendarDay(event.startDate).toIso8601String()}|${slice.section ?? ''}';
          final cached = cache[key];
          if (cached != null) {
            dayTenths += cached;
            continue;
          }
          final board = await loader(slice.code, event.startDate);
          final tenths = board == null
              ? 0
              : table.boardTenths(board.sections, onlySection: slice.section);
          cache[key] = tenths;
          dayTenths += tenths;
        }
        if (dayTenths == 0) continue;
        final date = event.startDate;
        if (StatisticsDateRange.isOnOrBetween(date, thisWeek.start, thisWeek.end)) {
          totals['thisWeek'] = totals['thisWeek']! + dayTenths;
        }
        if (StatisticsDateRange.isOnOrBetween(date, lastWeek.start, lastWeek.end)) {
          totals['lastWeek'] = totals['lastWeek']! + dayTenths;
        }
        if (StatisticsDateRange.isInHalfOpen(date, thisMonth.start, thisMonth.endExclusive)) {
          totals['thisMonth'] = totals['thisMonth']! + dayTenths;
        }
        if (StatisticsDateRange.isInHalfOpen(date, lastMonth.start, lastMonth.endExclusive)) {
          totals['lastMonth'] = totals['lastMonth']! + dayTenths;
        }
        if (StatisticsDateRange.isInHalfOpen(date, thisYear, nextYear)) {
          totals['thisYear'] = totals['thisYear']! + dayTenths;
        }
        if (StatisticsDateRange.isInHalfOpen(date, lastYear, thisYear)) {
          totals['lastYear'] = totals['lastYear']! + dayTenths;
        }
      }
    }
    return totals;
  }
}
