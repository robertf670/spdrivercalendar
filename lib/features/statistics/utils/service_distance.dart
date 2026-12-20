import 'package:flutter/services.dart';
import 'package:spdrivercalendar/models/universal_board.dart';

/// One line from the rough distance list.
class RouteDistanceRow {
  const RouteDistanceRow({
    required this.route,
    required this.headsign,
    required this.handover,
    required this.fromStop,
    required this.toStop,
    required this.tenths,
  });

  final String route;
  final String headsign;
  final bool handover;
  final String fromStop;
  final String toStop;
  final int tenths;
}

/// Kilometres for one direction of a route, in tenths.
class _Direction {
  const _Direction({
    required this.start,
    required this.end,
    required this.fullTenths,
    this.relief,
    this.handoverTenths,
  });

  final String start;
  final String end;
  final int fullTenths;
  final String? relief;
  final int? handoverTenths;
}

/// Representative in-service distances. A special, or a stop this table does
/// not know, is left out.
class ServiceDistanceTable {
  ServiceDistanceTable._(this._byRoute, this.rows);

  final Map<String, List<_Direction>> _byRoute;

  /// Every distance in the source file, in file order.
  final List<RouteDistanceRow> rows;

  static ServiceDistanceTable? _cached;

  static Future<ServiceDistanceTable> load() async {
    final cached = _cached;
    if (cached != null) return cached;
    final raw = await rootBundle.loadString('assets/route_distances.csv');
    final table = parse(raw);
    _cached = table;
    return table;
  }

  static ServiceDistanceTable parse(String csv) {
    final byRoute = <String, List<_DirectionBuilder>>{};
    final rows = <RouteDistanceRow>[];
    for (final line in csv.split(RegExp(r'\r?\n'))) {
      final trimmed = line.trim();
      if (trimmed.isEmpty || trimmed.startsWith('#') || trimmed.startsWith('route,')) {
        continue;
      }
      final cells = trimmed.split(',');
      if (cells.length < 6) continue;
      final route = cells[0].trim();
      final legType = cells[2].trim();
      final fromStop = cells[3].trim();
      final toStop = cells[4].trim();
      final from = placeToken(fromStop);
      final to = placeToken(toStop);
      final tenths = _tenths(cells[5]);
      if (route.isEmpty || tenths == null || fromStop.isEmpty || toStop.isEmpty) {
        continue;
      }
      rows.add(
        RouteDistanceRow(
          route: route,
          headsign: cells[1].trim(),
          handover: legType == 'handover',
          fromStop: fromStop,
          toStop: toStop,
          tenths: tenths,
        ),
      );
      if (from == null || to == null) continue;
      final builders = byRoute.putIfAbsent(route, () => []);
      final headsign = cells[1].trim();
      final builder = builders.cast<_DirectionBuilder?>().firstWhere(
            (item) => item!.headsign == headsign,
            orElse: () => null,
          ) ??
          _DirectionBuilder(headsign);
      if (!builders.contains(builder)) builders.add(builder);
      if (legType == 'handover') {
        builder.relief = to;
        builder.handoverTenths = tenths;
        builder.start ??= from;
      } else {
        builder.start = from;
        builder.end = to;
        builder.fullTenths = tenths;
      }
    }

    return ServiceDistanceTable._(
      {
        for (final entry in byRoute.entries)
          entry.key: [
            for (final builder in entry.value)
              if (builder.start != null &&
                  builder.end != null &&
                  builder.fullTenths != null)
                builder.build(),
          ],
      },
      rows,
    );
  }

  /// Distance for a passenger leg, or null when it is not a known in-service trip.
  int? legTenths(String route, String fromPlace, String toPlace) {
    final from = placeToken(fromPlace);
    final to = placeToken(toPlace);
    if (from == null || to == null || from == 'garage' || to == 'garage') {
      return null;
    }
    final directions = _byRoute[route.trim()];
    if (directions == null) return null;
    for (final direction in directions) {
      if (from == direction.start && to == direction.end) {
        return direction.fullTenths;
      }
      final relief = direction.relief;
      final handover = direction.handoverTenths;
      if (relief == null || handover == null) continue;
      if (from == direction.start && to == relief) return handover;
      if (from == relief && to == direction.end) {
        return direction.fullTenths - handover;
      }
    }
    return null;
  }

  /// In-service distance for [sections]. [onlySection] limits a half duty.
  int boardTenths(List<BoardSection> sections, {String? onlySection}) {
    final chosen = onlySection == null
        ? sections
        : sections.where((section) => section.type == onlySection).toList();
    final moves = <_Move>[
      for (final section in chosen) ..._moves(section.entries),
    ];
    final fallback = _firstRoute(sections);
    String? previous;
    for (final move in moves) {
      if (move.route != null) {
        previous = move.route;
      } else if (move.leaves && !move.special) {
        move.route = previous;
      }
    }
    String? upcoming;
    for (var i = moves.length - 1; i >= 0; i--) {
      final move = moves[i];
      if (move.route != null) {
        upcoming = move.route;
      } else if (move.leaves && !move.special) {
        move.route = upcoming ?? fallback;
      }
    }

    var total = 0;
    for (var i = 0; i < moves.length - 1; i++) {
      final from = moves[i];
      if (!from.leaves || from.special) continue;
      final to = moves[i + 1];
      if (placeToken(to.place) == 'garage') continue;
      final route = from.route;
      if (route == null) continue;
      final leg = legTenths(route, from.place, to.place);
      if (leg != null) total += leg;
    }
    return total;
  }
}

