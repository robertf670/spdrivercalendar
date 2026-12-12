import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:spdrivercalendar/features/calendar/utils/board_duty_link.dart';
import 'package:spdrivercalendar/models/universal_board.dart';
import 'package:spdrivercalendar/services/timetable_lookup.dart';
import 'package:spdrivercalendar/theme/app_theme.dart';

/// Shared running-board timeline used by the calendar dialog and Bills browser.
class UniversalBoardTimeline extends StatefulWidget {
  const UniversalBoardTimeline({
    super.key,
    required this.board,
    this.padding,
    this.scrollable = true,
    this.focusSection,
    this.serviceDate,
    this.linkDepartures = true,
    this.onOpenTimetable,
    this.onOpenLinkedDuty,
  });

  final UniversalBoard board;
  final EdgeInsetsGeometry? padding;

  /// False lays the whole board out at its full height, for a one-shot capture.
  final bool scrollable;

  /// `firstHalf` or `secondHalf`. An overtime half opens on that section.
  final String? focusSection;

  /// The day whose public timetable matches this board.
  final DateTime? serviceDate;

  /// False on the share image, where a time cannot be tapped.
  final bool linkDepartures;

  /// Test hook. The app looks the trip up on bustimes.org.
  final Future<TimetableOpenResult> Function({
    required String route,
    required String leaveTime,
    required DateTime date,
    String? fromPlace,
  })? onOpenTimetable;

  /// Opens the board named by a "Takes up from" or "Hands over to" number.
  final ValueChanged<String>? onOpenLinkedDuty;

  @override
  State<UniversalBoardTimeline> createState() => _UniversalBoardTimelineState();
}

class _UniversalBoardTimelineState extends State<UniversalBoardTimeline> {
  final _scrollController = ScrollController();
  late final List<GlobalKey> _sectionKeys = List.generate(
    widget.board.sections.length,
    (_) => GlobalKey(),
  );

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _revealFocus());
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _revealFocus({bool retry = true}) {
    final section = widget.focusSection;
    if (section == null || !widget.scrollable || !mounted) return;
    final index = widget.board.sections.indexWhere((item) => item.type == section);
    if (index <= 0 || index >= _sectionKeys.length) return;
    final target = _sectionKeys[index].currentContext;
    final box = target?.findRenderObject();
    if (box is! RenderBox ||
        !box.hasSize ||
        !_scrollController.hasClients ||
        !_scrollController.position.hasContentDimensions) {
      if (retry) {
        WidgetsBinding.instance.addPostFrameCallback(
          (_) => _revealFocus(retry: false),
        );
      }
      return;
    }
    final revealed = RenderAbstractViewport.of(box).getOffsetToReveal(box, 0);
    final max = _scrollController.position.maxScrollExtent;
    _scrollController.jumpTo(revealed.offset.clamp(0, max));
  }

  Map<String, double> _sizes(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final scale =
        MediaQuery.textScalerOf(context).scale(1.0).clamp(1.0, 2.0).toDouble();
    final narrow = width < 350;
    final mid = width < 400;
    final baseTime = narrow ? 56.0 : mid ? 62.0 : 70.0;
    // "17:21" plus the pill padding, so large text does not spill the column.
    final timeWidth = math.min(110.0, math.max(baseTime, 13 * scale * 3.4 + 12));
    if (narrow) {
      return {
        'timeWidth': timeWidth,
        'padding': 12.0,
        'title': 15.0,
        'action': 14.0,
        'body': 13.0,
      };
    }
    if (mid) {
      return {
        'timeWidth': timeWidth,
        'padding': 16.0,
        'title': 16.0,
        'action': 15.0,
        'body': 13.5,
      };
    }
    return {
      'timeWidth': timeWidth,
      'padding': 20.0,
      'title': 17.0,
      'action': 16.0,
      'body': 14.0,
    };
  }

  @override
  Widget build(BuildContext context) {
    final sizes = _sizes(context);
    final content = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        for (var i = 0; i < widget.board.sections.length; i++)
          _BoardSectionView(
            key: _sectionKeys[i],
            section: widget.board.sections[i],
            sizes: sizes,
            serviceDate: widget.serviceDate,
            linkDepartures: widget.linkDepartures,
            onOpenTimetable: widget.onOpenTimetable,
            currentShift: widget.board.shift,
            onOpenLinkedDuty:
                widget.linkDepartures ? widget.onOpenLinkedDuty : null,
          ),
      ],
    );
    final resolvedPadding = widget.padding ?? EdgeInsets.all(sizes['padding']!);
    if (!widget.scrollable) {
      return Padding(padding: resolvedPadding, child: content);
    }
    return SingleChildScrollView(
      controller: _scrollController,
      padding: resolvedPadding,
      child: content,
    );
  }
}

