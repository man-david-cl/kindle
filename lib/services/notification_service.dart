import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class NotificationService {
  static final FlutterLocalNotificationsPlugin _notificationsPlugin =
  FlutterLocalNotificationsPlugin();

  static Future<void> init() async {
    const AndroidInitializationSettings androidSettings =
    AndroidInitializationSettings('@mipmap/ic_launcher');

    const InitializationSettings settings = InitializationSettings(
      android: androidSettings,
    );

    await _notificationsPlugin.initialize(settings);
  }

  static Future<void> showDeletionWarningNotification(String projectName) async {
    const AndroidNotificationDetails androidDetails = AndroidNotificationDetails(
      'deletion_channel',
      'Project Deletion Warnings',
      channelDescription: 'Notifications to warn users before project deletion',
      importance: Importance.high,
      priority: Priority.high,
    );

    const NotificationDetails notificationDetails = NotificationDetails(
      android: androidDetails,
    );

    await _notificationsPlugin.show(
      0,
      'Project Expiry Warning',
      'Your project "$projectName" will be deleted soon!',
      notificationDetails,
    );
  }
}
