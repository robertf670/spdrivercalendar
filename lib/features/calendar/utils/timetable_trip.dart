import 'dart:convert';

/// One scheduled trip returned by bustimes.org.
class TimetableTrip {
  const TimetableTrip({
    required this.id,
    required this.start,
    required this.headsign,
  });

  final int id;
  final String start;
  final String headsign;

  Uri get uri => Uri.parse('https://bustimes.org/trips/$id');
}

/// `HH:MM` from a board time or a bustimes `HH:MM:SS` start.
String? clockMinute(String value) {
  final match = RegExp(r'^(\d{1,2}):(\d{2})').firstMatch(value.trim());
  if (match == null) return null;
  final hour = int.tryParse(match.group(1)!);
  final minute = int.tryParse(match.group(2)!);
  if (hour == null || minute == null || hour > 23 || minute > 59) {
    return null;
  }
  return '${hour.toString().padLeft(2, '0')}:${minute.toString().padLeft(2, '0')}';
}

/// The trip that leaves [fromPlace] at [leaveTime].
///
/// The same minute often runs in both directions. The headsign is the
/// destination, so a headsign that names the departure place is the other way.
TimetableTrip? pickTimetableTrip({
  required List<TimetableTrip> trips,
  required String leaveTime,
  String? fromPlace,
}) {
  final minute = clockMinute(leaveTime);
  if (minute == null) return null;
  final atTime = [
    for (final trip in trips)
      if (clockMinute(trip.start) == minute) trip,
  ];
  if (atTime.isEmpty) return null;
  if (atTime.length == 1) return atTime.single;
  final place = fromPlace?.trim() ?? '';
  if (place.isEmpty) return null;
  final leaving = [
    for (final trip in atTime)
      if (!headsignIsOrigin(trip.headsign, place)) trip,
  ];
  if (leaving.length == 1) return leaving.single;
  return null;
}

/// True when the headsign is the place the bus is leaving, not going to.
bool headsignIsOrigin(String headsign, String place) {
  final destination = _placeKey(headsign);
  final origin = _placeKey(place);
  if (destination.isEmpty || origin.isEmpty) return false;
  if (destination == origin) return true;
  if (destination.startsWith('$origin ')) return true;
  if (origin.startsWith('$destination ')) return true;
  return false;
}

String _placeKey(String value) {
  return value.toLowerCase().replaceAll(RegExp(r'[^a-z0-9]+'), ' ').trim();
}

/// A calendar date whose weekday matches a bills day type.
///
/// Bustimes needs a real date. Saturday and Sunday boards are not today's
/// timetable when today is a weekday.
DateTime timetableDateForDayType(String dayType, DateTime from) {
  final want = switch (dayType) {
    'Sat' => DateTime.saturday,
    'Sun' => DateTime.sunday,
    _ => null,
  };
  for (var i = 0; i < 7; i++) {
    final date = DateTime(from.year, from.month, from.day + i);
    if (want == null) {
      if (date.weekday != DateTime.saturday &&
          date.weekday != DateTime.sunday) {
        return date;
      }
    } else if (date.weekday == want) {
      return date;
    }
  }
  return DateTime(from.year, from.month, from.day);
}

List<int> serviceIdsFromBody(String body, String route) {
  final decoded = jsonDecode(body);
  if (decoded is! Map<String, dynamic>) return const [];
  final results = decoded['results'];
  if (results is! List) return const [];
  final want = route.trim().toLowerCase();
  final ids = <int>[];
  for (final item in results) {
    if (item is! Map) continue;
    final line = item['line_name'];
    final id = item['id'];
    if (line is! String || id is! int) continue;
    if (line.trim().toLowerCase() == want) ids.add(id);
  }
  return ids;
}

List<TimetableTrip> tripsFromBody(String body) {
  final decoded = jsonDecode(body);
  if (decoded is! Map<String, dynamic>) return const [];
  final results = decoded['results'];
  if (results is! List) return const [];
  final trips = <TimetableTrip>[];
  for (final item in results) {
    if (item is! Map) continue;
    final id = item['id'];
    final start = item['start'];
    if (id is! int || start is! String) continue;
    final headsign = item['headsign'];
    trips.add(
      TimetableTrip(
        id: id,
        start: start,
        headsign: headsign is String ? headsign : '',
      ),
    );
  }
  return trips;
}

String? nextPageFromBody(String body) {
  final decoded = jsonDecode(body);
  if (decoded is! Map<String, dynamic>) return null;
  final next = decoded['next'];
  if (next is! String || next.isEmpty) return null;
  return next;
}