class _BoardSectionView extends StatelessWidget {
  const _BoardSectionView({
    super.key,
    required this.section,
    required this.sizes,
    required this.serviceDate,
    required this.linkDepartures,
    required this.onOpenTimetable,
    required this.currentShift,
    required this.onOpenLinkedDuty,
  });

  final BoardSection section;
  final Map<String, double> sizes;
  final DateTime? serviceDate;
  final bool linkDepartures;
  final Future<TimetableOpenResult> Function({
    required String route,
    required String leaveTime,
    required DateTime date,
    String? fromPlace,
  })? onOpenTimetable;
  final String currentShift;
  final ValueChanged<String>? onOpenLinkedDuty;

  bool get _isFirstHalf =>
      section.type == 'firstHalf' || section.type == 'morning';

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final accent = _isFirstHalf ? AppTheme.warningColor : AppTheme.primaryColor;
    final accentText = isDark
        ? Color.lerp(accent, Colors.white, 0.45)!
        : Color.lerp(accent, Colors.black, 0.28)!;
    final title = _isFirstHalf ? 'First Half' : 'Second Half';

    return Padding(
      padding: const EdgeInsets.only(bottom: 28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: BoxDecoration(
              color: accent.withValues(alpha: isDark ? 0.18 : 0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                Container(
                  width: 4,
                  height: 22,
                  decoration: BoxDecoration(
                    color: accent,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    title,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: sizes['title'],
                      color: accentText,
                      letterSpacing: 0.3,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          ...section.entries.asMap().entries.map((entry) {
            final isLast = entry.key == section.entries.length - 1;
            final route = linkDepartures
                ? timetableRouteFor(section.entries, entry.key)
                : null;
            return _BoardEntryRow(
              entry: entry.value,
              isLast: isLast,
              accent: accent,
              accentText: accentText,
              sizes: sizes,
              onSurface: scheme.onSurface,
              primaryContainer: scheme.primaryContainer,
              onPrimaryContainer: scheme.onPrimaryContainer,
              timetableRoute: route,
              serviceDate: serviceDate,
              onOpenTimetable: onOpenTimetable,
              currentShift: currentShift,
              onOpenLinkedDuty: onOpenLinkedDuty,
            );
          }),
        ],
      ),
    );
  }
}

class _BoardEntryRow extends StatelessWidget {
  const _BoardEntryRow({
    required this.entry,
    required this.isLast,
    required this.accent,
    required this.accentText,
    required this.sizes,
    required this.onSurface,
    required this.primaryContainer,
    required this.onPrimaryContainer,
    required this.timetableRoute,
    required this.serviceDate,
    required this.onOpenTimetable,
    required this.currentShift,
    required this.onOpenLinkedDuty,
  });

  final BoardEntry entry;
  final bool isLast;
  final Color accent;
  final Color accentText;
  final Map<String, double> sizes;
  final Color onSurface;
  final Color primaryContainer;
  final Color onPrimaryContainer;
  final String? timetableRoute;
  final DateTime? serviceDate;
  final Future<TimetableOpenResult> Function({
    required String route,
    required String leaveTime,
    required DateTime date,
    String? fromPlace,
  })? onOpenTimetable;
  final String currentShift;
  final ValueChanged<String>? onOpenLinkedDuty;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final hasDetails = entry.location != null ||
        entry.notes != null ||
        (entry.action.toLowerCase() != 'route' && entry.route != null);
    final isRouteAction =
        entry.action.toLowerCase() == 'route' && entry.route != null;
    final timeWidth = sizes['timeWidth']!;
    final screenWidth = MediaQuery.sizeOf(context).width;

    return Padding(
      padding: EdgeInsets.only(bottom: isLast ? 0 : 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: timeWidth,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (entry.time != null)
                  timetableRoute == null
                      ? _timePill(
                          time: entry.time!,
                          timeWidth: timeWidth,
                          accent: accent,
                          accentText: accentText,
                          isDark: isDark,
                        )
                      : _DepartureTime(
                          time: entry.time!,
                          route: timetableRoute!,
                          fromPlace: entry.location,
                          serviceDate: serviceDate,
                          timeWidth: timeWidth,
                          accent: accent,
                          accentText: accentText,
                          isDark: isDark,
                          onOpen: onOpenTimetable,
                        )
                else
                  SizedBox(width: timeWidth, height: 30),
                if (!isLast) ...[
                  const SizedBox(height: 6),
                  Container(
                    width: 2,
                    height: hasDetails ? 35 : 15,
                    color: accent.withValues(alpha: 0.22),
                  ),
                ],
              ],
            ),
          ),
          SizedBox(width: screenWidth < 350 ? 8 : 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                isRouteAction
                    ? Row(
                        children: [
                          Text(
                            'Route ',
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: sizes['action'],
                              color: onSurface,
                            ),
                          ),
                          Expanded(
                            child: Align(
                              alignment: Alignment.centerLeft,
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: primaryContainer,
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: Text(
                                  entry.route!,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: sizes['action'],
                                    color: onPrimaryContainer,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      )
                    : _dutyAction(),
                if (hasDetails) const SizedBox(height: 6),
                if (isRouteAction && entry.location != null) ...[
                  _metaRow(
                    icon: Icons.location_on,
                    text: 'From ${entry.location}',
                  ),
                  if (entry.notes != null)
                    Padding(
                      padding: const EdgeInsets.only(top: 4),
                      child: _metaRow(
                        icon: Icons.info_outline,
                        text: entry.notes!,
                        italic: true,
                      ),
                    ),
                ] else ...[
                  if (entry.route != null) ...[
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: primaryContainer,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        'Route ${entry.route}',
                        style: TextStyle(
                          fontSize: 13,
                          color: onPrimaryContainer,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    const SizedBox(height: 4),
                  ],
                  if (entry.location != null)
                    Padding(
                      padding: const EdgeInsets.only(top: 2),
                      child: _metaRow(
                        icon: Icons.location_on,
                        text: entry.action == 'SPL'
                            ? splLocationLabel(entry.location!)
                            : entry.location!,
                      ),
                    ),
                ],
                if (entry.notes != null && !isRouteAction)
                  Padding(
                    padding: EdgeInsets.only(
                      top: entry.location != null ? 4 : 2,
                    ),
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Theme.of(context)
                            .colorScheme
                            .surfaceContainerHighest
                            .withValues(alpha: 0.5),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: _metaRow(
                        icon: Icons.info_outline,
                        text: entry.notes!,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _dutyAction() {
    final style = TextStyle(
      fontWeight: FontWeight.w600,
      fontSize: sizes['action'],
      color: onSurface,
    );
    final number = handoverDutyNumber(entry.action);
    final shift = number == null
        ? null
        : shiftForDutyNumber(currentShift, number);
    if (shift == null || onOpenLinkedDuty == null) {
      return Text(entry.action, style: style);
    }
    final digits = '$number';
    final prefix = entry.action.substring(0, entry.action.length - digits.length);
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => onOpenLinkedDuty!(shift),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Text.rich(
          TextSpan(
            style: style,
            children: [
              TextSpan(text: prefix),
              TextSpan(
                text: digits,
                style: TextStyle(
                  color: accent,
                  decoration: TextDecoration.underline,
                  decorationColor: accent,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _metaRow({
    required IconData icon,
    required String text,
    bool italic = false,
  }) {
    return Row(
      children: [
        Icon(icon, size: 16, color: onSurface.withValues(alpha: 0.5)),
        const SizedBox(width: 6),
        Expanded(
          child: Text(
            text,
            style: TextStyle(
              fontSize: sizes['body'],
              fontStyle: italic ? FontStyle.italic : FontStyle.normal,
              color: onSurface.withValues(alpha: 0.7),
            ),
          ),
        ),
      ],
    );
  }
}

Widget _timePill({
  required String time,
  required double timeWidth,
  required Color accent,
  required Color accentText,
  required bool isDark,
  bool linked = false,
}) {
  return Container(
    width: timeWidth,
    constraints: linked ? const BoxConstraints(minHeight: 48) : null,
    alignment: Alignment.center,
    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6),
    decoration: BoxDecoration(
      color: accent.withValues(alpha: isDark ? 0.22 : 0.12),
      borderRadius: BorderRadius.circular(8),
      border: Border.all(
        color: accent.withValues(alpha: 0.35),
      ),
    ),
    child: FittedBox(
      fit: BoxFit.scaleDown,
      child: Text(
        time,
        textAlign: TextAlign.center,
        maxLines: 1,
        style: TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 13,
          color: accentText,
          height: 1.2,
          decoration: linked ? TextDecoration.underline : null,
          decorationColor: accentText,
          fontFeatures: const [FontFeature.tabularFigures()],
        ),
      ),
    ),
  );
}

class _DepartureTime extends StatefulWidget {
  const _DepartureTime({
    required this.time,
    required this.route,
    required this.fromPlace,
    required this.serviceDate,
    required this.timeWidth,
    required this.accent,
    required this.accentText,
    required this.isDark,
    required this.onOpen,
  });

  final String time;
  final String route;
  final String? fromPlace;
  final DateTime? serviceDate;
  final double timeWidth;
  final Color accent;
  final Color accentText;
  final bool isDark;
  final Future<TimetableOpenResult> Function({
    required String route,
    required String leaveTime,
    required DateTime date,
    String? fromPlace,
  })? onOpen;

  @override
  State<_DepartureTime> createState() => _DepartureTimeState();
}

class _DepartureTimeState extends State<_DepartureTime> {
  bool _busy = false;

  Future<void> _open() async {
    if (_busy) return;
    setState(() => _busy = true);
    final date = widget.serviceDate ?? DateTime.now();
    final open = widget.onOpen;
    final result = await (open == null
        ? TimetableLookup.instance.open(
            route: widget.route,
            leaveTime: widget.time,
            date: date,
            fromPlace: widget.fromPlace,
          )
        : open(
            route: widget.route,
            leaveTime: widget.time,
            date: date,
            fromPlace: widget.fromPlace,
          ));
    if (!mounted) return;
    setState(() => _busy = false);
    if (result == TimetableOpenResult.opened) return;
    final message = result == TimetableOpenResult.notFound
        ? 'No timetable for this departure.'
        : "Couldn't open the timetable.";
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final place = widget.fromPlace;
    final label = place == null || place.isEmpty
        ? 'Timetable for route ${widget.route} at ${widget.time}'
        : 'Timetable for route ${widget.route} from $place at ${widget.time}';
    return Semantics(
      button: true,
      label: label,
      child: InkWell(
        onTap: _busy ? null : _open,
        borderRadius: BorderRadius.circular(8),
        child: _busy
            ? Container(
                width: widget.timeWidth,
                height: 48,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: widget.accent.withValues(
                    alpha: widget.isDark ? 0.22 : 0.12,
                  ),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: widget.accent.withValues(alpha: 0.35),
                  ),
                ),
                child: SizedBox(
                  width: 16,
                  height: 16,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: widget.accentText,
                  ),
                ),
              )
            : _timePill(
                time: widget.time,
                timeWidth: widget.timeWidth,
                accent: widget.accent,
                accentText: widget.accentText,
                isDark: widget.isDark,
                linked: true,
              ),
      ),
    );
  }
}

/// A passenger departure from a terminus. SPL, garage, arrival, break, and
/// a relief pickup are not trips.
String? timetableRouteFor(List<BoardEntry> entries, int index) {
  if (index < 0 || index >= entries.length) return null;
  final entry = entries[index];
  final time = entry.time?.trim() ?? '';
  if (time.isEmpty || entry.action.toLowerCase() != 'route') return null;
  if (_isReliefPickup(entry.location)) return null;
  final route = entry.route?.trim() ?? '';
  return route.isEmpty ? null : route;
}

/// These stops are where a driver joins a bus already on a trip.
/// 39 and 39A start at Ongar or Belfield. 23 and 24 start at Charlestown,
/// Merrion, the Airport, or Broadstone.
bool _isReliefPickup(String? location) {
  final place = (location ?? '')
      .toLowerCase()
      .replaceAll(RegExp(r'[^a-z0-9]+'), ' ')
      .trim();
  return place == 'constitution hill' ||
      place == 'aston quay' ||
      place == 'a quay' ||
      place == 'bachelors walk' ||
      place == 'b walk';
}

/// Street SPL rows name the place the special leaves. Garage SPL rows name
/// the garage it runs to.
String splLocationLabel(String location) {
  if (location.toLowerCase().contains('garage')) {
    return 'To $location';
  }
  return 'From $location';
}
