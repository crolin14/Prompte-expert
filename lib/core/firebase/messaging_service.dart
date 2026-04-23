import 'dart:developer' as developer;
import 'dart:io';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

/// Firebase: ajouté — Service Messaging pour les notifications push
class MessagingService {
  static final MessagingService _instance = MessagingService._internal();
  factory MessagingService() => _instance;
  MessagingService._internal();

  final FirebaseMessaging _messaging = FirebaseMessaging.instance;
  final FlutterLocalNotificationsPlugin _localNotifications =
      FlutterLocalNotificationsPlugin();

  bool _isInitialized = false;

  /// Initialise le service de messagerie
  Future<void> initialize() async {
    if (_isInitialized) return;

    try {
      // 1. Demander les permissions
      await _requestPermissions();

      // 2. Configurer les notifications locales
      await _initializeLocalNotifications();

      // 3. Écouter les messages en foreground
      FirebaseMessaging.onMessage.listen(_handleForegroundMessage);

      // 4. Écouter les messages quand l'app est ouverte via une notification
      FirebaseMessaging.onMessageOpenedApp.listen(_handleNotificationTap);

      _isInitialized = true;
      developer.log(
        '[MessagingService] Service initialisé',
        name: 'MessagingService',
      );
    } catch (e) {
      developer.log(
        '[MessagingService] Erreur initialisation: $e',
        name: 'MessagingService',
      );
    }
  }

  /// Demande les permissions de notification
  Future<void> _requestPermissions() async {
    final settings = await _messaging.requestPermission(
      alert: true,
      announcement: false,
      badge: true,
      carPlay: false,
      criticalAlert: false,
      provisional: false,
      sound: true,
    );

    if (settings.authorizationStatus == AuthorizationStatus.authorized) {
      developer.log(
        '[MessagingService] Permissions accordées',
        name: 'MessagingService',
      );
    } else {
      developer.log(
        '[MessagingService] Permissions refusées: ${settings.authorizationStatus}',
        name: 'MessagingService',
      );
    }
  }

  /// Initialise les notifications locales pour Android
  Future<void> _initializeLocalNotifications() async {
    if (Platform.isAndroid) {
      const AndroidNotificationChannel channel = AndroidNotificationChannel(
        'high_importance_channel',
        'High Importance Notifications',
        description: 'This channel is used for important notifications.',
        importance: Importance.high,
      );

      await _localNotifications
          .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin
          >()
          ?.createNotificationChannel(channel);
    }

    const AndroidInitializationSettings initializationSettingsAndroid =
        AndroidInitializationSettings('@mipmap/launcher_icon');

    const DarwinInitializationSettings initializationSettingsIOS =
        DarwinInitializationSettings(
          requestAlertPermission: true,
          requestBadgePermission: true,
          requestSoundPermission: true,
        );

    const InitializationSettings initializationSettings =
        InitializationSettings(
          android: initializationSettingsAndroid,
          iOS: initializationSettingsIOS,
        );

    await _localNotifications.initialize(initializationSettings);
  }

  /// Gère les messages reçus quand l'app est en foreground
  void _handleForegroundMessage(RemoteMessage message) {
    developer.log(
      '[MessagingService] Message reçu en foreground: ${message.messageId}',
      name: 'MessagingService',
    );

    // Afficher une notification locale
    _showLocalNotification(message);
  }

  /// Affiche une notification locale
  Future<void> _showLocalNotification(RemoteMessage message) async {
    const AndroidNotificationDetails androidPlatformChannelSpecifics =
        AndroidNotificationDetails(
          'high_importance_channel',
          'High Importance Notifications',
          channelDescription:
              'This channel is used for important notifications.',
          importance: Importance.max,
          priority: Priority.high,
          showWhen: false,
          icon: '@mipmap/launcher_icon',
        );

    const NotificationDetails platformChannelSpecifics =
        NotificationDetails(android: androidPlatformChannelSpecifics);

    await _localNotifications.show(
      message.hashCode,
      message.notification?.title ?? 'Nouvelle notification',
      message.notification?.body ?? 'Vous avez reçu un nouveau message',
      platformChannelSpecifics,
      payload: message.data.toString(),
    );
  }

  /// Affiche une notification simple (utilisée pour la fin de génération)
  Future<void> showSimpleNotification({required String title, required String body}) async {
    const AndroidNotificationDetails androidPlatformChannelSpecifics =
        AndroidNotificationDetails(
          'generation_channel',
          'Génération de Prompts',
          channelDescription: 'Notifications de fin de génération de prompts',
          importance: Importance.max,
          priority: Priority.high,
          icon: '@mipmap/launcher_icon',
        );

    const NotificationDetails platformChannelSpecifics = NotificationDetails(
      android: androidPlatformChannelSpecifics,
      iOS: DarwinNotificationDetails(presentAlert: true, presentBadge: true, presentSound: true),
    );

    await _localNotifications.show(
      DateTime.now().millisecond,
      title,
      body,
      platformChannelSpecifics,
    );
  }

  /// Gère le tap sur une notification
  void _handleNotificationTap(RemoteMessage message) {
    developer.log(
      '[MessagingService] Notification tapée: ${message.messageId}',
      name: 'MessagingService',
    );
  }

  /// Récupère le token FCM
  Future<String?> getToken() async {
    try {
      final token = await _messaging.getToken();
      developer.log(
        '[MessagingService] Token FCM: $token',
        name: 'MessagingService',
      );
      return token;
    } catch (e) {
      developer.log(
        '[MessagingService] Erreur getToken: $e',
        name: 'MessagingService',
      );
      return null;
    }
  }

  /// S'abonne à un topic
  Future<void> subscribeToTopic(String topic) async {
    try {
      await _messaging.subscribeToTopic(topic);
      developer.log(
        '[MessagingService] Abonné au topic: $topic',
        name: 'MessagingService',
      );
    } catch (e) {
      developer.log(
        '[MessagingService] Erreur subscribeToTopic: $e',
        name: 'MessagingService',
      );
    }
  }

  /// Se désabonne d'un topic
  Future<void> unsubscribeFromTopic(String topic) async {
    try {
      await _messaging.unsubscribeFromTopic(topic);
      developer.log(
        '[MessagingService] Désabonné du topic: $topic',
        name: 'MessagingService',
      );
    } catch (e) {
      developer.log(
        '[MessagingService] Erreur unsubscribeFromTopic: $e',
        name: 'MessagingService',
      );
    }
  }

  /// Supprime le token (pour la déconnexion)
  Future<void> deleteToken() async {
    try {
      await _messaging.deleteToken();
      developer.log(
        '[MessagingService] Token supprimé',
        name: 'MessagingService',
      );
    } catch (e) {
      developer.log(
        '[MessagingService] Erreur deleteToken: $e',
        name: 'MessagingService',
      );
    }
  }
}
