final _handoverDuty = RegExp(r'^(?:Takes up from|Hands over to) (\d+)$');

/// The duty number at the end of a handover or take-up line.
int? handoverDutyNumber(String action) {
  final match = _handoverDuty.firstMatch(action.trim());
  if (match == null) return null;
  return int.tryParse(match.group(1)!);
}

/// The board code for a handover number on [currentShift]'s zone.
///
/// Zone 1 `152` is `PZ1/2X`. Zone 4 `452` is `PZ4/2X`. Route 13 `251` is `13/1X`.
String? shiftForDutyNumber(String currentShift, int number) {
  if (number <= 0) return null;
  if (currentShift.startsWith('PZ1/')) {
    return _join('PZ1', _zone1Suffix(number));
  }
  if (currentShift.startsWith('PZ3/')) {
    return _join('PZ3', _blockSuffix(_withoutBlock(number, 300)));
  }
  if (currentShift.startsWith('PZ4/')) {
    return _join('PZ4', _blockSuffix(_withoutBlock(number, 400)));
  }
  if (currentShift.startsWith('13/') || currentShift.startsWith('PZ2/')) {
    return _join('13', _blockSuffix(_withoutBlock(number, 200)));
  }
  return null;
}

String? _join(String prefix, String? suffix) {
  if (suffix == null) return null;
  return '$prefix/$suffix';
}

int _withoutBlock(int number, int block) {
  if (number >= block && number < block + 200) return number - block;
  return number;
}

/// Zone 1 running numbers: 1–99, 100–150, then 151–169 as 1X–19X.
String? _zone1Suffix(int number) {
  if (number >= 151 && number <= 169) return '${number - 150}X';
  if (number >= 171 && number <= 179) return '${number - 170}N';
  if (number >= 100 && number <= 150) return '$number';
  if (number >= 1 && number <= 99) {
    return number.toString().padLeft(2, '0');
  }
  return null;
}

/// Zone 4 and Route 13 after the hundreds are removed: 6 → 06, 52 → 2X, 71 → 1N.
String? _blockSuffix(int number) {
  if (number >= 71 && number <= 79) return '${number - 70}N';
  if (number >= 51 && number <= 69) return '${number - 50}X';
  if (number >= 1 && number <= 50) {
    return number.toString().padLeft(2, '0');
  }
  return null;
}
