/// The break cell spare shifts use to leave a workout out of a half duty.
bool isWorkoutBreak(String raw) {
  final value = raw.trim().toLowerCase();
  return value == 'workout' || value == 'nan';
}
