/// Card lines for a first or second half.
///
/// A first half ends at the meal start. A second half starts at the meal end.
class HalfDutyCardDetails {
  const HalfDutyCardDetails({
    required this.depart,
    required this.finish,
    required this.report,
    required this.signOff,
    required this.startLocation,
    required this.finishLocation,
    required this.workTime,
  });

  final String depart;
  final String finish;
  final String report;
  final String signOff;
  final String? startLocation;
  final String? finishLocation;
  final String? workTime;
}

HalfDutyCardDetails halfDutyCardDetails({
  required String halfSection,
  required String depart,
  required String finish,
  required String report,
  required String signOff,
  required String breakStart,
  required String breakEnd,
  required String? startLocation,
  required String? finishLocation,
  required String? breakStartLocation,
  required String? breakFinishLocation,
  required Duration? savedWork,
}) {
  final first = halfSection == 'firstHalf';
  return HalfDutyCardDetails(
    depart: first ? depart : _or(breakEnd, depart),
    finish: first ? _or(breakStart, finish) : finish,
    report: first ? report : _or(breakEnd, report),
    signOff: first ? _or(breakStart, signOff) : signOff,
    startLocation: first ? startLocation : (breakFinishLocation ?? startLocation),
    finishLocation: first ? (breakStartLocation ?? finishLocation) : finishLocation,
    workTime: formatHalfWorkTime(savedWork),
  );
}

String? formatHalfWorkTime(Duration? work) {
  if (work == null) return null;
  return '${work.inHours}h ${work.inMinutes % 60}m';
}

String _or(String preferred, String fallback) {
  return preferred.isEmpty ? fallback : preferred;
}
