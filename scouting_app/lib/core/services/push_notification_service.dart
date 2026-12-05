// Dart imports:
import 'dart:async';

// Package imports:
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:scouting_app/core/services/logging_service.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// Service for managing push notifications using Firebase Cloud Messaging (FCM)
/// and local notifications for displaying messages when the app is in foreground.
class PushNotificationService {
  /// Singleton factory instance
  factory PushNotificationService() => _instance;

  /// Private constructor
  PushNotificationService._internal();

  static final PushNotificationService _instance =
      PushNotificationService._internal();

  final FirebaseMessaging _fcm = FirebaseMessaging.instance;
  final FlutterLocalNotificationsPlugin _localNotifications =
      FlutterLocalNotificationsPlugin();

  /// Initializes the push notification service.
  ///
  /// This method:
  /// 1. Requests notification permission (important for iOS and Android 13+)
  /// 2. Configures local notifications for foreground message display
  /// 3. Sets up message listeners for foreground messages
  /// 4. Registers background message handler
  Future<void> init() async {
    // 1. Richiedi permesso (utile soprattutto su iOS e Android 13+)
    final settings = await _fcm.requestPermission();

    if (settings.authorizationStatus != AuthorizationStatus.authorized) {
      LoggingService.debug('Permesso notifiche negato');
      return;
    }

    // 2. Configura notifiche locali (per mostrare il popup ad app aperta)
    const initializationSettingsAndroid =
        AndroidInitializationSettings('@mipmap/ic_launcher');
    const initializationSettings = InitializationSettings(
      android: initializationSettingsAndroid,
    );
    await _localNotifications.initialize(initializationSettings);

    const channel = AndroidNotificationChannel(
      'high_importance_channel',
      'Notifiche Importanti',
      description: 'Canale usato per notifiche importanti.',
      importance: Importance.max,
    );

    await _localNotifications
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>()
        ?.createNotificationChannel(channel);

    // 3. Ascolta messaggi in foreground
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      final notification = message.notification;
      final android = message.notification?.android;

      if (notification != null && android != null) {
        _localNotifications.show(
          notification.hashCode,
          notification.title,
          notification.body,
          NotificationDetails(
            android: AndroidNotificationDetails(
              channel.id,
              channel.name,
              channelDescription: channel.description,
              icon: '@mipmap/ic_launcher',
              importance: Importance.max,
              priority: Priority.high,
            ),
          ),
        );
      }
    });

    // 4. Ascolta messaggi in background
    FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
  }

  /// Retrieves the FCM token for the current device.
  ///
  /// Returns the token string or null if an error occurs.
  Future<String?> getToken() async {
    try {
      return await _fcm.getToken();
    } on Object catch (e) {
      LoggingService.error('Errore recupero token: $e');
      return null;
    }
  }

  /// Saves the FCM token to Supabase for the specified user.
  ///
  /// [userId] - The ID of the user profile to update with the token.
  Future<void> saveTokenToSupabase(String userId) async {
    try {
      final token = await getToken();
      if (token != null) {
        await Supabase.instance.client
            .from('profiles')
            .update({'fcm_token': token}).eq('id', userId);
        LoggingService.debug('FCM Token salvato nel DB.');
      }
    } on Object catch (e) {
      LoggingService.error('Errore salvataggio token: $e');
    }
  }
}

@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  LoggingService.debug(
    'Messaggio in background ricevuto: ${message.messageId}',
  );
}
