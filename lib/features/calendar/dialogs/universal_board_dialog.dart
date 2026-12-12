import 'package:flutter/material.dart';
import 'package:spdrivercalendar/features/calendar/widgets/board_share_button.dart';
import 'package:spdrivercalendar/features/calendar/widgets/universal_board_timeline.dart';
import 'package:spdrivercalendar/models/universal_board.dart';
import 'package:spdrivercalendar/services/zone_board_service.dart';

/// Opens [shift]'s board for [date], on top of the board that linked to it.
Future<void> openDutyBoardDialog({
  required BuildContext context,
  required String shift,
  DateTime? date,
}) async {
  final when = date ?? DateTime.now();
  final linked = await ZoneBoardService.getBoardForDuty(
    dutyTitle: shift,
    date: when,
  );
  if (!context.mounted) return;
  if (linked == null || linked.sections.isEmpty) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('No board for $shift')),
    );
    return;
  }
  await showDialog<void>(
    context: context,
    builder: (_) => UniversalBoardDialog(
      board: linked,
      serviceDate: when,
    ),
  );
}

/// Presentation dialog for a [UniversalBoard] timeline.
class UniversalBoardDialog extends StatelessWidget {
  const UniversalBoardDialog({
    super.key,
    required this.board,
    this.focusSection,
    this.serviceDate,
  });

  final UniversalBoard board;

  /// `firstHalf` or `secondHalf` when an overtime half should open there.
  final String? focusSection;

  /// The day this board is for, so a departure opens that day's timetable.
  final DateTime? serviceDate;

  Map<String, double> _getResponsiveSizes(BuildContext context) {
    final screenWidth = MediaQuery.sizeOf(context).width;
    if (screenWidth < 350) {
      return {
        'padding': 12.0,
        'headerHPad': 12.0,
        'headerVPad': 14.0,
        'maxWidthFactor': 0.96,
        'maxHeightFactor': 0.9,
      };
    } else if (screenWidth < 400) {
      return {
        'padding': 16.0,
        'headerHPad': 16.0,
        'headerVPad': 16.0,
        'maxWidthFactor': 0.95,
        'maxHeightFactor': 0.88,
      };
    }
    return {
      'padding': 20.0,
      'headerHPad': 20.0,
      'headerVPad': 18.0,
      'maxWidthFactor': 0.95,
      'maxHeightFactor': 0.85,
    };
  }

  @override
  Widget build(BuildContext context) {
    final sizes = _getResponsiveSizes(context);
    final screenWidth = MediaQuery.sizeOf(context).width;
    final screenHeight = MediaQuery.sizeOf(context).height;

    return Dialog(
      insetPadding: EdgeInsets.symmetric(
        horizontal: screenWidth < 350 ? 8 : 24,
        vertical: 24,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      child: Container(
        constraints: BoxConstraints(
          maxWidth: screenWidth * sizes['maxWidthFactor']!,
          maxHeight: screenHeight * sizes['maxHeightFactor']!,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: sizes['headerHPad']!,
                vertical: sizes['headerVPad']!,
              ),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primary,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(20),
                  topRight: Radius.circular(20),
                ),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Board ${board.shift}',
                          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            color: Theme.of(context).colorScheme.onPrimary,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 0.5,
                          ),
                        ),
                        if (board.duty != null) ...[
                          const SizedBox(height: 4),
                          Text(
                            'Duty ${board.duty}',
                            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: Theme.of(context)
                                  .colorScheme
                                  .onPrimary
                                  .withValues(alpha: 0.9),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                  BoardShareButton(
                    board: board,
                    color: Theme.of(context).colorScheme.onPrimary,
                  ),
                  IconButton(
                    icon: Icon(
                      Icons.close,
                      color: Theme.of(context).colorScheme.onPrimary,
                    ),
                    onPressed: () {
                      if (Navigator.of(context).canPop()) {
                        Navigator.of(context).pop();
                      }
                    },
                  ),
                ],
              ),
            ),
            Expanded(
              child: UniversalBoardTimeline(
                board: board,
                padding: EdgeInsets.all(sizes['padding']!),
                focusSection: focusSection,
                serviceDate: serviceDate,
                onOpenLinkedDuty: (shift) {
                  openDutyBoardDialog(
                    context: context,
                    shift: shift,
                    date: serviceDate,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
