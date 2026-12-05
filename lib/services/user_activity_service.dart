import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:spdrivercalendar/features/settings/utils/daily_usage_weeks.dart';
import 'package:uuid/uuid.dart';
import '../core/services/storage_service.dart';

class UserActivityService {
  static final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  static const String _dailyActivityCollection = 'daily_activity';
  static const String _userActivityCollection = 'user_activity';
  static const String _userIdKey = 'anonymous_user_id';

  static bool get _isWeb => kIsWeb;

  /// Track user activity (call this on app startup)
  static Future<void> trackUserActivity() async {
    try {
      final userId = await _getOrCreateUserId();
      final today = _getTodayString();

      // Check if user was already active today
      final userDoc = await _firestore
          .collection(_userActivityCollection)
          .doc(userId)
          .get();

      String? lastActiveDate;
      if (userDoc.exists) {
        lastActiveDate = userDoc.data()?['last_active_date'];
      }

      // If user wasn't active today, increment the daily counter
      if (lastActiveDate != today) {
        await _incrementDailyCounter(today, isWeb: _isWeb);

        // Update user's last active date and platform
        await _firestore
            .collection(_userActivityCollection)
            .doc(userId)
            .set({
          'last_active_date': today,
          'last_activity_timestamp': FieldValue.serverTimestamp(),
          'platform': _isWeb ? 'web' : 'mobile',
        }, SetOptions(merge: true));
      }
    } catch (e) {
      // Fail silently - analytics tracking shouldn't break the app
    }
  }

  /// Get analytics stats for admin panel
  static Future<Map<String, int>> getAnalyticsStats() async {
    try {
      final today = _getTodayString();
      final activeTodayWeb = await _getDailyCount(today, platform: 'web');
      final activeThisWeekWeb = await _getWeeklyCount(platform: 'web');
      final activeTodayMobile = await _getDailyCount(today, platform: 'mobile');
      final activeThisWeekMobile = await _getWeeklyCount(platform: 'mobile');
      final activeTodayLegacy = await _getDailyCount(today);
      final activeThisWeekLegacy = await _getWeeklyCount();

      final todayCombined = activeTodayWeb + activeTodayMobile;
      final weekCombined = activeThisWeekWeb + activeThisWeekMobile;

      // Legacy data (pre-platform tracking) only has 'count' - attribute to mobile for display
      final effectiveTodayMobile = todayCombined > 0 ? activeTodayMobile : activeTodayLegacy;
      final effectiveWeekMobile = weekCombined > 0 ? activeThisWeekMobile : activeThisWeekLegacy;
      final effectiveTodayTotal = todayCombined > 0 ? todayCombined : activeTodayLegacy;
      final effectiveWeekTotal = weekCombined > 0 ? weekCombined : activeThisWeekLegacy;

      return {
        'activeTodayWeb': activeTodayWeb,
        'activeThisWeekWeb': activeThisWeekWeb,
        'activeTodayMobile': effectiveTodayMobile,
        'activeThisWeekMobile': effectiveWeekMobile,
        'activeTodayTotal': effectiveTodayTotal,
        'activeThisWeekTotal': effectiveWeekTotal,
      };
    } catch (e) {
      return {
        'activeTodayWeb': 0,
        'activeThisWeekWeb': 0,
        'activeTodayMobile': 0,
        'activeThisWeekMobile': 0,
        'activeTodayTotal': 0,
        'activeThisWeekTotal': 0,
      };
    }
  }

  /// Get or create anonymous user ID
  static Future<String> _getOrCreateUserId() async {
    String? userId = await StorageService.getString(_userIdKey);
    if (userId == null) {
      userId = const Uuid().v4();
      await StorageService.saveString(_userIdKey, userId);
    }
    return userId;
  }

  /// Get today's date as string (YYYY-MM-DD)
  static String _getTodayString() {
    final now = DateTime.now();
    return '${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}';
  }

