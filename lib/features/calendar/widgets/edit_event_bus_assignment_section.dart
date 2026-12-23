import 'package:flutter/material.dart';
import 'package:spdrivercalendar/features/calendar/services/shift_service.dart';
import 'package:spdrivercalendar/features/calendar/utils/spare_shift_duties.dart';
import 'package:spdrivercalendar/models/event.dart';
import 'package:spdrivercalendar/theme/app_theme.dart';
import 'package:spdrivercalendar/features/bus_reports/bus_report_key.dart';
import 'package:spdrivercalendar/features/bus_reports/bus_report_row_actions.dart';
import 'package:spdrivercalendar/features/calendar/widgets/bus_icon_action.dart';
import 'package:spdrivercalendar/features/calendar/utils/overtime_board_section.dart';

/// Bus assignment controls for the Edit Event dialog.
///
/// Persistence and dialog reopen stay with the caller via
/// [onBusAssignmentChanged].
class EditEventBusAssignmentSection extends StatelessWidget {
  const EditEventBusAssignmentSection({
    super.key,
    required this.event,
    required this.isTrackingBus,
    required this.onTrackBus,
    required this.onBusAssignmentChanged,
  });

  final Event event;
  final bool Function(String? busNumber) isTrackingBus;
  final Future<void> Function(String busNumber) onTrackBus;
  final Future<void> Function(Event oldEvent, Event updatedEvent)
      onBusAssignmentChanged;

