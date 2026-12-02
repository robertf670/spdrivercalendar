import 'package:flutter/material.dart';
import 'package:spdrivercalendar/theme/app_theme.dart';

/// Switches for hiding a year from the work-time week list.
class WorkTimeYearSettings extends StatelessWidget {
  const WorkTimeYearSettings({
    super.key,
    required this.years,
    required this.hiddenYears,
    required this.onYearShown,
  });

  final Set<int> years;
  final Set<int> hiddenYears;
  final ValueChanged<({int year, bool shown})> onYearShown;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final sorted = years.toList()..sort((a, b) => b.compareTo(a));
    final pad = MediaQuery.sizeOf(context).width < 350 ? 12.0 : 16.0;

    return Card(
      margin: const EdgeInsets.symmetric(vertical: 4.0),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppTheme.borderRadius),
      ),
      child: Padding(
        padding: EdgeInsets.fromLTRB(pad, pad, pad, 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.date_range, color: theme.colorScheme.primary),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Work Time Statistics',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              'Hide a year when the week list is too long.',
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurface.withValues(alpha: 0.75),
              ),
            ),
            const SizedBox(height: 8),
            if (sorted.isEmpty)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Text(
                  'No shifts to hide yet.',
                  style: theme.textTheme.bodyMedium,
                ),
              )
            else
              for (final year in sorted)
                _YearSwitch(
                  year: year,
                  shown: !hiddenYears.contains(year),
                  onChanged: (shown) => onYearShown((year: year, shown: shown)),
                ),
          ],
        ),
      ),
    );
  }
}

class _YearSwitch extends StatelessWidget {
  const _YearSwitch({
    required this.year,
    required this.shown,
    required this.onChanged,
  });

  final int year;
  final bool shown;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: const BoxConstraints(minHeight: 48),
      child: Row(
        children: [
          Expanded(
            child: Text(
              'Show $year',
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          Switch(
            value: shown,
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }
}
