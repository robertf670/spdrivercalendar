import 'package:flutter/services.dart';
import 'package:spdrivercalendar/core/constants/training_constants.dart';
import 'package:spdrivercalendar/features/calendar/services/roster_service.dart';
import 'package:spdrivercalendar/features/calendar/utils/jamestown_road.dart';
import 'package:spdrivercalendar/features/calendar/utils/spare_time_options.dart';
import 'package:spdrivercalendar/features/calendar/utils/workout_break.dart';
import 'package:spdrivercalendar/features/calendar/services/zone2_duties.dart';
import 'package:spdrivercalendar/services/donnybrook_feature_service.dart';
import 'package:spdrivercalendar/services/jamestown_feature_service.dart';

/// Loads available duty codes for the Add Work Shift picker.
///
/// Unlike overtime loading, zone duties include workout rows.
class WorkShiftDutyLoader {
  WorkShiftDutyLoader({AssetBundle? bundle})
      : _bundle = bundle ?? rootBundle;

  final AssetBundle _bundle;

  Future<List<String>> loadShiftNumbers({
    required String selectedZone,
    required DateTime shiftDate,
    required bool donnybrook1Enabled,
  }) async {
    if (selectedZone == '22B/01' ||
        selectedZone == 'Union' ||
        selectedZone == 'Mentor') {
      return const [];
    }

    if (Zone2Duties.isZone(selectedZone) &&
        !Zone2Duties.canAddShiftsOn(shiftDate)) {
      return const [];
    }

    final dayOfWeek = RosterService.getDayOfWeek(shiftDate);
    final zoneNumber = Zone2Duties.fileZoneNumber(selectedZone);

    final String dayOfWeekForFilename;
    if (dayOfWeek == 'Saturday') {
      dayOfWeekForFilename = 'SAT';
    } else if (dayOfWeek == 'Sunday') {
      dayOfWeekForFilename = 'SUN';
    } else {
      dayOfWeekForFilename = 'M-F';
    }

    List<String> shiftNumbers;
    if (selectedZone == 'Spare') {
      shiftNumbers = spareTimeOptions();
    } else if (selectedZone == 'Uni/Euro') {
      shiftNumbers = await _loadUniEuroShifts(dayOfWeek);
    } else if (selectedZone == 'Bus Check') {
      shiftNumbers = await _loadBusCheckShifts(dayOfWeek);
    } else if (selectedZone == DonnybrookFeatureService.zoneLabel) {
      shiftNumbers =
          await DonnybrookFeatureService.loadShiftCodesForDate(shiftDate);
    } else if (JamestownFeatureService.isZone(selectedZone)) {
      if (dayOfWeek == 'Saturday' || dayOfWeek == 'Sunday') {
        shiftNumbers = [];
      } else {
        shiftNumbers = await JamestownFeatureService.load30HrShiftCodes();
      }
    } else if (JamestownRoad.isZone(selectedZone)) {
      shiftNumbers = await _loadJamestownRoadShifts(dayOfWeek);
    } else if (selectedZone == 'Training') {
      shiftNumbers = await _loadTrainingShifts(
        dayOfWeek: dayOfWeek,
        donnybrook1Enabled: donnybrook1Enabled,
      );
    } else {
      shiftNumbers = await _loadZoneShiftsIncludingWorkouts(
        zoneNumber: zoneNumber,
        dayOfWeekForFilename: dayOfWeekForFilename,
        shiftDate: shiftDate,
      );
    }

    // Preserve prior roster preload side-effects used by auto-fill checkboxes.
    if (selectedZone == 'Zone 1') {
      await RosterService.loadZone1MFRoster();
      await RosterService.loadZone1ShiftRoster();
    }
    if (selectedZone == 'Zone 3') {
      await RosterService.loadZone3ShiftRoster();
    }
    if (Zone2Duties.isZone(selectedZone)) {
      await RosterService.loadZone2ShiftRoster();
    }
    if (selectedZone == 'Zone 4') {
      await RosterService.loadZone4ShiftRoster();
    }

    return shiftNumbers;
  }

