import 'package:flutter/material.dart';
import 'package:spdrivercalendar/features/statistics/utils/statistics_date_range.dart';

/// Week dropdown for work time. Each label shows the week and its hours,
/// for example Week 33 - 2026 and 41h 22m.
class WorkWeekPicker extends StatelessWidget {
  const WorkWeekPicker({
    super.key,
    required this.selected,
    required this.totals,
    required this.onChanged,
  });

  final WorkWeek selected;
  final Future<Map<WorkWeek, Duration>>? totals;
  final ValueChanged<WorkWeek> onChanged;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textStyle = Theme.of(context).textTheme.bodyMedium?.copyWith(
          color: colorScheme.onSurface,
        );

    return FutureBuilder<Map<WorkWeek, Duration>>(
      future: totals,
      builder: (context, snapshot) {
        final waiting = totals == null ||
            snapshot.connectionState == ConnectionState.waiting;
        if (waiting) {
          return const Center(
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: 12),
              child: SizedBox(
                width: 16,
                height: 16,
                child: CircularProgressIndicator(strokeWidth: 2),
              ),
            ),
          );
        }
        if (snapshot.hasError) {
          return Text(
            'Unable to total these weeks',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: colorScheme.error,
                ),
          );
        }

        final weeks = _weeksWithShifts(snapshot.data ?? const {});
        if (weeks.isEmpty) {
          return Text(
            'No shifts to show.',
            style: Theme.of(context).textTheme.bodyMedium,
          );
        }
        final shown = weeks.contains(selected) ? selected : _latest(weeks);
        final screenHeight = MediaQuery.sizeOf(context).height;
        final oneRow = MediaQuery.textScalerOf(context).scale(48);
        final preferred = screenHeight * 0.4;
        final capped = preferred > 240 ? 240.0 : preferred;
        final menuMaxHeight = capped < oneRow ? oneRow : capped;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: Theme.of(context).dividerColor,
                  width: 0.5,
                ),
              ),
              child: DropdownButton<WorkWeek>(
                value: shown,
                isExpanded: true,
                itemHeight: null,
                menuMaxHeight: menuMaxHeight,
                underline: const SizedBox(),
                style: textStyle,
                iconEnabledColor: colorScheme.primary,
                dropdownColor: colorScheme.surfaceContainerHighest,
                selectedItemBuilder: (context) {
                  return weeks.map((week) {
                    return _weekLine(week, snapshot.data![week]!, textStyle);
                  }).toList();
                },
                items: weeks.map((week) {
                  return DropdownMenuItem<WorkWeek>(
                    value: week,
                    child: _weekLine(week, snapshot.data![week]!, textStyle),
                  );
                }).toList(),
                onChanged: (week) {
                  if (week != null) onChanged(week);
                },
              ),
            ),
            const SizedBox(height: 8),
            Text(
              shown.rangeLabel,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ],
        );
      },
    );
  }

  static List<WorkWeek> _weeksWithShifts(Map<WorkWeek, Duration> totals) {
    final weeks = totals.entries
        .where((entry) => entry.value > Duration.zero)
        .map((entry) => entry.key)
        .toList();
    weeks.sort((a, b) {
      final year = b.year.compareTo(a.year);
      if (year != 0) return year;
      return a.number.compareTo(b.number);
    });
    return weeks;
  }

  /// Latest week in the newest year. The list is newest year first.
  static WorkWeek _latest(List<WorkWeek> weeks) {
    final newest = weeks.first.year;
    return weeks.lastWhere((week) => week.year == newest);
  }

  Widget _weekLine(WorkWeek week, Duration total, TextStyle? style) {
    return Row(
      children: [
        Expanded(
          child: Text(
            week.label,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: style,
          ),
        ),
        const SizedBox(width: 8),
        Text(
          _formatDuration(total),
          maxLines: 1,
          style: style?.copyWith(
            fontWeight: FontWeight.bold,
            color: Colors.blue,
          ),
        ),
      ],
    );
  }

  static String _formatDuration(Duration duration) {
    final hours = duration.inHours;
    final minutes = duration.inMinutes.remainder(60);
    return '${hours}h ${minutes.toString().padLeft(2, '0')}m';
  }
}
