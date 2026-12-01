import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import '../../core/services/platform_services.dart';

class AndroidWindowService implements WindowService {
  @override
  Future<void> init() async {}

  @override
  Future<void> setAlwaysOnTop(bool value) async {}
}

class AndroidHotkeyService implements HotkeyService {
  @override
  Future<void> registerDefaults({
    required void Function() onStartPause,
    required void Function() onReset,
  }) async {}

  @override
  Future<void> dispose() async {}
}

class AndroidAlarmService implements AlarmService {
  final FlutterLocalNotificationsPlugin _notifications =
      FlutterLocalNotificationsPlugin();

  @override
  Future<void> init() async {
    const androidInit = AndroidInitializationSettings('@mipmap/ic_launcher');
    const settings = InitializationSettings(android: androidInit);
    await _notifications.initialize(settings);
  }

  @override
  Future<void> triggerAlarm({required String title, required String body}) async {
    const androidDetails = AndroidNotificationDetails(
      'ghost_timer_alarm',
      'GhostTimer Alarm',
      importance: Importance.max,
      priority: Priority.high,
      fullScreenIntent: true,
    );
    await _notifications.show(
      0,
      title,
      body,
      const NotificationDetails(android: androidDetails),
    );
  }

  @override
  Future<void> cancelAlarm() async {
    await _notifications.cancelAll();
  }
}
