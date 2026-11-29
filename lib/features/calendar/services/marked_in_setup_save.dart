import 'package:spdrivercalendar/core/constants/app_constants.dart';
import 'package:spdrivercalendar/core/services/storage_service.dart';
import 'package:spdrivercalendar/features/calendar/dialogs/marked_in_setup_dialog.dart';
import 'package:spdrivercalendar/features/calendar/services/zone2_duties.dart';
import 'package:spdrivercalendar/features/calendar/utils/marked_in_status.dart';
import 'package:spdrivercalendar/features/calendar/utils/nights_roster.dart';
import 'package:spdrivercalendar/services/jamestown_december_bank_holiday_gate.dart';

/// Writes the same marked-in keys Settings uses.
Future<void> saveMarkedInSetup(MarkedInSetupResult result) async {
  final status = result.status;
  final enabled = status == MarkedInStatus.shift ||
      status == MarkedInStatus.mf ||
      status == MarkedInStatus.jamestown;
  await StorageService.saveBool(AppConstants.markedInEnabledKey, enabled);

  if (status == MarkedInStatus.spare) {
    await StorageService.saveString(AppConstants.markedInStatusKey, '');
  } else {
    await StorageService.saveString(AppConstants.markedInStatusKey, status);
  }

  if (MarkedInStatus.needsZone(status)) {
    await StorageService.saveString(
      AppConstants.markedInZoneKey,
      Zone2Duties.normalizeZoneLabel(result.zone),
    );
  }

  final nightsWeek = result.nightsWeekIndex;
  if (status == MarkedInStatus.nights && nightsWeek != null) {
    final sunday = NightsRoster.sundayOf(DateTime.now());
    await StorageService.saveInt(AppConstants.nightsWeekIndexKey, nightsWeek);
    await StorageService.saveString(
      AppConstants.nightsAnchorSundayKey,
      NightsRoster.dateKey(sunday),
    );
  }

  JamestownDecemberBankHolidayGate.markedInJamestown =
      enabled && status == MarkedInStatus.jamestown;
}
