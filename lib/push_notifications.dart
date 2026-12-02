import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:web/web.dart' as web;
import 'dart:js_interop';
import '/backend/supabase/supabase.dart';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class PushNotifications {
  static final _firebaseMessaging = FirebaseMessaging.instance;
  static final FlutterLocalNotificationsPlugin _flutterLocalNotificationsPlugin =
      FlutterLocalNotificationsPlugin();

  static Future init() async {
    try {
      // Initialize foreground handler.
      FirebaseMessaging.onMessage.listen((RemoteMessage message) async {
        debugPrint('Got a message whilst in the foreground!');
        debugPrint('Message data: ${message.data}');

        if (message.notification != null) {
          debugPrint('Message notification details:');
          debugPrint('Body: ${message.notification?.body}');

          try {
            if (web.Notification.permission == 'granted') {
              final registration =
                  await web.window.navigator.serviceWorker.ready.toDart;

              await registration.showNotification(
                message.notification?.title ?? 'New Notification',
                web.NotificationOptions(
                  body: message.notification?.body ??
                      'You have a new notification',
                ),
              ).toDart;
            } else {
              debugPrint('Browser notification permission not granted.');
            }
          } catch (e) {
            debugPrint('Error showing notification: $e');
          }
        }
      });

      // Save new tokens whenever Firebase refreshes them.
      _firebaseMessaging.onTokenRefresh.listen((token) async {
        debugPrint('FCM token refreshed.');
        await saveFCMToken(token: token);
      });

    } catch (e) {
      debugPrint('Error initializing push notifications: $e');
    }
  }

  // Get FCM token.
  static Future<String?> getFCMToken() async {
    try {
      String? token;

      token = await _firebaseMessaging.getToken(
        vapidKey: 'BFL8V4srpeJFyDHTB97Mz8PfiYBIi9LiPGHsfU2z9d4fvRTs9P-2I0mssJiZriSWojK5YhTQX71DdJ0GHeGJhHc',
      );

      if (token != null) {
        debugPrint('FCM token for this user: $token');
      } else {
        debugPrint('FCM token is invalid.');
      }

      return token;
    } catch (e) {
      debugPrint('Could not get FCM token: $e');
      return null;
    }
  }

  // Saves the FCM token for the current user profile once they sign in.
  static Future<void> saveFCMToken({String? token}) async {
    try {
      final curUser = SupaFlow.client.auth.currentUser;

      if (curUser == null) {
        debugPrint('User is not signed in.');
        return;
      }

      if (token == null) {
        token = await getFCMToken();
        if (token == null) {
          debugPrint('FCM token could not be retrieved.');
          return;
        }
      }

      await SupaFlow.client
        .from('profiles')
        .upsert({'id': curUser.id, 'fcm_token': token})
        .select('id, fcm_token');

      debugPrint('FCM token was saved to the current user profile.');
    } catch (e) {
      debugPrint('Could not save FCM token to the current user profile: $e');
    }
  }

  // Sets the FCM token for the current user profile to null once they sign out.
  static Future<void> removeFCMToken() async {
    try {
      final curUser = SupaFlow.client.auth.currentUser;

      if (curUser == null) {
        debugPrint('User is not signed in.');
        return;
      }
  
      await SupaFlow.client
        .from('profiles')
        .update({'fcm_token': null})
        .eq('id', curUser.id);

      debugPrint('FCM token was removed for the current user profile.');
    } catch (e) {
      debugPrint('FCM token could not be removed from the current user profile: $e');
    }
  }

  static Future<void> setAllowNotifications(bool notifications_allowed) async {
    try {
      final curUser = SupaFlow.client.auth.currentUser;

      if (curUser == null) {
        debugPrint('User is not signed in.');
        return;
      }

      if (notifications_allowed == true) {
        // Asks user to allow notifications.
        NotificationSettings settings =
            await _firebaseMessaging.requestPermission(
          alert: true,
          announcement: true,
          badge: true,
          carPlay: false,
          criticalAlert: false,
          provisional: false,
          sound: true,
        );

        debugPrint('User has allowed notifications: ${settings.authorizationStatus}');

        if (settings.authorizationStatus != AuthorizationStatus.authorized) {
          await SupaFlow.client
              .from('profiles')
              .update({'allowed_notifications': false})
              .eq('id', curUser.id);

          debugPrint('Notifications are not allowed.');
          return;
        }

        // Get the FCM token.
        final token = await getFCMToken();

        if (token == null) {
          debugPrint('Could not get FCM token.');
          return;
        }

        // Allow notifications.
        await SupaFlow.client
            .from('profiles')
            .update({
              'fcm_token': token,
              'allowed notifications': true
            })
            .eq('id', curUser.id);

        debugPrint('Notifications have been enabled.');
      } else {
        // Disable notifications.
        await SupaFlow.client
            .from('profiles')
            .update({'allowed_notifications': false})
            .eq('id', curUser.id);

        debugPrint('Notifications have been disabled.');
      }
    } catch (e) {
      debugPrint('Notifications could not be changed for the current user profile: $e');
    }
  }
}