  Future<List<String>> _loadUniEuroShifts(String dayOfWeek) async {
    final combinedShifts = <String>[];

    try {
      final csv = await _bundle.loadString('assets/UNI_7DAYs.csv');
      combinedShifts.addAll(_dutyCodesFromCsv(csv));
    } catch (_) {
      // Preserve silent CSV failure behaviour from the calendar screen.
    }

    if (dayOfWeek != 'Saturday' && dayOfWeek != 'Sunday') {
      try {
        final csv = await _bundle.loadString('assets/UNI_M-F.csv');
        combinedShifts.addAll(_dutyCodesFromCsv(csv));
      } catch (_) {
        // Preserve silent CSV failure behaviour from the calendar screen.
      }
    }

    final uniqueShifts = <String>[];
    final seenShifts = <String>{};
    for (final shift in combinedShifts) {
      if (seenShifts.add(shift)) {
        uniqueShifts.add(shift);
      }
    }
    return uniqueShifts;
  }

  Future<List<String>> _loadBusCheckShifts(String dayOfWeek) async {
    try {
      final csv = await _bundle.loadString('assets/buscheck.csv');
      final lines = csv.split('\n');
      final shiftNumbers = <String>[];
      final seenShifts = <String>{};

      final String currentDayType;
      if (dayOfWeek == 'Saturday') {
        currentDayType = 'SAT';
      } else if (dayOfWeek == 'Sunday') {
        currentDayType = 'SUN';
      } else {
        currentDayType = 'MF';
      }

      for (var i = 1; i < lines.length; i++) {
        final line = lines[i].trim().replaceAll('\r', '');
        if (line.isEmpty) continue;
        final parts = line.split(',');
        if (parts.length < 2) continue;
        final shiftName = parts[0].trim();
        final shiftDayType = parts[1].trim();
        if (shiftDayType == currentDayType &&
            shiftName.isNotEmpty &&
            seenShifts.add(shiftName)) {
          shiftNumbers.add(shiftName);
        }
      }
      return shiftNumbers;
    } catch (_) {
      return [];
    }
  }

  Future<List<String>> _loadJamestownRoadShifts(String dayOfWeek) async {
    if (dayOfWeek == 'Saturday' || dayOfWeek == 'Sunday') {
      return [];
    }
    try {
      final csv = await _bundle.loadString(JamestownRoad.dutiesCsvAsset);
      final lines = csv.split('\n');
      final shiftNumbers = <String>[];
      final seenShifts = <String>{};
      for (var i = 1; i < lines.length; i++) {
        final line = lines[i].trim().replaceAll('\r', '');
        if (line.isEmpty) continue;
        final parts = line.split(',');
        if (parts.isEmpty || parts[0].trim().isEmpty) continue;
        final shift = parts[0].trim();
        if (shift != 'shift' && seenShifts.add(shift)) {
          shiftNumbers.add(shift);
        }
      }
      return JamestownRoad.orderForPicker(shiftNumbers);
    } catch (_) {
      return [];
    }
  }

  Future<List<String>> _loadTrainingShifts({
    required String dayOfWeek,
    required bool donnybrook1Enabled,
  }) async {
    final shiftNumbers = <String>[];
    final seenShifts = <String>{};
    try {
      final csv = await _bundle.loadString('assets/training_duties.csv');
      final lines = csv.split('\n');
      for (var i = 1; i < lines.length; i++) {
        final line = lines[i].trim().replaceAll('\r', '');
        if (line.isEmpty) continue;
        final parts = line.split(',');
        if (parts.isEmpty) continue;
        final shift = parts[0].trim();
        if (donnybrook1Enabled && shift != 'CPC') {
          continue;
        }
        if (shift.contains('EA Type Training')) {
          continue;
        }
        if (shift == 'Route 13 Training' && dayOfWeek == 'Sunday') {
          continue;
        }
        if (shift.isNotEmpty && seenShifts.add(shift)) {
          shiftNumbers.add(shift);
        }
      }
    } catch (_) {
      // Preserve silent CSV failure behaviour from the calendar screen.
    }
    if (!shiftNumbers.contains(TrainingConstants.customTrainingShiftOption)) {
      shiftNumbers.add(TrainingConstants.customTrainingShiftOption);
    }
    return shiftNumbers;
  }