  @override
  Widget build(BuildContext context) {
    if (!((event.isWorkShift && !event.title.startsWith('BusCheck')) ||
        SpareShiftDuties.hasFullDuties(event))) {
      return const SizedBox.shrink();
    }

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
              const Divider(),
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Theme.of(context).brightness == Brightness.dark
                      ? Theme.of(context).cardColor
                      : Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(8),
                  border: Theme.of(context).brightness == Brightness.dark
                      ? Border.all(color: Theme.of(context).dividerColor)
                      : null,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.directions_bus, size: 20, color: AppTheme.primaryColor),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            'Bus Assignment',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                              color: Theme.of(context).textTheme.bodyLarge?.color,
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    if (event.firstHalfBus != null || event.secondHalfBus != null) ...[
                      if (event.firstHalfBus != null ||
                          (titleUsesSingleBus(event.title) &&
                              event.secondHalfBus != null))
                        FutureBuilder<String?>(
                          future: ShiftService.getBreakTime(event),
                          builder: (context, snapshot) {
                            final screenWidth = MediaQuery.of(context).size.width;
                            final isSmallScreen = screenWidth < 350;
                            final textFontSize = isSmallScreen ? 12.0 : 14.0;
                            final containerPadding = isSmallScreen ? 6.0 : 8.0;
                            final checkIconSize = isSmallScreen ? 14.0 : 16.0;
                            final shownBus =
                                event.firstHalfBus ?? event.secondHalfBus;
                            
                            return Container(
                              padding: EdgeInsets.symmetric(horizontal: containerPadding, vertical: containerPadding * 0.75),
                              decoration: BoxDecoration(
                                color: Theme.of(context).brightness == Brightness.dark
                                    ? Theme.of(context).cardColor.withValues(alpha: 0.5)
                                    : Colors.white,
                                borderRadius: BorderRadius.circular(6),
                                border: Border.all(
                                  color: Theme.of(context).brightness == Brightness.dark
                                      ? Theme.of(context).dividerColor
                                      : Colors.grey.shade300,
                                ),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Row(
                                    children: [
                                      Icon(Icons.check_circle, size: checkIconSize, color: Colors.green),
                                      SizedBox(width: isSmallScreen ? 4 : 8),
                                      Expanded(
                                        child: Text(
                                          titleUsesSingleBus(event.title)
                                              ? 'Assigned Bus: ${event.firstHalfBus ?? event.secondHalfBus}'
                                              : '1: ${event.firstHalfBus}',
                                          style: TextStyle(
                                            fontSize: textFontSize,
                                            color: Theme.of(context).textTheme.bodyMedium?.color,
                                          ),
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                    ],
                                  ),
                                  Row(
                                    children: [
                                      Expanded(
                                        child: BusIconAction(
                                          tooltip: 'Track $shownBus',
                                          icon: Icons.near_me,
                                          loading: isTrackingBus(shownBus),
                                          onPressed: () => onTrackBus(shownBus!),
                                        ),
                                      ),
                                      Expanded(
                                        child: BusIconAction(
                                          tooltip: 'Change bus',
                                          icon: Icons.swap_horiz,
                                          color: Colors.orange,
                                          onPressed: () async {
                                          // Show the bus assignment dialog
                                          final singleBus = titleUsesSingleBus(event.title);
                                          final hasCurrentBus = shownBus != null && shownBus.isNotEmpty;
                                      final TextEditingController controller = TextEditingController(text: shownBus ?? '');
                                      final result = await showDialog<String>(
                                        context: context,
                                        builder: (context) => AlertDialog(
                                          title: Text(singleBus
                                              ? (hasCurrentBus ? 'Change Bus' : 'Add Bus')
                                              : (hasCurrentBus ? 'Change First Half Bus' : 'Add First Half Bus')),
                                          content: Column(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              if (hasCurrentBus)
                                                Padding(
                                                  padding: const EdgeInsets.only(bottom: 8.0),
                                                  child: Text(
                                                    'Current: $shownBus',
                                                    style: TextStyle(
                                                      fontWeight: FontWeight.w500,
                                                      color: Colors.grey[700],
                                                    ),
                                                  ),
                                                ),
                                              TextField(
                                                controller: controller,
                                                decoration: const InputDecoration(
                                                  hintText: 'Enter bus number (e.g. PA155)',
                                                  labelText: 'Bus Number',
                                                ),
                                                textCapitalization: TextCapitalization.characters,
                                                autofocus: true,
                                              ),
                                            ],
                                          ),
                                          actions: [
                                            TextButton(
                                              onPressed: () => Navigator.of(context).pop(),
                                              child: const Text('Cancel'),
                                            ),
                                            TextButton(
                                              onPressed: () {
                                                String busNumber = controller.text.trim().toUpperCase();
                                                busNumber = busNumber.replaceAll(' ', '');
                                                if (busNumber.isNotEmpty) {
                                                  Navigator.of(context).pop(busNumber);
                                                }
                                              },
                                              child: Text(hasCurrentBus ? 'Change' : 'Add'),
                                            ),
                                          ],
                                        ),
                                      );
                                      
                                      if (result != null) {
                                        final oldEvent = event.detachedCopy();
                                        final updatedEvent = event.detachedCopy();
                                        if (titleUsesSingleBus(event.title)) {
                                          updatedEvent.changeBusForSingleShift(result);
                                        } else {
                                          updatedEvent.changeBusForFirstHalf(result);
                                        }
                                        
                                        // Save the updated event
                                        await onBusAssignmentChanged(oldEvent, updatedEvent);
                                      }
                                    },
                                        ),
                                      ),
                                    Expanded(
                                      child: BusIconAction(
                                        tooltip: 'Remove bus',
                                        icon: Icons.delete_outline,
                                        color: Colors.red,
                                        onPressed: () async {
                                          final oldEvent = event.detachedCopy();
                                          final updatedEvent = event.detachedCopy();
                                          if (titleUsesSingleBus(event.title)) {
                                            updatedEvent.removeBusForSingleShift();
                                          } else {
                                            updatedEvent.removeBusForFirstHalf();
                                          }
                                          
                                          // Save the updated event
                                          await onBusAssignmentChanged(oldEvent, updatedEvent);
                                        },
                                      ),
                                    ),
                                    ],
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                      if (titleUsesSingleBus(event.title)
                          ? ((event.firstHalfBus ?? event.secondHalfBus) != null &&
                              (event.firstHalfBus ?? event.secondHalfBus)!.isNotEmpty)
                          : (event.firstHalfBus != null &&
                              event.firstHalfBus!.isNotEmpty))
                        BusReportRowActions(
                          busNumber: titleUsesSingleBus(event.title)
                              ? (event.firstHalfBus ?? event.secondHalfBus)!
                              : event.firstHalfBus!,
                          date: event.startDate,
                          slot: titleUsesSingleBus(event.title)
                              ? BusReportSlot.full
                              : BusReportSlot.first,
                        ),
                      if (event.firstHalfBus != null && event.secondHalfBus != null)
                        const SizedBox(height: 4),
                      if (event.secondHalfBus != null &&
                          !titleUsesSingleBus(event.title))
                        FutureBuilder<String?>(
                          future: ShiftService.getBreakTime(event),
                          builder: (context, snapshot) {
                            final screenWidth = MediaQuery.of(context).size.width;
                            final isSmallScreen = screenWidth < 350;
                            final textFontSize = isSmallScreen ? 12.0 : 14.0;
                            final containerPadding = isSmallScreen ? 6.0 : 8.0;
                            final checkIconSize = isSmallScreen ? 14.0 : 16.0;
                            
                            return Container(
                              padding: EdgeInsets.symmetric(horizontal: containerPadding, vertical: containerPadding * 0.75),
                              decoration: BoxDecoration(
                                color: Theme.of(context).brightness == Brightness.dark
                                    ? Theme.of(context).cardColor.withValues(alpha: 0.5)
                                    : Colors.white,
                                borderRadius: BorderRadius.circular(6),
                                border: Border.all(
                                  color: Theme.of(context).brightness == Brightness.dark
                                      ? Theme.of(context).dividerColor
                                      : Colors.grey.shade300,
                                ),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Row(
                                    children: [
                                      Icon(Icons.check_circle, size: checkIconSize, color: Colors.green),
                                      SizedBox(width: isSmallScreen ? 4 : 8),
                                      Expanded(
                                        child: Text(
                                          event.title.contains('(OT)') ? 'Assigned Bus: ${event.secondHalfBus}' : '2: ${event.secondHalfBus}',
                                          style: TextStyle(
                                            fontSize: textFontSize,
                                            color: Theme.of(context).textTheme.bodyMedium?.color,
                                          ),
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                    ],
                                  ),
                                  Row(
                                    children: [
                                      Expanded(
                                        child: BusIconAction(
                                          tooltip: 'Track ${event.secondHalfBus}',
                                          icon: Icons.near_me,
                                          loading: isTrackingBus(event.secondHalfBus),
                                          onPressed: () => onTrackBus(event.secondHalfBus!),
                                        ),
                                      ),
                                      Expanded(
                                        child: BusIconAction(
                                          tooltip: 'Change bus',
                                          icon: Icons.swap_horiz,
                                          color: Colors.orange,
                                          onPressed: () async {
                                          // Show the bus assignment dialog
                                          final hasCurrentBus = event.secondHalfBus != null && event.secondHalfBus!.isNotEmpty;
                                      final TextEditingController controller = TextEditingController(text: event.secondHalfBus ?? '');
                                      final result = await showDialog<String>(
                                        context: context,
                                        builder: (context) => AlertDialog(
                                          title: Text(hasCurrentBus ? 'Change Second Half Bus' : 'Add Second Half Bus'),
                                          content: Column(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              if (hasCurrentBus)
                                                Padding(
                                                  padding: const EdgeInsets.only(bottom: 8.0),
                                                  child: Text(
                                                    'Current: ${event.secondHalfBus}',
                                                    style: TextStyle(
                                                      fontWeight: FontWeight.w500,
                                                      color: Colors.grey[700],
                                                    ),
                                                  ),
                                                ),
                                              TextField(
                                                controller: controller,
                                                decoration: const InputDecoration(
                                                  hintText: 'Enter bus number (e.g. PA155)',
                                                  labelText: 'Bus Number',
                                                ),
                                                textCapitalization: TextCapitalization.characters,
                                                autofocus: true,
                                              ),
                                            ],
                                          ),
                                          actions: [
                                            TextButton(
                                              onPressed: () => Navigator.of(context).pop(),
                                              child: const Text('Cancel'),
                                            ),
                                            TextButton(
                                              onPressed: () {
                                                String busNumber = controller.text.trim().toUpperCase();
                                                busNumber = busNumber.replaceAll(' ', '');
                                                if (busNumber.isNotEmpty) {
                                                  Navigator.of(context).pop(busNumber);
                                                }
                                              },
                                              child: Text(hasCurrentBus ? 'Change' : 'Add'),
                                            ),
                                          ],
                                        ),
                                      );
                                      
                                      if (result != null) {
                                        final oldEvent = event.detachedCopy();
                                        final updatedEvent = event.detachedCopy()
                                          ..changeBusForSecondHalf(result);
                                        
                                        // Save the updated event
                                        await onBusAssignmentChanged(oldEvent, updatedEvent);
                                      }
                                    },
                                        ),
                                      ),
                                    Expanded(
                                      child: BusIconAction(
                                        tooltip: 'Remove bus',
                                        icon: Icons.delete_outline,
                                        color: Colors.red,
                                        onPressed: () async {
                                      final oldEvent = event.detachedCopy();
                                      final updatedEvent = event.detachedCopy()
                                        ..removeBusForSecondHalf();
                                      
                                      // Save the updated event
                                      await onBusAssignmentChanged(oldEvent, updatedEvent);
                                    },
                                      ),
                                    ),
                                ],
                              ),
                            ],
                          ),
                        );
                          },
                        ),
                      if (event.secondHalfBus != null &&
                          event.secondHalfBus!.isNotEmpty)
                        BusReportRowActions(
                          busNumber: event.secondHalfBus!,
                          date: event.startDate,
                          slot: BusReportSlot.second,
                        ),
                      const SizedBox(height: 4),
                    ],
                    FutureBuilder<String?>(
                      future: ShiftService.getBreakTime(event),
                      builder: (context, snapshot) {
                        final isWorkout = snapshot.data?.toLowerCase().contains('workout') ?? false;
                        final isWorkoutOrOvertime =
                            isWorkout || titleUsesSingleBus(event.title);
                        // Removed unused variable isSpareWithFullDuties
                        
                        if (isWorkoutOrOvertime) {
                          // Single button for workout and overtime shifts - show "Change Bus" if bus exists, "Add Bus" if not
                          return ElevatedButton(
                            onPressed: () async {
                              // Show the bus assignment dialog
                              final currentBus =
                                  event.firstHalfBus ?? event.secondHalfBus;
                              final TextEditingController controller = TextEditingController(text: currentBus ?? '');
                              final hasCurrentBus = currentBus != null && currentBus.isNotEmpty;
                              final result = await showDialog<String>(
                                context: context,
                                builder: (context) => AlertDialog(
                                  title: Text(hasCurrentBus ? 'Change Bus' : 'Add Bus'),
                                  content: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      if (hasCurrentBus)
                                        Padding(
                                          padding: const EdgeInsets.only(bottom: 8.0),
                                          child: Text(
                                            'Current: $currentBus',
                                            style: TextStyle(
                                              fontWeight: FontWeight.w500,
                                              color: Colors.grey[700],
                                            ),
                                          ),
                                        ),
                                      TextField(
                                        controller: controller,
                                        decoration: const InputDecoration(
                                          hintText: 'Enter bus number (e.g. PA155)',
                                          labelText: 'Bus Number',
                                        ),
                                        textCapitalization: TextCapitalization.characters,
                                        autofocus: true,
                                      ),
                                    ],
                                  ),
                                  actions: [
                                    TextButton(
                                      onPressed: () => Navigator.of(context).pop(),
                                      child: const Text('Cancel'),
                                    ),
                                    TextButton(
                                      onPressed: () {
                                        String busNumber = controller.text.trim().toUpperCase();
                                        busNumber = busNumber.replaceAll(' ', '');
                                        if (busNumber.isNotEmpty) {
                                          Navigator.of(context).pop(busNumber);
                                        }
                                      },
                                      child: Text(hasCurrentBus ? 'Change' : 'Add'),
                                    ),
                                  ],
                                ),
                              );
                              
                              if (result != null) {
                                final oldEvent = event.detachedCopy();
                                final updatedEvent = event.detachedCopy()
                                  ..changeBusForSingleShift(result);
                                
                                // Save the updated event
                                await onBusAssignmentChanged(oldEvent, updatedEvent);
                              }
                            },
                            style: ElevatedButton.styleFrom(
                              padding: const EdgeInsets.symmetric(vertical: 12),
                              backgroundColor: (event.firstHalfBus ?? event.secondHalfBus) == null ? AppTheme.primaryColor : Colors.orange,
                              foregroundColor: Colors.white,
                              elevation: 2,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                              minimumSize: const Size(0, 48),
                            ),
                            child: SizedBox(
                              width: double.infinity,
                              child: Wrap(
                                alignment: WrapAlignment.center,
                                spacing: 8,
                                runSpacing: 4,
                                crossAxisAlignment: WrapCrossAlignment.center,
                                children: [
                                  const Icon(Icons.directions_bus, size: 18),
                                  Text(
                                    (event.firstHalfBus ?? event.secondHalfBus) == null
                                        ? 'Add Bus'
                                        : 'Change Bus',
                                  ),
                                ],
                              ),
                            ),
                          );
                        } else {
                          // Add bus buttons - only show when buses are not assigned
                          // Bus changes are handled via swap icons in the bus cards when buses exist
                          return Column(
                            children: [
                              if (event.firstHalfBus == null)
                                SizedBox(
                                  width: double.infinity,
                                  child: ElevatedButton(
                                    onPressed: () async {
                                      final oldEvent = event.detachedCopy();

                                      // Show the bus assignment dialog
                                      final TextEditingController controller = TextEditingController();
                                      final result = await showDialog<String>(
                                        context: context,
                                        builder: (context) => AlertDialog(
                                          title: const Text('Add First Half Bus'),
                                          content: Column(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              TextField(
                                                controller: controller,
                                                decoration: const InputDecoration(
                                                  hintText: 'Enter bus number (e.g. PA155)',
                                                  labelText: 'Bus Number',
                                                ),
                                                textCapitalization: TextCapitalization.characters,
                                                autofocus: true,
                                              ),
                                            ],
                                          ),
                                          actions: [
                                            TextButton(
                                              onPressed: () => Navigator.of(context).pop(),
                                              child: const Text('Cancel'),
                                            ),
                                            TextButton(
                                              onPressed: () {
                                                String busNumber = controller.text.trim().toUpperCase();
                                                busNumber = busNumber.replaceAll(' ', '');
                                                if (busNumber.isNotEmpty) {
                                                  Navigator.of(context).pop(busNumber);
                                                }
                                              },
                                              child: const Text('Add'),
                                            ),
                                          ],
                                        ),
                                      );
                                      
                                      if (result != null) {
                                        final updatedEvent = event.detachedCopy()
                                          ..changeBusForFirstHalf(result);
                                        await onBusAssignmentChanged(oldEvent, updatedEvent);
                                      }
                                    },
                                    style: ElevatedButton.styleFrom(
                                      padding: const EdgeInsets.symmetric(vertical: 12),
                                      backgroundColor: AppTheme.primaryColor,
                                      foregroundColor: Colors.white,
                                      elevation: 2,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      minimumSize: const Size(0, 48),
                                    ),
                                    child: SizedBox(
                                      width: double.infinity,
                                      child: Wrap(
                                        alignment: WrapAlignment.center,
                                        spacing: 8,
                                        runSpacing: 4,
                                        crossAxisAlignment: WrapCrossAlignment.center,
                                        children: [
                                          const Icon(Icons.directions_bus, size: 18),
                                          const Text('Add 1st Half Bus'),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              if (event.firstHalfBus == null && event.secondHalfBus == null)
                                const SizedBox(height: 8),
                              if (event.secondHalfBus == null)
                                SizedBox(
                                  width: double.infinity,
                                  child: ElevatedButton(
                                    onPressed: () async {
                                      final oldEvent = event.detachedCopy();

                                      // Show the bus assignment dialog
                                      final TextEditingController controller = TextEditingController();
                                      final result = await showDialog<String>(
                                        context: context,
                                        builder: (context) => AlertDialog(
                                          title: const Text('Add Second Half Bus'),
                                          content: Column(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              TextField(
                                                controller: controller,
                                                decoration: const InputDecoration(
                                                  hintText: 'Enter bus number (e.g. PA155)',
                                                  labelText: 'Bus Number',
                                                ),
                                                textCapitalization: TextCapitalization.characters,
                                                autofocus: true,
                                              ),
                                            ],
                                          ),
                                          actions: [
                                            TextButton(
                                              onPressed: () => Navigator.of(context).pop(),
                                              child: const Text('Cancel'),
                                            ),
                                            TextButton(
                                              onPressed: () {
                                                String busNumber = controller.text.trim().toUpperCase();
                                                busNumber = busNumber.replaceAll(' ', '');
                                                if (busNumber.isNotEmpty) {
                                                  Navigator.of(context).pop(busNumber);
                                                }
                                              },
                                              child: const Text('Add'),
                                            ),
                                          ],
                                        ),
                                      );
                                      
                                      if (result != null) {
                                        final updatedEvent = event.detachedCopy()
                                          ..changeBusForSecondHalf(result);
                                        await onBusAssignmentChanged(oldEvent, updatedEvent);
                                      }
                                    },
                                    style: ElevatedButton.styleFrom(
                                      padding: const EdgeInsets.symmetric(vertical: 12),
                                      backgroundColor: AppTheme.primaryColor,
                                      foregroundColor: Colors.white,
                                      elevation: 2,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      minimumSize: const Size(0, 48),
                                    ),
                                    child: SizedBox(
                                      width: double.infinity,
                                      child: Wrap(
                                        alignment: WrapAlignment.center,
                                        spacing: 8,
                                        runSpacing: 4,
                                        crossAxisAlignment: WrapCrossAlignment.center,
                                        children: [
                                          const Icon(Icons.directions_bus, size: 18),
                                          const Text('Add 2nd Half Bus'),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                            ],
                          );
                        }
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 8),
        const SizedBox(height: 8),
      ],
    );
  }
}
