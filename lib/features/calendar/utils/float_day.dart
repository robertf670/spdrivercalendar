import 'package:spdrivercalendar/features/calendar/services/roster_service.dart';

/// A marked-in day where the shift band is known and the duty is not.
class FloatShift {
  FloatShift._();

  static const early = 'early';
  static const relief = 'relief';
  static const late = 'late';

  static const values = [early, relief, late];

  static String? label(String? id) {
    switch (id) {
      case early:
        return 'Float Early';
      case relief:
        return 'Float Relief';
      case late:
        return 'Float Late';
      default:
        return null;
    }
  }

  static String? cellLabel(String? id) {
    switch (id) {
      case early:
        return 'F/E';
      case relief:
        return 'F/R';
      case late:
        return 'F/L';
      default:
        return null;
    }
  }
}

/// Christmas period only, and only when the day is not on its normal service.
///
/// A weekday running Saturday service, or a bank holiday on the Sunday bill,
/// can leave a marked-in driver without their duty. A normal Monday-to-Friday,
/// Saturday, or Sunday does not.
bool canOfferFloatDay(DateTime date, {required bool isBankHoliday}) {
  final inPeriod = (date.month == 12 && date.day >= 24) ||
      (date.month == 1 && date.day == 1);
  if (!inPeriod) return false;

  if (date.weekday == DateTime.sunday) return false;
  if (date.weekday == DateTime.saturday) {
    return RosterService.isStStephensSaturday(date) || isBankHoliday;
  }
  return RosterService.isSaturdayService(date) || isBankHoliday;
}