  Future<List<String>> _loadZoneShiftsIncludingWorkouts({
    required String zoneNumber,
    required String dayOfWeekForFilename,
    required DateTime shiftDate,
  }) async {
    final filename = RosterService.getShiftFilename(
      zoneNumber,
      dayOfWeekForFilename,
      shiftDate,
    );
    try {
      final csv = await _bundle.loadString('assets/$filename');
      final lines = csv.split('\n');
      final shiftNumbers = <String>[];
      final seenShifts = <String>{};
      for (var i = 1; i < lines.length; i++) {
        final line = lines[i].trim();
        if (line.isEmpty) continue;
        final parts = line.split(',');
        if (parts.isEmpty || parts[0].trim().isEmpty) continue;
        final shift = parts[0].trim();
        if (shift != 'shift' && seenShifts.add(shift)) {
          shiftNumbers.add(shift);
        }
      }
      return shiftNumbers;
    } catch (_) {
      return [];
    }
  }

  /// Duties with no meal break. A half cannot be taken from these.
  Future<Set<String>> loadWorkoutShifts({
    required String selectedZone,
    required DateTime shiftDate,
  }) async {
    if (selectedZone == 'Uni/Euro') {
      return _loadUniWorkoutShifts(RosterService.getDayOfWeek(shiftDate));
    }
    if (selectedZone != 'Zone 1' &&
        selectedZone != 'Zone 3' &&
        selectedZone != 'Zone 4' &&
        !Zone2Duties.isZone(selectedZone)) {
      return const {};
    }
    if (Zone2Duties.isZone(selectedZone) &&
        !Zone2Duties.canAddShiftsOn(shiftDate)) {
      return const {};
    }

    final dayOfWeek = RosterService.getDayOfWeek(shiftDate);
    final dayOfWeekForFilename = dayOfWeek == 'Saturday'
        ? 'SAT'
        : dayOfWeek == 'Sunday'
            ? 'SUN'
            : 'M-F';
    final filename = RosterService.getShiftFilename(
      Zone2Duties.fileZoneNumber(selectedZone),
      dayOfWeekForFilename,
      shiftDate,
    );
    try {
      final csv = await _bundle.loadString('assets/$filename');
      final workouts = <String>{};
      for (final line in csv.split('\n').skip(1)) {
        final trimmed = line.trim();
        if (trimmed.isEmpty) continue;
        final parts = trimmed.split(',');
        if (parts.isEmpty || parts[0].trim().isEmpty) continue;
        final startBreak = parts.length > 5 ? parts[5] : '';
        if (isWorkoutBreak(startBreak)) {
          workouts.add(parts[0].trim());
        }
      }
      return workouts;
    } catch (_) {
      return const {};
    }
  }

  Future<Set<String>> _loadUniWorkoutShifts(String dayOfWeek) async {
    final workouts = <String>{};
    await _addUniWorkouts(workouts, 'assets/UNI_7DAYs.csv');
    if (dayOfWeek != 'Saturday' && dayOfWeek != 'Sunday') {
      await _addUniWorkouts(workouts, 'assets/UNI_M-F.csv');
    }
    return workouts;
  }

  Future<void> _addUniWorkouts(Set<String> workouts, String asset) async {
    try {
      final csv = await _bundle.loadString(asset);
      for (final line in csv.split('\n').skip(1)) {
        final trimmed = line.trim();
        if (trimmed.isEmpty) continue;
        final parts = trimmed.split(',');
        if (parts.isEmpty || parts[0].trim().isEmpty) continue;
        final startBreak = parts.length > 5 ? parts[5] : '';
        if (isWorkoutBreak(startBreak)) {
          workouts.add(parts[0].trim());
        }
      }
    } catch (_) {
      // A missing uni file leaves the duties that were already found.
    }
  }

  List<String> _dutyCodesFromCsv(String csv) {
    final codes = <String>[];
    final lines = csv.split('\n');
    for (var i = 1; i < lines.length; i++) {
      if (lines[i].trim().isEmpty) continue;
      final parts = lines[i].split(',');
      if (parts.isNotEmpty) {
        codes.add(parts[0]);
      }
    }
    return codes;
  }
}
