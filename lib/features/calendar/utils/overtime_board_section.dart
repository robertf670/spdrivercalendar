/// Board section an overtime half should open on, or null for a full duty.
///
/// `13/7XB (OT)` is the second half. `13/7XA (OT)` is the first half.
String? overtimeBoardSection(String title) {
  if (!title.contains('(OT)')) return null;
  final code = title.replaceAll(RegExp(r'\s*\(OT\)\s*$'), '').trim();
  if (code.endsWith('B')) return 'secondHalf';
  if (code.endsWith('A')) return 'firstHalf';
  return null;
}
