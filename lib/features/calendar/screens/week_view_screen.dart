import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:spdrivercalendar/models/shift_info.dart';
import 'package:spdrivercalendar/features/calendar/services/event_service.dart';
import 'package:spdrivercalendar/features/calendar/services/roster_service.dart';
import 'package:spdrivercalendar/models/event.dart';
import 'package:spdrivercalendar/models/bank_holiday.dart';
import 'package:spdrivercalendar/theme/app_theme.dart';
import 'package:spdrivercalendar/core/services/storage_service.dart';
import 'package:spdrivercalendar/core/constants/app_constants.dart';
import 'package:spdrivercalendar/features/calendar/utils/calendar_day_appearance.dart';
import 'package:spdrivercalendar/features/calendar/utils/nights_roster.dart';
import 'package:spdrivercalendar/features/calendar/utils/marked_in_status.dart';
import 'package:spdrivercalendar/features/calendar/utils/roster_shift_lookup.dart';
import 'package:spdrivercalendar/services/day_color_service.dart';
import 'package:spdrivercalendar/services/float_day_service.dart';
import 'package:spdrivercalendar/features/calendar/utils/float_day.dart';
import 'package:spdrivercalendar/services/rest_day_swap_service.dart';

class WeekViewScreen extends StatefulWidget {
  final DateTime selectedDate;
  final Map<String, ShiftInfo> shiftInfoMap;
  final DateTime? startDate;
  final int startWeek;
  final List<BankHoliday>? bankHolidays;

  const WeekViewScreen({
    super.key,
    required this.selectedDate,
    required this.shiftInfoMap,
    this.startDate,
    this.startWeek = 0,
    this.bankHolidays,
  });

  @override
  WeekViewScreenState createState() => WeekViewScreenState();
}

class WeekViewScreenState extends State<WeekViewScreen> {
  late DateTime _currentWeekStart;
  late List<DateTime> _weekDays;
  bool _markedInEnabled = false;
  String _markedInStatus = 'Shift';
  DateTime? _nightsAnchorSunday;
  int _nightsWeekIndex = 0;

  @override
  void initState() {
    super.initState();
    _calculateWeekStart();
    _generateWeekDays();
    _loadMarkedInSettings();
    DayColorService.load().then((_) {
      if (mounted) setState(() {});
    });
    FloatDayService.load().then((_) {
      if (mounted) setState(() {});
    });
  }

  Future<void> _loadMarkedInSettings() async {
    final markedInEnabled = await StorageService.getBool(AppConstants.markedInEnabledKey);
    final markedInStatus = await StorageService.getString(AppConstants.markedInStatusKey) ?? '';
    final nightsAnchor = NightsRosterAnchor.tryParse(
      sunday: await StorageService.getString(AppConstants.nightsAnchorSundayKey),
      weekIndex: await StorageService.getInt(AppConstants.nightsWeekIndexKey),
    );
    if (mounted) {
      setState(() {
        _markedInEnabled = markedInEnabled && markedInStatus.isNotEmpty;
        _markedInStatus = markedInStatus.isEmpty ? 'Spare' : markedInStatus;
        _nightsAnchorSunday = nightsAnchor?.sunday;
        _nightsWeekIndex = nightsAnchor?.weekIndex ?? 0;
      });
    }
  }

  void _calculateWeekStart() {
    final weekday = widget.selectedDate.weekday;
    // Sunday-first: Sunday = 0 days back, Monday = 1 day back, etc.
    final daysFromSunday = weekday % 7; // Sunday (7) becomes 0, Monday (1) becomes 1, etc.
    _currentWeekStart = widget.selectedDate.subtract(Duration(days: daysFromSunday));
  }

  void _generateWeekDays() {
    _weekDays = List.generate(7, (index) => _currentWeekStart.add(Duration(days: index)));
  }

  void _navigateWeek(int direction) {
    setState(() {
      _currentWeekStart = _currentWeekStart.add(Duration(days: 7 * direction));
      _generateWeekDays();
    });
  }


  List<Event> _getEventsForDate(DateTime date) {
    return EventService.getEventsForDay(date);
  }

  bool _isToday(DateTime date) {
    final today = DateTime.now();
    return date.year == today.year && 
           date.month == today.month && 
           date.day == today.day;
  }

  BankHoliday? _getBankHoliday(DateTime date) {
    if (widget.bankHolidays == null) return null;
    try {
      return widget.bankHolidays!.firstWhere(
        (bh) => bh.date.year == date.year && 
                bh.date.month == date.month && 
                bh.date.day == date.day,
      );
    } catch (e) {
      return null;
    }
  }