  /// Increment daily activity counter
  static Future<void> _incrementDailyCounter(String date, {bool isWeb = false}) async {
    final docRef = _firestore.collection(_dailyActivityCollection).doc(date);
    final platformKey = isWeb ? 'web_count' : 'mobile_count';

    await _firestore.runTransaction((transaction) async {
      final doc = await transaction.get(docRef);

      if (doc.exists) {
        final data = doc.data() ?? {};
        final currentCount = data['count'] ?? 0;
        final currentPlatformCount = data[platformKey] ?? 0;
        transaction.update(docRef, {
          'count': currentCount + 1,
          platformKey: currentPlatformCount + 1,
        });
      } else {
        transaction.set(docRef, {
          'count': 1,
          platformKey: 1,
        });
      }
    });
  }

  /// Get daily count for a specific date
  static Future<int> _getDailyCount(String date, {String? platform}) async {
    final doc = await _firestore.collection(_dailyActivityCollection).doc(date).get();
    if (doc.exists) {
      final data = doc.data() ?? {};
      if (platform == 'web') return data['web_count'] ?? 0;
      if (platform == 'mobile') return data['mobile_count'] ?? 0;
      // Legacy: no platform breakdown, use total count
      return data['count'] ?? 0;
    }
    return 0;
  }

  /// Sunday–Saturday usage for this week and last week, including web and Android.
  static Future<DailyUsageSections> getDailyUsageSections({DateTime? now}) async {
    final today = now ?? DateTime.now();
    final day = DateTime(today.year, today.month, today.day);
    final counts = await Future.wait(thisWeekDateKeys(day).followedBy(
      _previousWeekDateKeys(day),
    ).map((key) async {
      return MapEntry(key, await _getDailyPlatformCounts(key));
    }));
    return buildDailyUsageSections(
      today: day,
      countsByDate: {for (final entry in counts) entry.key: entry.value},
    );
  }

  static List<String> _previousWeekDateKeys(DateTime today) {
    final day = DateTime(today.year, today.month, today.day);
    final thisSunday = DateTime(day.year, day.month, day.day - (day.weekday % 7));
    final lastSunday = DateTime(
      thisSunday.year,
      thisSunday.month,
      thisSunday.day - 7,
    );
    final lastSaturday = DateTime(
      lastSunday.year,
      lastSunday.month,
      lastSunday.day + 6,
    );
    final keys = <String>[];
    for (var date = lastSunday;
        !date.isAfter(lastSaturday);
        date = DateTime(date.year, date.month, date.day + 1)) {
      keys.add(_dateString(date));
    }
    return keys;
  }

  static Future<DailyPlatformCounts> _getDailyPlatformCounts(String date) async {
    final doc = await _firestore.collection(_dailyActivityCollection).doc(date).get();
    if (!doc.exists) {
      return platformCounts(total: 0, web: 0, android: 0);
    }
    final data = doc.data() ?? {};
    final hasWeb = data.containsKey('web_count');
    final hasAndroid = data.containsKey('mobile_count');
    return platformCounts(
      total: _asInt(data['count']),
      web: hasWeb ? _asInt(data['web_count']) : null,
      android: hasAndroid ? _asInt(data['mobile_count']) : null,
    );
  }

  static int _asInt(dynamic value) {
    if (value is int) return value;
    if (value is num) return value.toInt();
    return 0;
  }

  static String _dateString(DateTime date) {
    return '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
  }

  /// Sunday–Saturday total for the week containing today. Pass null for the
  /// legacy total count. Days after today are not included.
  static Future<int> _getWeeklyCount({String? platform}) async {
    var total = 0;
    for (final dateString in thisWeekDateKeys(DateTime.now())) {
      total += await _getDailyCount(dateString, platform: platform);
    }
    return total;
  }

  /// Clear all analytics data (for testing/admin purposes)
  static Future<void> clearAllData() async {
    try {
      // Clear user activity data
      final userId = await _getOrCreateUserId();
      await _firestore
          .collection(_userActivityCollection)
          .doc(userId)
          .delete();
      
      // Clear today's daily activity
      final today = _getTodayString();
      await _firestore
          .collection(_dailyActivityCollection)
          .doc(today)
          .delete();
    } catch (e) {
      // Fail silently
    }
  }
} 