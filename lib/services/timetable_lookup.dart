import 'package:http/http.dart' as http;
import 'package:spdrivercalendar/features/calendar/utils/timetable_trip.dart';
import 'package:url_launcher/url_launcher.dart';

enum TimetableOpenResult { opened, notFound, failed }

/// Resolves a board departure to the current bustimes.org trip and opens it.
///
/// The numbered trip address changes when the timetable is replaced, so it is
/// looked up at the tap. The board time is the departure, not the public finish.
class TimetableLookup {
  TimetableLookup({this.get});

  static final TimetableLookup instance = TimetableLookup();

  static const _operator = 'ie-978';

  /// Test hook. The app uses the bustimes API.
  final Future<String> Function(Uri uri)? get;

  final Map<String, List<TimetableTrip>> _tripsByRouteDate = {};

  Future<TimetableOpenResult> open({
    required String route,
    required String leaveTime,
    required DateTime date,
    String? fromPlace,
    Future<bool> Function(Uri uri)? launch,
  }) async {
    try {
      final trips = await _tripsFor(route, date);
      final trip = pickTimetableTrip(
        trips: trips,
        leaveTime: leaveTime,
        fromPlace: fromPlace,
      );
      if (trip == null) return TimetableOpenResult.notFound;
      final opened = await (launch ?? _launch)(trip.uri);
      return opened ? TimetableOpenResult.opened : TimetableOpenResult.failed;
    } catch (_) {
      return TimetableOpenResult.failed;
    }
  }

  Future<List<TimetableTrip>> _tripsFor(String route, DateTime date) async {
    final day =
        '${date.year.toString().padLeft(4, '0')}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
    final key = '${route.trim().toLowerCase()}|$day';
    final cached = _tripsByRouteDate[key];
    if (cached != null) return cached;

    final serviceIds = await _serviceIds(route);
    final trips = <TimetableTrip>[];
    for (final id in serviceIds) {
      trips.addAll(await _tripsForService(id, day));
    }
    _tripsByRouteDate[key] = trips;
    return trips;
  }

  Future<List<int>> _serviceIds(String route) async {
    var uri = Uri.https('bustimes.org', '/api/services/', {
      'operator': _operator,
      'search': route.trim(),
    });
    final ids = <int>[];
    for (var page = 0; page < 4; page++) {
      final body = await _get(uri);
      ids.addAll(serviceIdsFromBody(body, route));
      final next = nextPageFromBody(body);
      if (next == null) break;
      uri = Uri.parse(next);
    }
    return ids;
  }

  Future<List<TimetableTrip>> _tripsForService(int serviceId, String day) async {
    var uri = Uri.https('bustimes.org', '/api/trips/', {
      'service': '$serviceId',
      'date': day,
    });
    final trips = <TimetableTrip>[];
    for (var page = 0; page < 6; page++) {
      final body = await _get(uri);
      trips.addAll(tripsFromBody(body));
      final next = nextPageFromBody(body);
      if (next == null) break;
      uri = Uri.parse(next);
    }
    return trips;
  }

  Future<String> _get(Uri uri) async {
    final fetch = get;
    if (fetch != null) return fetch(uri);
    final response = await http
        .get(uri, headers: const {'Accept': 'application/json'})
        .timeout(const Duration(seconds: 15));
    if (response.statusCode != 200) {
      throw Exception('timetable ${response.statusCode}');
    }
    return response.body;
  }

  Future<bool> _launch(Uri uri) async {
    if (await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      return true;
    }
    return launchUrl(uri, mode: LaunchMode.platformDefault);
  }
}
