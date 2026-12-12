import 'package:flutter_test/flutter_test.dart';
import 'package:spdrivercalendar/services/timetable_lookup.dart';

void main() {
  test('opens the trip that leaves Grange Castle at 12:42', () async {
    final lookup = TimetableLookup(
      get: (uri) async {
        if (uri.path.endsWith('/services/')) {
          expect(uri.queryParameters['operator'], 'ie-978');
          expect(uri.queryParameters['search'], '13');
          return '''
{"results":[{"id":72222,"line_name":"13","description":"Mountjoy Square - Grange Castle"}]}
''';
        }
        expect(uri.queryParameters['service'], '72222');
        expect(uri.queryParameters['date'], '2026-12-11');
        return '''
{"next":null,"results":[
  {"id":662167735,"start":"12:42:00","headsign":"Mountjoy Square"},
  {"id":662163670,"start":"12:42:00","headsign":"Grange Castle"}
]}
''';
      },
    );
    Uri? opened;
    final result = await lookup.open(
      route: '13',
      leaveTime: '12:42',
      date: DateTime(2026, 12, 11),
      fromPlace: 'Grange Castle',
      launch: (uri) async {
        opened = uri;
        return true;
      },
    );
    expect(result, TimetableOpenResult.opened);
    expect(opened.toString(), 'https://bustimes.org/trips/662167735');
  });

  test('a route with no Dublin Bus service is not opened', () async {
    final lookup = TimetableLookup(
      get: (uri) async => '{"results":[]}',
    );
    var launched = false;
    final result = await lookup.open(
      route: '13',
      leaveTime: '07:54',
      date: DateTime(2026, 12, 11),
      fromPlace: 'Grange Castle',
      launch: (_) async {
        launched = true;
        return true;
      },
    );
    expect(result, TimetableOpenResult.notFound);
    expect(launched, isFalse);
  });
}
