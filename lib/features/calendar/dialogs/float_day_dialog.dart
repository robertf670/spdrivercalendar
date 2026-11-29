import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:spdrivercalendar/core/widgets/dialog_insets.dart';
import 'package:spdrivercalendar/features/calendar/utils/float_day.dart';

/// Picks a float shift, or clears one. An empty result means clear.
class FloatDayDialog extends StatelessWidget {
  const FloatDayDialog({super.key, this.current});

  final String? current;

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.sizeOf(context).width;
    final inset = dialogHorizontalInset(context);
    final contentWidth = math.min(screenWidth - (inset * 2) - 32, 500.0);

    return AlertDialog(
      insetPadding: EdgeInsets.symmetric(
        horizontal: inset,
        vertical: screenWidth < 350 ? 16 : 24,
      ),
      contentPadding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
      title: const Text('Float'),
      content: SizedBox(
        width: contentWidth,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'You know the shift, but not the duty or the zone yet.',
              ),
              const SizedBox(height: 8),
              for (final type in FloatShift.values)
                TextButton(
                  onPressed: () => Navigator.of(context).pop(type),
                  style: TextButton.styleFrom(
                    minimumSize: const Size(48, 48),
                    alignment: Alignment.centerLeft,
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                  ),
                  child: Text(
                    FloatShift.label(type)!,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              if (current != null)
                TextButton(
                  onPressed: () => Navigator.of(context).pop(''),
                  style: TextButton.styleFrom(
                    minimumSize: const Size(48, 48),
                    alignment: Alignment.centerLeft,
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    foregroundColor: Theme.of(context).colorScheme.error,
                  ),
                  child: const Text('Clear float'),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
