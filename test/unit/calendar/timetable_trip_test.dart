import 'package:flutter_test/flutter_test.dart';
import 'package:spdrivercalendar/features/calendar/utils/timetable_trip.dart';
import 'package:spdrivercalendar/models/universal_board.dart';
import 'package:spdrivercalendar/features/calendar/widgets/universal_board_timeline.dart';

void main() {
  final bothWays = [
    const TimetableTrip(
      id: 1,
      start: '12:42:00',
      headsign: 'Mountjoy Square',
    ),
    const TimetableTrip(
      id: 2,
      start: '12:42:00',
      headsign: 'Grange Castle',
    ),
    const TimetableTrip(
      id: 3,
      start: '07:54:00',
      headsign: 'Mountjoy Square',
    ),
  ];

  test('a departure picks the trip going the other way', () {
    final trip = pickTimetableTrip(
      trips: bothWays,
      leaveTime: '12:42',
      fromPlace: 'Grange Castle',
    );
    expect(trip?.id, 1);
    expect(trip?.uri.toString(), 'https://bustimes.org/trips/1');
  });

  test('the only trip at that minute is used', () {
    final trip = pickTimetableTrip(
      trips: bothWays,
      leaveTime: '07:54',
      fromPlace: 'Grange Castle',
    );
    expect(trip?.id, 3);
  });

  test('two trips the same way are not guessed', () {
    final trip = pickTimetableTrip(
      trips: bothWays,
      leaveTime: '12:42',
    );
    expect(trip, isNull);
  });

  test('a missing minute is not a trip', () {
    expect(
      pickTimetableTrip(trips: bothWays, leaveTime: '10:02', fromPlace: 'Mountjoy Square'),
      isNull,
    );
  });

  test('saturday and sunday dates follow the bills day type', () {
    final friday = DateTime(2026, 12, 11);
    expect(timetableDateForDayType('M-F', friday), friday);
    expect(timetableDateForDayType('Sat', friday), DateTime(2026, 12, 12));
    expect(timetableDateForDayType('Sun', friday), DateTime(2026, 12, 13));
  });

  test('route departures open a timetable and specials do not', () {
    final entries = [
      BoardEntry(action: 'Route', time: '19:15', location: 'Mountjoy Square', route: '13'),
      BoardEntry(action: 'Route', time: '07:54', location: 'Grange Castle', route: '13'),
      BoardEntry(action: 'SPL', time: '20:45', location: 'Grange Castle'),
      BoardEntry(action: 'Arrive', time: '14:30', location: 'Mountjoy Square'),
      BoardEntry(action: 'Depart Garage', time: '07:04', location: 'Garage'),
      BoardEntry(action: 'Route', time: '16:07', location: 'Sandymount', route: 'C1'),
    ];
    expect(timetableRouteFor(entries, 0), '13');
    expect(timetableRouteFor(entries, 1), '13');
    expect(timetableRouteFor(entries, 2), isNull);
    expect(timetableRouteFor(entries, 3), isNull);
    expect(timetableRouteFor(entries, 4), isNull);
    expect(timetableRouteFor(entries, 5), 'C1');
  });

  test('a Constitution Hill pickup is not a timetable trip', () {
    final entries = [
      BoardEntry(action: 'Takes up from 433'),
      BoardEntry(
        action: 'Route',
        time: '17:05',
        location: 'Constitution Hill',
        route: '23',
      ),
      BoardEntry(
        action: 'Route',
        time: '17:50',
        location: 'Charlestown SC',
        route: '23',
      ),
    ];
    expect(timetableRouteFor(entries, 1), isNull);
    expect(timetableRouteFor(entries, 2), '23');
  });

  test('an Aston Quay pickup is not a timetable trip', () {
    final entries = [
      BoardEntry(action: 'Takes up from 50'),
      BoardEntry(
        action: 'Route',
        time: '16:15',
        location: 'A/Quay',
        route: '39A',
      ),
      BoardEntry(
        action: 'Route',
        time: '18:00',
        location: 'Ongar',
        route: '39A',
      ),
    ];
    expect(timetableRouteFor(entries, 1), isNull);
    expect(timetableRouteFor(entries, 2), '39A');
  });
}
