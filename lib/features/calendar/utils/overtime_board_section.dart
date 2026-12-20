/// Board section a half duty should open on, or null for a full duty.
///
/// `13/7XB (OT)` and `PZ1/14B` are the second half. `307/01A` is the first.
/// `PZ1/2X` stays a full duty.
String? overtimeBoardSection(String title) {
  var code = title.replaceAll(RegExp(r'\s*\(OT\)\s*$'), '').trim();
  if (code.startsWith('Shift: ')) code = code.substring(7).trim();
  if (RegExp(r'^[1-4]/').hasMatch(code)) code = 'PZ$code';
  final half = RegExp(
    r'^(?:PZ[1-4]/\d+X?|13/\d+X?|811/\d+|\d{3}/\d+)([AB])$',
  ).firstMatch(code);
  if (half == null) return null;
  return half.group(1) == 'B' ? 'secondHalf' : 'firstHalf';
}