class _DirectionBuilder {
  _DirectionBuilder(this.headsign);

  final String headsign;
  String? start;
  String? end;
  String? relief;
  int? fullTenths;
  int? handoverTenths;

  _Direction build() {
    return _Direction(
      start: start!,
      end: end!,
      fullTenths: fullTenths!,
      relief: relief,
      handoverTenths: handoverTenths,
    );
  }
}

class _Move {
  _Move({
    required this.place,
    required this.leaves,
    required this.special,
    this.route,
  });

  final String place;
  final bool leaves;
  final bool special;
  String? route;
}

List<_Move> _moves(List<BoardEntry> entries) {
  final moves = <_Move>[];
  for (final entry in entries) {
    final action = entry.action.trim();
    if (action == 'Report' || action == 'Break' || action == 'Finish') continue;
    if (action == 'Depart Garage' || action == 'SPL') {
      moves.add(_Move(
        place: entry.location ?? 'Garage',
        leaves: true,
        special: true,
      ));
      continue;
    }
    if (action == 'Route') {
      final place = entry.location ?? '';
      if (place.isEmpty) continue;
      moves.add(_Move(
        place: place,
        route: entry.route,
        leaves: true,
        special: placeToken(place) == 'garage',
      ));
      continue;
    }
    if (action == 'Arrive') {
      final place = entry.location ?? '';
      if (place.isEmpty) continue;
      moves.add(_Move(
        place: place,
        leaves: false,
        special: placeToken(place) == 'garage',
      ));
      continue;
    }
    final time = entry.time?.trim() ?? '';
    if (time.isEmpty) continue;
    final place = (entry.location ?? action).trim();
    if (place.isEmpty) continue;
    moves.add(_Move(
      place: place,
      route: entry.route,
      leaves: true,
      special: placeToken(place) == 'garage',
    ));
  }
  return moves;
}

String? _firstRoute(List<BoardSection> sections) {
  for (final section in sections) {
    for (final entry in section.entries) {
      final route = entry.route?.trim() ?? '';
      if (route.isNotEmpty) return route;
    }
  }
  return null;
}

int? _tenths(String raw) {
  final value = double.tryParse(raw.trim());
  if (value == null) return null;
  return (value * 10).round();
}

/// `84.6 km` from tenths.
String formatServiceKm(int tenths) {
  final sign = tenths < 0 ? '-' : '';
  final absolute = tenths.abs();
  return '$sign${absolute ~/ 10}.${absolute % 10} km';
}

/// A board place, reduced to the stop used in the distance table.
String? placeToken(String place) {
  final key = place
      .toLowerCase()
      .replaceAll(RegExp(r'[^a-z0-9]+'), ' ')
      .trim();
  if (key.isEmpty) return null;
  return _placeTokens[key];
}

const _placeTokens = {
  'grange castle': 'grange',
  'takeda': 'grange',
  'mountjoy square': 'mountjoy',
  'mountjoy square south': 'mountjoy',
  'mountjoy': 'mountjoy',
  'charlestown': 'charlestown',
  'charlestown sc': 'charlestown',
  'charlestown shopping centre': 'charlestown',
  'lanesborough park': 'charlestown',
  'merrion square': 'merrion',
  'merrion square south': 'merrion',
  'dublin airport': 'airport',
  'dublin airport zone 11': 'airport',
  'constitution hill': 'constitution hill',
  'broadstone': 'broadstone',
  'ongar': 'ongar',
  'ongar square': 'ongar',
  'delhurst': 'ongar',
  'hansfield road': 'ongar',
  'hansfield': 'ongar',
  'belfield': 'belfield',
  'ucd': 'belfield',
  'ucd belfield': 'belfield',
  'ucd glenomena': 'belfield',
  'baggot street': 'baggot',
  'baggot street lower': 'baggot',
  'wilton terrace': 'baggot',
  'blanchardstown sc': 'blanchardstown',
  'blanchardstown centre': 'blanchardstown',
  'damastown': 'damastown',
  'damastown ibm': 'damastown',
  'salesian college': 'salesian',
  'castletown': 'castletown',
  'hewlett packard': 'castletown',
  'maynooth': 'maynooth',
  'kingsbury': 'maynooth',
  'kingsbry': 'maynooth',
  'hayfield': 'maynooth',
  'ringsend': 'ringsend',
  'ringsend road': 'ringsend',
  'visitor centre': 'visitor centre',
  'aston quay': 'aston quay',
  'a quay': 'aston quay',
  'bachelors walk': 'bachelors walk',
  'b walk': 'bachelors walk',
  'adamstown': 'adamstown',
  'adamstown station': 'adamstown',
  'adamstown stn': 'adamstown',
  'sandymount': 'sandymount',
  'st johns church': 'sandymount',
  'st john s church': 'sandymount',
  'burlington road': 'burlington',
  'burlington': 'burlington',
  'mespil hotel': 'burlington',
  'mespil': 'burlington',
  'hazelhatch': 'hazelhatch',
  'hazelhatch station': 'hazelhatch',
  'river forest': 'river forest',
  'riverforest': 'river forest',
  'garage': 'garage',
  'phibsboro garage': 'garage',
  'phibs garage': 'garage',
  'departs garage': 'garage',
};