  String _getRosterShiftForDate(DateTime date) {
    return rosterShiftForDate(
      date: date,
      startDate: widget.startDate,
      startWeek: widget.startWeek,
      markedInEnabled: _markedInEnabled,
      markedInStatus: _markedInStatus,
      bankHolidayForDate: _getBankHoliday,
      nightsAnchorSunday: _nightsAnchorSunday,
      nightsWeekIndex: _nightsWeekIndex,
    );
  }

  String _getShiftForDate(DateTime date) {
    return RestDaySwapService.getShiftForDate(
      date,
      startDate: widget.startDate,
      startWeek: widget.startWeek,
      rosterGetter: _getRosterShiftForDate,
    ).shift;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Week View'),
            if (MarkedInStatus.usesWorkRestColors(_markedInStatus)) ...[
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.primaryContainer,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  _markedInStatus,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.onPrimaryContainer,
                  ),
                ),
              ),
            ],
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.today),
            tooltip: 'Go to Current Week',
            onPressed: () {
              setState(() {
                final today = DateTime.now();
                final weekday = today.weekday;
                final daysFromSunday = weekday % 7;
                _currentWeekStart = today.subtract(Duration(days: daysFromSunday));
                _generateWeekDays();
              });
            },
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Week navigation header
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surface,
                boxShadow: [
                  BoxShadow(
                    color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.1),
                    spreadRadius: 0,
                    blurRadius: 2,
                    offset: const Offset(0, 1),
                  ),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    icon: const Icon(Icons.chevron_left),
                    onPressed: () => _navigateWeek(-1),
                  ),
                  Flexible(
                    child: Text(
                      '${DateFormat('MMM d').format(_weekDays.first)} - ${DateFormat('MMM d, yyyy').format(_weekDays.last)}',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                      textAlign: TextAlign.center,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.chevron_right),
                    onPressed: () => _navigateWeek(1),
                  ),
                ],
              ),
            ),
            
            // Week view content - Stacked layout (1-3-3) using Expanded to fill space
            Expanded(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final sizes = _getResponsiveSizes(context);
                  final cardSpacing = sizes['cardSpacing']!;
                  final verticalSpacing = sizes['verticalSpacing']!;
                  final horizontalPadding = sizes['horizontalPadding']!;
                  final textScale = MediaQuery.textScalerOf(context).scale(1.0);

                  // Three columns are too narrow once the phone's text size
                  // grows. Stack the days so each card can use the full width.
                  if (textScale > 1.15) {
                    return ListView.separated(
                      padding: EdgeInsets.symmetric(
                        horizontal: horizontalPadding,
                        vertical: verticalSpacing * 0.5,
                      ),
                      itemCount: _weekDays.length,
                      separatorBuilder: (_, __) => SizedBox(height: verticalSpacing),
                      itemBuilder: (context, index) => _buildDayCard(
                        _weekDays[index],
                        expandBody: false,
                      ),
                    );
                  }
                  
                  return Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: horizontalPadding,
                      vertical: verticalSpacing * 0.5,
                    ),
                    child: Column(
                      children: [
                        // Row 1: Sunday only (centered)
                        Expanded(
                          child: Row(
                            children: [
                              Expanded(child: SizedBox()), // Left spacer
                              Expanded(
                                flex: 2,
                                child: _buildDayCard(_weekDays[0]), // Sunday
                              ),
                              Expanded(child: SizedBox()), // Right spacer
                            ],
                          ),
                        ),
                        
                        SizedBox(height: verticalSpacing),
                        
                        // Row 2: Monday, Tuesday, Wednesday
                        Expanded(
                          child: Row(
                            children: [
                              Expanded(child: _buildDayCard(_weekDays[1])), // Monday
                              SizedBox(width: cardSpacing),
                              Expanded(child: _buildDayCard(_weekDays[2])), // Tuesday
                              SizedBox(width: cardSpacing),
                              Expanded(child: _buildDayCard(_weekDays[3])), // Wednesday
                            ],
                          ),
                        ),
                        
                        SizedBox(height: verticalSpacing),
                        
                        // Row 3: Thursday, Friday, Saturday
                        Expanded(
                          child: Row(
                            children: [
                              Expanded(child: _buildDayCard(_weekDays[4])), // Thursday
                              SizedBox(width: cardSpacing),
                              Expanded(child: _buildDayCard(_weekDays[5])), // Friday
                              SizedBox(width: cardSpacing),
                              Expanded(child: _buildDayCard(_weekDays[6])), // Saturday
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDayCard(DateTime day, {bool expandBody = true}) {
    final sizes = _getResponsiveSizes(context);
    final events = _getEventsForDate(day);
    final workEvents = events.where((event) => event.isWorkShift).toList();
    
    // Get the actual roster shift type for this date (respecting M-F)
    final rosterShiftType = _getShiftForDate(day);
    final isRosteredRestDay = rosterShiftType == 'R';
    final accent = resolveWeekDayAccent(
      colorOverride: DayColorService.colorForDate(day),
      isRosteredRestDay: isRosteredRestDay,
      restDayColor: widget.shiftInfoMap['R']?.color,
    );
    final hasAccent = accent != null;
    
    return Container(
      decoration: BoxDecoration(
        color: hasAccent
            ? accent.withValues(alpha: 0.15)
            : Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: _isToday(day) 
            ? AppTheme.primaryColor 
            : hasAccent
              ? accent.withValues(alpha: 0.5)
              : Theme.of(context).colorScheme.outline.withValues(alpha: 0.2),
          width: _isToday(day) ? 4 : hasAccent ? 2 : 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.05),
            spreadRadius: 1,
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: expandBody ? MainAxisSize.max : MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Day header - compact
          Container(
            padding: EdgeInsets.symmetric(
              vertical: sizes['dutyCardPadding']!,
              horizontal: sizes['dutyCardPadding']! * 0.5,
            ),
            decoration: BoxDecoration(
              color: _isToday(day) 
                ? AppTheme.primaryColor.withValues(alpha: 0.1)
                : hasAccent
                  ? accent.withValues(alpha: 0.25)
                  : Theme.of(context).colorScheme.surfaceContainerLow,
              borderRadius: const BorderRadius.vertical(top: Radius.circular(11)),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        DateFormat('EEEE').format(day),
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: sizes['dayName']!,
                          color: _isToday(day) ? AppTheme.primaryColor : null,
                        ),
                        textAlign: TextAlign.center,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    if (RosterService.isSaturdayService(day)) ...[
                      SizedBox(width: sizes['dayName']! * 0.2),
                      Flexible(
                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: sizes['dayName']! * 0.3,
                              vertical: sizes['dayName']! * 0.1,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.orange.shade600,
                              borderRadius: BorderRadius.circular(sizes['dayName']! * 0.3),
                            ),
                            child: Text(
                              'SAT',
                              style: TextStyle(
                                fontSize: sizes['dayName']! * 0.5,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
                if (FloatShift.label(FloatDayService.typeForDate(day)) != null)
                  Text(
                    FloatShift.label(FloatDayService.typeForDate(day))!,
                    style: TextStyle(
                      fontSize: sizes['date']!,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                Text(
                  DateFormat('MMM d').format(day),
                  style: TextStyle(
                    fontSize: sizes['date']!,
                    color: _isToday(day) 
                      ? AppTheme.primaryColor 
                      : Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.7),
                  ),
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          
          if (expandBody)
            Expanded(
              child: _weekDayCardBody(
                sizes: sizes,
                workEvents: workEvents,
                accent: accent,
                isRosteredRestDay: isRosteredRestDay,
                scroll: true,
              ),
            )
          else
            _weekDayCardBody(
              sizes: sizes,
              workEvents: workEvents,
              accent: accent,
              isRosteredRestDay: isRosteredRestDay,
              scroll: false,
            ),
        ],
      ),
    );
  }


  Widget _weekDayCardBody({
    required Map<String, double> sizes,
    required List<Event> workEvents,
    required Color? accent,
    required bool isRosteredRestDay,
    required bool scroll,
  }) {
    final duties = Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        ...workEvents.take(3).map(
          (event) => _buildDayDutyItem(event, accent: accent),
        ),
        if (workEvents.length > 3)
          Padding(
            padding: EdgeInsets.only(top: sizes['dutyCardMargin']!),
            child: Text(
              '+${workEvents.length - 3} more',
              style: TextStyle(
                fontSize: sizes['moreText']!,
                color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.6),
              ),
            ),
          ),
      ],
    );

    final emptyLabel = Padding(
      padding: EdgeInsets.only(
        top: sizes['dutyCardMargin']!,
        bottom: sizes['dutyCardMargin']!,
        left: sizes['blueBoxMargin']!,
        right: sizes['blueBoxMargin']!,
      ),
      child: Container(
        padding: EdgeInsets.symmetric(
          vertical: sizes['dutyCardPadding']!,
          horizontal: sizes['dutyCardPadding']! * 0.5,
        ),
        decoration: BoxDecoration(
          color: accent != null
              ? accent.withValues(alpha: 0.2)
              : Theme.of(context).colorScheme.surfaceContainerLow,
          borderRadius: BorderRadius.circular(8),
          border: accent != null
              ? Border.all(color: accent.withValues(alpha: 0.4), width: 1.5)
              : null,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              isRosteredRestDay ? Icons.free_breakfast : Icons.info_outline,
              size: sizes['moreText']! * 3,
              color: accent ??
                  Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.4),
            ),
            SizedBox(height: sizes['dutyCardMargin']!),
            Text(
              isRosteredRestDay ? 'Rest Day' : 'No duties loaded',
              style: TextStyle(
                fontSize: sizes['moreText']!,
                fontWeight:
                    isRosteredRestDay ? FontWeight.w600 : FontWeight.normal,
                color: accent ??
                    Theme.of(context)
                        .colorScheme
                        .onSurface
                        .withValues(alpha: 0.5),
                fontStyle:
                    isRosteredRestDay ? FontStyle.normal : FontStyle.italic,
              ),
              textAlign: TextAlign.center,
              maxLines: 4,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );

    final Widget content;
    if (workEvents.isNotEmpty) {
      content = scroll
          ? SingleChildScrollView(
              physics: const ClampingScrollPhysics(),
              child: duties,
            )
          : duties;
    } else if (scroll) {
      content = LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            physics: const ClampingScrollPhysics(),
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: constraints.maxHeight),
              child: Center(child: emptyLabel),
            ),
          );
        },
      );
    } else {
      content = emptyLabel;
    }

    return Padding(
      padding: EdgeInsets.only(
        top: sizes['dutyCardPadding']!,
        bottom: sizes['dutyCardPadding']!,
        left: sizes['blueBoxMargin']!,
        right: sizes['blueBoxMargin']!,
      ),
      child: content,
    );
  }

  Widget _buildDayDutyItem(Event event, {Color? accent}) {
    final hasBreaks = event.breakStartTime != null && event.breakEndTime != null;
    final sizes = _getResponsiveSizes(context);
    final itemColor = accent ?? AppTheme.primaryColor;
    
    return SizedBox(
      width: double.infinity,
      child: Container(
        padding: EdgeInsets.symmetric(
          vertical: sizes['dutyCardPadding']!,
          horizontal: sizes['blueBoxPadding']!,
        ),
        margin: EdgeInsets.only(
          top: sizes['dutyCardMargin']! * 0.5,
          bottom: sizes['dutyCardMargin']! * 0.5,
        ),
      decoration: BoxDecoration(
        color: itemColor.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: itemColor.withValues(alpha: 0.3), width: 1),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          // Duty title
          Text(
            event.title,
            style: TextStyle(
              fontSize: sizes['dutyTitle']!,
              fontWeight: FontWeight.w600,
              color: itemColor,
            ),
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          if (event.isCustomTraining &&
              event.trainingDescription != null &&
              event.trainingDescription!.trim().isNotEmpty)
            Padding(
              padding: EdgeInsets.only(top: sizes['dutyCardMargin']! * 0.15),
              child: Text(
                event.trainingDescription!.trim(),
                style: TextStyle(
                  fontSize: sizes['timeText']! * 0.9,
                  fontWeight: FontWeight.w500,
                  color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.75),
                ),
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          
          SizedBox(height: sizes['dutyCardMargin']! * 0.4),
          
          // Start - End time (stacked vertically)
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                event.formattedStartTime,
                style: TextStyle(
                  fontSize: sizes['timeText']!, 
                  fontWeight: FontWeight.w600,
                  color: Theme.of(context).colorScheme.onSurface,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              SizedBox(height: sizes['dutyCardMargin']! * 0.3),
              Icon(
                Icons.keyboard_arrow_down,
                size: sizes['arrowIcon']!,
                color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.6),
              ),
              SizedBox(height: sizes['dutyCardMargin']! * 0.3),
              Text(
                event.formattedEndTime,
                style: TextStyle(
                  fontSize: sizes['timeText']!, 
                  fontWeight: FontWeight.w600,
                  color: Theme.of(context).colorScheme.onSurface,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
          
          // Break times
          if (hasBreaks) ...[
            SizedBox(height: sizes['dutyCardMargin']! * 0.4),
            Row(
              children: [
                Icon(Icons.pause_circle_outline, size: sizes['breakIcon']!),
                SizedBox(width: sizes['dutyCardMargin']! * 0.5),
                Expanded(
                  child: Text(
                    '${_formatTimeOfDay(event.breakStartTime!)}-${_formatTimeOfDay(event.breakEndTime!)}',
                    style: TextStyle(
                      fontSize: sizes['breakText']!,
                      color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.7),
                    ),
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                  ),
                ),
              ],
            ),
          ],
          
          // Work time - always show if available
          if (event.workTime != null) ...[
            SizedBox(height: sizes['dutyCardMargin']! * 0.4),
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: sizes['dutyCardPadding']! * 0.5,
                vertical: sizes['dutyCardMargin']! * 0.3,
              ),
              decoration: BoxDecoration(
                color: itemColor.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                _formatDuration(event.workTime!),
                style: TextStyle(
                  fontSize: sizes['workDuration']!,
                  fontWeight: FontWeight.w500,
                  color: itemColor,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ],
      ),
      ),
    );
  }



  String _formatTimeOfDay(TimeOfDay timeOfDay) {
    final hour = timeOfDay.hour.toString().padLeft(2, '0');
    final minute = timeOfDay.minute.toString().padLeft(2, '0');
    return '$hour:$minute';
  }

  // Responsive sizing helper method - optimized for compact fit
  Map<String, double> _getResponsiveSizes(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    
    // Calculate compact sizing based on screen dimensions
    final isSmallScreen = screenWidth < 400 || screenHeight < 700;
    final isMediumScreen = screenWidth < 600 && screenHeight < 900;
    
    // Very small screens - compact sizing
    if (isSmallScreen) {
      final isVerySmall = screenWidth < 350;
      return {
        'dayName': 12.0,
        'date': 10.0,
        'shiftName': 9.0,
        'dutyTitle': isVerySmall ? 8.0 : 9.0,
        'timeText': isVerySmall ? 10.0 : 11.0,
        'breakText': isVerySmall ? 7.0 : 8.0,
        'workDuration': isVerySmall ? 7.0 : 8.0,
        'eventTitle': 8.0,
        'moreText': 7.0,
        'arrowIcon': isVerySmall ? 8.0 : 10.0,
        'breakIcon': isVerySmall ? 7.0 : 8.0,
        'dutyCardPadding': isVerySmall ? 2.0 : 4.0,
        'dutyCardMargin': isVerySmall ? 1.0 : 2.0,
        'cardSpacing': 4.0,
        'verticalSpacing': 6.0,
        'horizontalPadding': 4.0,
        'blueBoxMargin': 3.0,
        'blueBoxPadding': 3.0,
      };
    }
    // Medium screens - balanced sizing
    else if (isMediumScreen) {
      return {
        'dayName': 14.0,
        'date': 12.0,
        'shiftName': 11.0,
        'dutyTitle': 11.0,
        'timeText': 12.0,
        'breakText': 10.0,
        'workDuration': 10.0,
        'eventTitle': 10.0,
        'moreText': 9.0,
        'arrowIcon': 11.0,
        'breakIcon': 10.0,
        'dutyCardPadding': 6.0,
        'dutyCardMargin': 3.0,
        'cardSpacing': 6.0,
        'verticalSpacing': 8.0,
        'horizontalPadding': 6.0,
        'blueBoxMargin': 4.0,
        'blueBoxPadding': 4.0,
      };
    }
    // Larger screens - comfortable sizing
    else {
      return {
        'dayName': 16.0,
        'date': 14.0,
        'shiftName': 13.0,
        'dutyTitle': 13.0,
        'timeText': 13.0,
        'breakText': 11.0,
        'workDuration': 11.0,
        'eventTitle': 11.0,
        'moreText': 10.0,
        'arrowIcon': 12.0,
        'breakIcon': 11.0,
        'dutyCardPadding': 8.0,
        'dutyCardMargin': 4.0,
        'cardSpacing': 8.0,
        'verticalSpacing': 8.0,
        'horizontalPadding': 8.0,
        'blueBoxMargin': 5.0,
        'blueBoxPadding': 5.0,
      };
    }
  }

  String _formatDuration(Duration duration) {
    final hours = duration.inHours;
    final minutes = duration.inMinutes % 60;
    return '${hours}h ${minutes}m';
  }
}
