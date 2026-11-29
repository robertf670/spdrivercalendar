import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:spdrivercalendar/core/widgets/dialog_insets.dart';
import 'package:spdrivercalendar/features/calendar/dialogs/nights_rest_day_dialog.dart';
import 'package:spdrivercalendar/features/calendar/utils/marked_in_status.dart';
import 'package:spdrivercalendar/features/calendar/utils/marked_in_zone_options.dart';
import 'package:spdrivercalendar/features/calendar/widgets/dialog_action_layout.dart';

/// Choice from the first-run marked-in step.
class MarkedInSetupResult {
  const MarkedInSetupResult({
    required this.status,
    this.zone = 'Zone 1',
    this.nightsWeekIndex,
  });

  final String status;
  final String zone;
  final int? nightsWeekIndex;
}

/// Asks spare or marked in. Marked in then picks a status and, when needed, a zone.
class MarkedInSetupDialog extends StatefulWidget {
  const MarkedInSetupDialog({
    super.key,
    this.jamestownEnabled = false,
  });

  final bool jamestownEnabled;

  @override
  State<MarkedInSetupDialog> createState() => _MarkedInSetupDialogState();
}

class _MarkedInSetupDialogState extends State<MarkedInSetupDialog> {
  var _askingDetails = false;
  var _status = MarkedInStatus.shift;
  var _zone = 'Zone 1';
  int? _nightsWeekIndex;

  Future<void> _selectStatus(String? next) async {
    if (next == null || next == _status) return;
    if (next == MarkedInStatus.nights) {
      final picked = await showDialog<int>(
        context: context,
        builder: (context) => NightsRestDayDialog(
          initialWeekIndex: _nightsWeekIndex ?? 0,
        ),
      );
      if (picked == null || !mounted) return;
      setState(() {
        _status = next;
        _nightsWeekIndex = picked;
      });
      return;
    }
    setState(() => _status = next);
  }

  void _save() {
    Navigator.of(context).pop(
      MarkedInSetupResult(
        status: _status,
        zone: _zone,
        nightsWeekIndex: _nightsWeekIndex,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.sizeOf(context).width;
    final inset = dialogHorizontalInset(context);
    final contentWidth = math.min(screenWidth - (inset * 2) - 32, 500.0);
    final theme = Theme.of(context);

    return PopScope(
      canPop: false,
      child: AlertDialog(
        insetPadding: EdgeInsets.symmetric(
          horizontal: inset,
          vertical: screenWidth < 350 ? 16 : 24,
        ),
        contentPadding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
        title: const Text('Marked in status'),
        content: SizedBox(
          width: contentWidth,
          child: SingleChildScrollView(
            child: _askingDetails
                ? _details(theme)
                : _choice(),
          ),
        ),
        actions: _askingDetails
            ? [
                dialogFooterActions(
                  children: [
                    TextButton(
                      onPressed: () => setState(() => _askingDetails = false),
                      child: const Text('Back'),
                    ),
                    FilledButton(
                      onPressed: _save,
                      child: const Text('Save'),
                    ),
                  ],
                ),
              ]
            : null,
      ),
    );
  }

  Widget _choice() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Text('Are you marked in or spare?'),
        const SizedBox(height: 8),
        _choiceButton('Spare', () {
          Navigator.of(context).pop(
            const MarkedInSetupResult(status: MarkedInStatus.spare),
          );
        }),
        _choiceButton('Marked In', () {
          setState(() => _askingDetails = true);
        }),
      ],
    );
  }

  Widget _details(ThemeData theme) {
    final zones = markedInZoneOptions(
      jamestownEnabled: widget.jamestownEnabled,
      currentZone: _zone,
    );
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text('Status', style: theme.textTheme.titleSmall),
        const SizedBox(height: 8),
        DropdownButtonFormField<String>(
          isExpanded: true,
          value: _status,
          decoration: _fieldDecoration(),
          items: [
            for (final status in MarkedInStatus.statusOptions)
              if (status != MarkedInStatus.spare)
                DropdownMenuItem(value: status, child: Text(status)),
          ],
          onChanged: _selectStatus,
        ),
        if (MarkedInStatus.needsZone(_status)) ...[
          const SizedBox(height: 16),
          Text('Zone', style: theme.textTheme.titleSmall),
          const SizedBox(height: 8),
          DropdownButtonFormField<String>(
            isExpanded: true,
            value: zones.contains(_zone) ? _zone : zones.first,
            decoration: _fieldDecoration(),
            items: [
              for (final zone in zones)
                DropdownMenuItem(value: zone, child: Text(zone)),
            ],
            onChanged: (value) {
              if (value == null) return;
              setState(() => _zone = value);
            },
          ),
        ],
      ],
    );
  }

  InputDecoration _fieldDecoration() {
    return InputDecoration(
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
    );
  }
}

Widget _choiceButton(String label, VoidCallback onPressed) {
  return TextButton(
    onPressed: onPressed,
    style: TextButton.styleFrom(
      minimumSize: const Size(48, 48),
      alignment: Alignment.centerLeft,
      padding: const EdgeInsets.symmetric(horizontal: 8),
    ),
    child: Text(label, maxLines: 2, overflow: TextOverflow.ellipsis),
  );
}
