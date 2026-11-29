import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:spdrivercalendar/core/constants/app_constants.dart';
import 'package:spdrivercalendar/core/services/storage_service.dart';
import 'package:spdrivercalendar/features/calendar/dialogs/marked_in_setup_dialog.dart';
import 'package:spdrivercalendar/features/calendar/services/marked_in_setup_save.dart';
import 'package:spdrivercalendar/features/calendar/utils/marked_in_status.dart';
import 'package:spdrivercalendar/services/jamestown_december_bank_holiday_gate.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
    JamestownDecemberBankHolidayGate.resetForTest();
  });

  test('spare clears marked-in status', () async {
    await saveMarkedInSetup(
      const MarkedInSetupResult(status: MarkedInStatus.spare),
    );

    expect(
      await StorageService.getBool(AppConstants.markedInEnabledKey),
      isFalse,
    );
    expect(
      await StorageService.getString(AppConstants.markedInStatusKey),
      '',
    );
  });

  test('shift saves the zone', () async {
    await saveMarkedInSetup(
      const MarkedInSetupResult(
        status: MarkedInStatus.shift,
        zone: 'Zone 4',
      ),
    );

    expect(
      await StorageService.getBool(AppConstants.markedInEnabledKey),
      isTrue,
    );
    expect(
      await StorageService.getString(AppConstants.markedInStatusKey),
      MarkedInStatus.shift,
    );
    expect(
      await StorageService.getString(AppConstants.markedInZoneKey),
      'Zone 4',
    );
  });
}
