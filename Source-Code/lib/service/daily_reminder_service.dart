import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:timezone/data/latest_all.dart' as tz_data;
import 'package:timezone/timezone.dart' as tz;

class DailyReminderSettings {
  const DailyReminderSettings({
    required this.enabled,
    required this.hour,
    required this.minute,
  });

  final bool enabled;
  final int hour;
  final int minute;
}

class DailyReminderService {
  DailyReminderService._();

  static final DailyReminderService instance = DailyReminderService._();

  static const String _enabledKey = 'introva_daily_reminder_enabled_v1';
  static const String _hourKey = 'introva_daily_reminder_hour_v1';
  static const String _minuteKey = 'introva_daily_reminder_minute_v1';

  static const int practiceNotificationId = 101;
  static const int topicNotificationId = 102;

  static const String practiceTitle = 'Practice Your Introduction';
  static const String practiceBody =
      'Take 1 minute to practice your self introduction out loud with confidence.';

  static const String topicTitle = 'Learn a New Topic Today';
  static const String topicBody =
      'Open Introva to explore today’s tip and master a new communication topic.';

  final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();
  bool _initialized = false;
  bool _schedulingOverrideEnabled = true;

  bool get _canScheduleOnPlatform => !kIsWeb && _schedulingOverrideEnabled;

  Future<void> initialize() async {
    if (_initialized || !_canScheduleOnPlatform) return;
    try {
      tz_data.initializeTimeZones();
      const androidSettings =
          AndroidInitializationSettings('@mipmap/ic_launcher');
      const darwinSettings = DarwinInitializationSettings();
      const settings = InitializationSettings(
        android: androidSettings,
        iOS: darwinSettings,
        macOS: darwinSettings,
      );
      await _plugin.initialize(settings: settings);
      _initialized = true;
    } catch (e) {
      debugPrint('DailyReminderService init skipped: $e');
    }
  }

  Future<DailyReminderSettings> loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    return DailyReminderSettings(
      enabled: prefs.getBool(_enabledKey) ?? false,
      hour: prefs.getInt(_hourKey) ?? 9,
      minute: prefs.getInt(_minuteKey) ?? 0,
    );
  }

  Future<void> saveSettings({
    required bool enabled,
    required int hour,
    required int minute,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_enabledKey, enabled);
    await prefs.setInt(_hourKey, hour);
    await prefs.setInt(_minuteKey, minute);

    if (enabled) {
      await _scheduleDailyReminders(hour: hour, minute: minute);
    } else {
      await cancelAll();
    }
  }

  tz.TZDateTime _nextInstanceOfTime(int hour, int minute) {
    final now = tz.TZDateTime.now(tz.local);
    var scheduled = tz.TZDateTime(
      tz.local,
      now.year,
      now.month,
      now.day,
      hour,
      minute,
    );
    if (scheduled.isBefore(now)) {
      scheduled = scheduled.add(const Duration(days: 1));
    }
    return scheduled;
  }

  Future<void> _scheduleDailyReminders({
    required int hour,
    required int minute,
  }) async {
    if (!_canScheduleOnPlatform) return;
    await initialize();
    if (!_initialized) return;

    try {
      final androidPlugin = _plugin.resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin>();
      await androidPlugin?.requestNotificationsPermission();

      const details = NotificationDetails(
        android: AndroidNotificationDetails(
          'introva_daily_reminders',
          'Daily Confidence Reminders',
          channelDescription:
              'Daily reminders to practice your introduction and learn a new topic.',
          importance: Importance.defaultImportance,
          priority: Priority.defaultPriority,
        ),
        iOS: DarwinNotificationDetails(),
      );

      final practiceTime = _nextInstanceOfTime(hour, minute);
      await _plugin.zonedSchedule(
        id: practiceNotificationId,
        title: practiceTitle,
        body: practiceBody,
        scheduledDate: practiceTime,
        notificationDetails: details,
        androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
        matchDateTimeComponents: DateTimeComponents.time,
      );

      final topicTime = practiceTime.add(const Duration(minutes: 30));
      await _plugin.zonedSchedule(
        id: topicNotificationId,
        title: topicTitle,
        body: topicBody,
        scheduledDate: topicTime,
        notificationDetails: details,
        androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
        matchDateTimeComponents: DateTimeComponents.time,
      );
    } catch (e) {
      debugPrint('DailyReminderService schedule skipped: $e');
    }
  }

  Future<void> cancelAll() async {
    if (!_canScheduleOnPlatform || !_initialized) return;
    try {
      await _plugin.cancel(id: practiceNotificationId);
      await _plugin.cancel(id: topicNotificationId);
    } catch (e) {
      debugPrint('DailyReminderService cancel skipped: $e');
    }
  }

  @visibleForTesting
  void disablePlatformSchedulingForTest() {
    _schedulingOverrideEnabled = false;
  }
}
