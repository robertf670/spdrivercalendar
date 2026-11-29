import 'package:spdrivercalendar/models/event.dart';

/// Puts every overtime duty immediately after the main work shift.
///
/// Other events keep their order. A day with no main work shift is unchanged.
List<Event> orderOvertimeAfterMainShift(List<Event> events) {
  final overtime = <Event>[];
  final rest = <Event>[];
  for (final event in events) {
    if (event.isOvertimeShift) {
      overtime.add(event);
    } else {
      rest.add(event);
    }
  }
  if (overtime.isEmpty) return events;

  final mainIndex = rest.indexWhere((event) => event.isWorkShift);
  if (mainIndex < 0) return events;

  return [
    ...rest.sublist(0, mainIndex + 1),
    ...overtime,
    ...rest.sublist(mainIndex + 1),
  ];
}
