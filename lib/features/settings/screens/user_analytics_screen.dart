import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../main.dart';
import '../../../services/user_activity_service.dart';
import '../utils/daily_usage_weeks.dart';

class UserAnalyticsScreen extends StatefulWidget {
  const UserAnalyticsScreen({super.key});

  @override
  UserAnalyticsScreenState createState() => UserAnalyticsScreenState();
}

class UserAnalyticsScreenState extends State<UserAnalyticsScreen> {
  Map<String, int>? _analyticsStats;
  DailyUsageSections _usage = DailyUsageSections.empty;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadAnalyticsStats();
    // Log analytics event for admin viewing analytics
    analytics.logEvent(
      name: 'admin_view_analytics',
      parameters: {
        'timestamp': DateTime.now().millisecondsSinceEpoch,
      },
    );
  }

  Future<void> _loadAnalyticsStats() async {
    try {
      final stats = await UserActivityService.getAnalyticsStats();
      final usage = await UserActivityService.getDailyUsageSections();
      if (mounted) {
        setState(() {
          _analyticsStats = stats;
          _usage = usage;
          _isLoading = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _analyticsStats = {
            'activeTodayWeb': 0,
            'activeThisWeekWeb': 0,
            'activeTodayMobile': 0,
            'activeThisWeekMobile': 0,
            'activeTodayTotal': 0,
            'activeThisWeekTotal': 0,
          };
          _usage = DailyUsageSections.empty;
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('User Analytics'),
        elevation: 0,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              theme.colorScheme.primary.withValues(alpha: 0.05),
              theme.colorScheme.surface,
            ],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Quick stats with real data
                _buildQuickStatsCard(),
                const SizedBox(height: 16),
                _buildDailyUsageCard(),
                const SizedBox(height: 16),
                
                // Actions
                Column(
                  children: [
                      _buildActionCard(
                        title: 'View Full Analytics Dashboard',
                        subtitle: 'Open Firebase Console for detailed insights',
                        icon: Icons.dashboard,
                        color: Colors.blue,
                        onTap: _openFirebaseConsole,
                      ),
                      const SizedBox(height: 12),
                      _buildActionCard(
                        title: 'Refresh Stats',
                        subtitle: 'Reload current analytics data',
                        icon: Icons.refresh,
                        color: Colors.teal,
                        onTap: _refreshStats,
                      ),
                      const SizedBox(height: 12),
                      _buildActionCard(
                        title: 'Clear Analytics Data',
                        subtitle: 'Reset all analytics data (for testing)',
                        icon: Icons.clear_all,
                        color: Colors.red,
                        onTap: _clearAnalyticsData,
                      ),
                    ],
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildQuickStatsCard() {
    final theme = Theme.of(context);
    
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  'Quick Stats',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Spacer(),
                if (_isLoading)
                  const SizedBox(
                    width: 16,
                    height: 16,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: _buildStatItem(
                    'Web Today',
                    _isLoading 
                        ? '...' 
                        : '${_analyticsStats?['activeTodayWeb'] ?? 0}',
                    Icons.public,
                    Colors.teal,
                  ),
                ),
                Expanded(
                  child: _buildStatItem(
                    'Web This Week',
                    _isLoading 
                        ? '...' 
                        : '${_analyticsStats?['activeThisWeekWeb'] ?? 0}',
                    Icons.language,
                    Colors.indigo,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: _buildStatItem(
                    'Mobile Today',
                    _isLoading 
                        ? '...' 
                        : '${_analyticsStats?['activeTodayMobile'] ?? 0}',
                    Icons.smartphone,
                    Colors.blue,
                  ),
                ),
                Expanded(
                  child: _buildStatItem(
                    'Mobile This Week',
                    _isLoading 
                        ? '...' 
                        : '${_analyticsStats?['activeThisWeekMobile'] ?? 0}',
                    Icons.phone_android,
                    Colors.green,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: _buildStatItem(
                    'Total Today',
                    _isLoading 
                        ? '...' 
                        : '${_analyticsStats?['activeTodayTotal'] ?? 0}',
                    Icons.people,
                    Colors.deepPurple,
                  ),
                ),
                Expanded(
                  child: _buildStatItem(
                    'Total This Week',
                    _isLoading 
                        ? '...' 
                        : '${_analyticsStats?['activeThisWeekTotal'] ?? 0}',
                    Icons.groups,
                    Colors.purple,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              _isLoading 
                  ? 'Loading real-time analytics data...'
                  : 'Real-time data from Firestore analytics tracking',
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurface.withValues(alpha: 0.5),
                fontStyle: FontStyle.italic,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDailyUsageCard() {
    final theme = Theme.of(context);
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Daily usage',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'Sunday to Saturday. The busiest day in each week is marked.',
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
              ),
            ),
            const SizedBox(height: 12),
            if (_isLoading)
              const Center(
                child: Padding(
                  padding: EdgeInsets.all(12),
                  child: CircularProgressIndicator(strokeWidth: 2),
                ),
              )
            else ...[
              _buildUsageWeeks(_usage.total),
              if (_usage.web.isNotEmpty) ...[
                _buildUsageHeading('Web app'),
                _buildUsageWeeks(_usage.web, color: Colors.teal),
              ],
              if (_usage.android.isNotEmpty) ...[
                _buildUsageHeading('Android'),
                _buildUsageWeeks(_usage.android, color: Colors.blue),
              ],
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildUsageHeading(String title) {
    return Padding(
      padding: const EdgeInsets.only(top: 20, bottom: 12),
      child: Text(
        title,
        style: Theme.of(context).textTheme.titleSmall?.copyWith(
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildUsageWeeks(List<DailyUsageWeek> weeks, {Color? color}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (var i = 0; i < weeks.length; i++) ...[
          _buildUsageWeek(weeks[i], color: color),
          if (i != weeks.length - 1) const SizedBox(height: 16),
        ],
      ],
    );
  }

  Widget _buildUsageWeek(DailyUsageWeek week, {Color? color}) {
    final theme = Theme.of(context);
    final highest = week.days.where((day) => day.isHighest).fold<int>(
          0,
          (max, day) => day.count != null && day.count! > max ? day.count! : max,
        );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                week.label,
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Text(
              '${week.total}',
              style: theme.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        for (final day in week.days) _buildUsageDay(day, highest, color: color),
      ],
    );
  }

  Widget _buildUsageDay(DailyUsageDay day, int weekHighest, {Color? color}) {
    final theme = Theme.of(context);
    final names = ['Sun', 'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat'];
    final count = day.count;
    final fraction = count == null || weekHighest == 0
        ? 0.0
        : count / weekHighest;
    final bar = color ?? theme.colorScheme.primary;
    final barColor = day.isHighest ? bar : bar.withValues(alpha: 0.45);
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        children: [
          SizedBox(
            width: 36,
            child: Text(
              names[day.date.weekday % 7],
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.bodyMedium?.copyWith(
                fontWeight: day.isHighest ? FontWeight.bold : FontWeight.w500,
              ),
            ),
          ),
          Expanded(
            flex: 2,
            child: Text(
              DateFormat('d MMM').format(day.date),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.bodySmall,
            ),
          ),
          Expanded(
            flex: 3,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(
                value: fraction,
                minHeight: 8,
                backgroundColor:
                    theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.6),
                color: barColor,
              ),
            ),
          ),
          const SizedBox(width: 8),
          Text(
            count == null ? '–' : '$count',
            maxLines: 1,
            style: theme.textTheme.bodyMedium?.copyWith(
              fontWeight: day.isHighest ? FontWeight.bold : FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem(String label, String value, IconData icon, Color color) {
    final theme = Theme.of(context);
    
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 20),
          const SizedBox(height: 4),
          Text(
            value,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 18,
              color: color,
            ),
          ),
          Text(
            label,
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionCard({
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    final theme = Theme.of(context);
    
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  icon,
                  color: color,
                  size: 24,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      subtitle,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.arrow_forward_ios,
                color: theme.colorScheme.onSurface.withValues(alpha: 0.4),
                size: 16,
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _refreshStats() async {
    setState(() {
      _isLoading = true;
    });
    await _loadAnalyticsStats();
  }

  void _clearAnalyticsData() async {
    final theme = Theme.of(context);
    
    // Show confirmation dialog
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Row(
          children: [
            Icon(Icons.warning, color: theme.colorScheme.error),
            const SizedBox(width: 8),
            const Text('Clear Analytics Data'),
          ],
        ),
        content: const Text(
          'This will permanently delete all analytics data for testing purposes. Are you sure you want to continue?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            style: TextButton.styleFrom(foregroundColor: theme.colorScheme.error),
            child: const Text('Clear Data'),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      try {
        await UserActivityService.clearAllData();
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Row(
                children: [
                  Icon(Icons.check_circle, color: theme.colorScheme.onPrimary),
                  const SizedBox(width: 8),
                  const Text('Analytics data cleared successfully'),
                ],
              ),
              backgroundColor: theme.colorScheme.primary,
              behavior: SnackBarBehavior.floating,
            ),
          );
          // Refresh stats to show the cleared data
          _refreshStats();
        }
      } catch (e) {
        if (mounted) {
          _showErrorDialog('Error', 'Failed to clear analytics data: $e');
        }
      }
    }
  }

  void _openFirebaseConsole() async {
    // Your actual Firebase project ID from google-services.json
    const firebaseProjectId = 'spdrivercalendar';
    final url = 'https://console.firebase.google.com/project/$firebaseProjectId/analytics';
    
    try {
      final uri = Uri.parse(url);
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
        
        // Log analytics event
        analytics.logEvent(
          name: 'admin_open_firebase_console',
          parameters: {
            'timestamp': DateTime.now().millisecondsSinceEpoch,
          },
        );
      } else {
        _showErrorDialog('Cannot open Firebase Console', 'Please visit the URL manually:\n$url');
      }
    } catch (e) {
      _showErrorDialog('Error', 'Failed to open Firebase Console: $e');
    }
  }

  void _showErrorDialog(String title, String message) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }
} 