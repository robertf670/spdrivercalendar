import 'package:flutter/material.dart';
import 'package:spdrivercalendar/core/widgets/dialog_insets.dart';
import 'package:spdrivercalendar/features/statistics/utils/service_distance.dart';

/// Opens the full rough-distance list.
Future<void> showRouteDistances(BuildContext context) {
  return showDialog<void>(
    context: context,
    builder: (context) => const RouteDistancesDialog(),
  );
}

class RouteDistancesDialog extends StatelessWidget {
  const RouteDistancesDialog({super.key});

  @override
  Widget build(BuildContext context) {
    final screenH = MediaQuery.sizeOf(context).height;
    final contentH = (screenH - 220).clamp(240.0, screenH * 0.6);
    return AlertDialog(
      insetPadding: EdgeInsets.symmetric(
        horizontal: dialogHorizontalInset(context),
        vertical: 24,
      ),
      title: const Text('Rough distances'),
      content: SizedBox(
        width: double.maxFinite,
        height: contentH,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const _DistanceNote(),
            const SizedBox(height: 8),
            Expanded(
              child: FutureBuilder<ServiceDistanceTable>(
          future: ServiceDistanceTable.load(),
          builder: (context, snapshot) {
            if (snapshot.connectionState != ConnectionState.done) {
              return const Center(child: CircularProgressIndicator());
            }
            final rows = snapshot.data?.rows ?? const <RouteDistanceRow>[];
            if (rows.isEmpty) {
              return const Text('No distances are available.');
            }
            final grouped = <String, List<RouteDistanceRow>>{};
            for (final row in rows) {
              grouped.putIfAbsent(row.route, () => []).add(row);
            }
            return ListView(
              children: [
                for (final section in _sections)
                  _sectionTile(section, grouped),
              ],
            );
          },
        ),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Close'),
        ),
      ],
    );
  }
}

class _DistanceNote extends StatelessWidget {
  const _DistanceNote();

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.7);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(Icons.info_outline, size: 18, color: color),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            'Taken from the NTA GTFS feed. A full trip is the distance along the line from the first stop to the last.',
            style: TextStyle(fontSize: 12, color: color, height: 1.3),
          ),
        ),
      ],
    );
  }
}

const _sections = [
  _DistanceSection('Zone 1', ['39', '39A', 'C1', 'C2']),
  _DistanceSection('Zone 3', ['L58', 'L59']),
  _DistanceSection('Zone 4', ['23', '24']),
  _DistanceSection('Route 13', ['13']),
  _DistanceSection('99', ['99']),
  _DistanceSection('Universals', ['37', '38', 'C3', 'X25', 'X26', 'X28', 'X32']),
];

class _DistanceSection {
  const _DistanceSection(this.title, this.routes);

  final String title;
  final List<String> routes;
}

Widget _sectionTile(
  _DistanceSection section,
  Map<String, List<RouteDistanceRow>> grouped,
) {
  final routes = [
    for (final route in section.routes)
      if (grouped[route] != null) route,
  ];
  if (routes.isEmpty) return const SizedBox.shrink();
  if (routes.length == 1) {
    return _RouteTile(route: section.title, rows: grouped[routes.single]!);
  }
  return ExpansionTile(
    tilePadding: EdgeInsets.zero,
    childrenPadding: const EdgeInsets.only(left: 12),
    title: Text(
      section.title,
      style: const TextStyle(fontWeight: FontWeight.bold),
    ),
    children: [
      for (final route in routes)
        _RouteTile(route: route, rows: grouped[route]!),
    ],
  );
}

class _RouteTile extends StatelessWidget {
  const _RouteTile({required this.route, required this.rows});

  final String route;
  final List<RouteDistanceRow> rows;

  @override
  Widget build(BuildContext context) {
    return ExpansionTile(
      tilePadding: EdgeInsets.zero,
      childrenPadding: const EdgeInsets.only(left: 8, bottom: 8),
      title: Text(
        route,
        style: const TextStyle(fontWeight: FontWeight.w600),
      ),
      children: [for (final row in rows) _DistanceLine(row: row)],
    );
  }
}

class _DistanceLine extends StatelessWidget {
  const _DistanceLine({required this.row});

  final RouteDistanceRow row;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  row.headsign,
                  style: const TextStyle(fontSize: 12, color: Colors.grey),
                ),
                Text('${row.fromStop} → ${row.toStop}'),
                if (row.handover)
                  const Text(
                    'Handover',
                    style: TextStyle(
                      fontSize: 12,
                      fontStyle: FontStyle.italic,
                      color: Colors.grey,
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Text(
            formatServiceKm(row.tenths),
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}

