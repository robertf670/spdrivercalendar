import 'package:flutter/material.dart';
import 'package:spdrivercalendar/features/statistics/utils/service_distance.dart';
import 'package:spdrivercalendar/features/statistics/widgets/route_distances_dialog.dart';
import 'package:spdrivercalendar/theme/app_theme.dart';

class ServiceDistanceCard extends StatelessWidget {
  const ServiceDistanceCard({super.key, required this.totals});

  final Future<Map<String, int>> totals;

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Map<String, int>>(
      future: totals,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: 40),
              child: CircularProgressIndicator(),
            ),
          );
        }
        if (snapshot.hasError) {
          return const Center(
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: 40),
              child: Text('Error calculating service distance'),
            ),
          );
        }
        final stats = snapshot.data ?? const <String, int>{};
        const rows = [
          ('This Week', 'thisWeek', Icons.calendar_today, Colors.blue),
          ('Last Week', 'lastWeek', Icons.arrow_back, Colors.green),
          ('This Month', 'thisMonth', Icons.calendar_month, Colors.orange),
          ('Last Month', 'lastMonth', Icons.arrow_back_ios, Colors.purple),
          ('This Year', 'thisYear', Icons.date_range, Colors.teal),
          ('Last Year', 'lastYear', Icons.history, Colors.indigo),
        ];
        return Card(
          elevation: 2,
          margin: const EdgeInsets.symmetric(vertical: 8),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppTheme.borderRadius),
          ),
          child: Column(
            children: [
              for (var i = 0; i < rows.length; i++) ...[
                if (i > 0) const Divider(height: 1),
                _row(
                  rows[i].$1,
                  formatServiceKm(stats[rows[i].$2] ?? 0),
                  rows[i].$3,
                  rows[i].$4,
                ),
              ],
              Align(
                alignment: Alignment.centerLeft,
                child: TextButton(
                  onPressed: () => showRouteDistances(context),
                  child: const Text('View rough distances'),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _row(String title, String value, IconData icon, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Icon(icon, color: color, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              title,
              style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
            ),
          ),
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              value,
              style: TextStyle(
                color: color,
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
