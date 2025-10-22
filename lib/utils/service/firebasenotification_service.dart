import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

@pragma('vm:entry-point')
Future<void> firebaseMessagingBackground(RemoteMessage message) async {
  print('firebaseMessagingBackground ${message.notification?.title}');
}

class FirebasenotificationService {
  FirebaseMessaging messaging = FirebaseMessaging.instance;
  FlutterLocalNotificationsPlugin localNotifications =
      FlutterLocalNotificationsPlugin();

  static const String channelId = 'high_importance_channel';
  static const String channelName = 'High Importance Notifications';

  Future<void> initialize() async {
    NotificationSettings settings = await messaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
      provisional: false,
    );

    if (settings.authorizationStatus == AuthorizationStatus.authorized) {
      print("Have Permission");
    } else {
      print("Permission denied");
      return;
    }
    String? token = await messaging.getToken();

    print('token ${token}');

    await _initializeLocalNotifications();

    const androidChannel = AndroidNotificationChannel(
      channelId,
      channelName,
      description: 'This channel is used for important notifications',
      importance: Importance.high,
      playSound: true,
    );

    await localNotifications
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >()
        ?.createNotificationChannel(androidChannel);

    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      print('onMessage.listen  ${message.notification?.title}');
      showNotification(message);
    });

    FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackground);

    messaging.onTokenRefresh.listen((rtoken) {
      print('onTokenRefresh ${rtoken}');
    });
  }

  Future<void> _initializeLocalNotifications() async {
    const androidSettings = AndroidInitializationSettings(
      '@mipmap/ic_launcher',
    );

    const iosSettings = DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
    );

    const initSettings = InitializationSettings(
      android: androidSettings,
      iOS: iosSettings,
    );

    await localNotifications.initialize(
      initSettings,
      onDidReceiveNotificationResponse: onNotificationTap,
    );
  }

  void showNotification(RemoteMessage message) async {
    try {
      const androidDetails = AndroidNotificationDetails(
        'default',
        'Notication',
        importance: Importance.high,
        priority: Priority.high,
      );
      const notificationDetails = NotificationDetails(android: androidDetails);
      await localNotifications.show(
        message.hashCode,
        message.notification?.title ?? 'New Message',
        message.notification?.body ?? 'You a message',
        notificationDetails,
        payload: message.data.toString(),
      );
    } catch (e) {
      print("error ${e.toString()}");
    }
  }

  void onNotificationTap(NotificationResponse response) {}
}
