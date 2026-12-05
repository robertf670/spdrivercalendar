import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:spdrivercalendar/features/bus_reports/bus_report_key.dart';

class BusReport {
  const BusReport({
    required this.id,
    required this.userId,
    required this.busNumber,
    required this.date,
    required this.slot,
    this.category,
    this.rating,
    this.note = '',
    this.noteRemoved = false,
    this.updatedAt,
  });

  static const maxNoteLength = 140;

  final String id;
  final String userId;
  final String busNumber;
  final String date;
  final BusReportSlot slot;
  final BusReportCategory? category;

  /// Optional 0–10 score. Null means this report has no rating.
  final int? rating;
  final String note;
  final bool noteRemoved;
  final DateTime? updatedAt;

  bool get hasPublicNote => !noteRemoved && note.trim().isNotEmpty;

  String get categoryLabel => category?.label ?? 'Other';

  String? get ratingLabel {
    if (rating == null) return null;
    return '$rating/10';
  }

  static int? parseRating(dynamic value) {
    final number = value is int
        ? value
        : value is num
            ? value.toInt()
            : int.tryParse('$value');
    if (number == null || number < 0 || number > 10) return null;
    return number;
  }

  factory BusReport.fromMap(String id, Map<String, dynamic> map) {
    return BusReport(
      id: id,
      userId: map['userId'] as String? ?? '',
      busNumber: map['busNumber'] as String? ?? '',
      date: map['date'] as String? ?? '',
      slot: BusReportSlot.tryParse(map['slot'] as String?),
      category: BusReportCategory.tryParse(map['category'] as String?),
      rating: parseRating(map['rating']),
      note: map['note'] as String? ?? '',
      noteRemoved: map['noteRemoved'] == true,
      updatedAt: _asDate(map['updatedAt']),
    );
  }

  static DateTime? _asDate(dynamic value) {
    if (value is Timestamp) return value.toDate();
    if (value is DateTime) return value;
    if (value == null) return null;
    return DateTime.tryParse(value.toString());
  }
}
