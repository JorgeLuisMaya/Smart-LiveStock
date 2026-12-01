// import 'package:flutter/material.dart';
// import 'package:flutter/foundation.dart';
// import 'package:web/web.dart' as web;
// import '/backend/supabase/supabase.dart';

// import 'package:firebase_messaging/firebase_messaging.dart';
// import 'package:flutter_local_notifications/flutter_local_notifications.dart';

// class PushNotifications {
//   static final _firebaseMessaging = FirebaseMessaging.instance;
//   static final FlutterLocalNotificationsPlugin _flutterLocalNotificationsPlugin =
//       FlutterLocalNotificationsPlugin();

//   static Future init() async {
//     try {
//       // Request permission for notifications.
//       NotificationSettings settings = await _firebaseMessaging.requestPermission(
//         alert: true,
//         announcement: true,
//         badge: true,
//         carPlay: false,
//         criticalAlert: false,
//         provisional: false,
//         sound: true,
//       );

//       debugPrint('User granted permission: ${settings.authorizationStatus}');

//       // if (!kIsWeb) {
//       //   // Initialize local notifications for mobile
//       //   const AndroidInitializationSettings initializationSettingsAndroid =
//       //       AndroidInitializationSettings('@mipmap/ic_launcher');
//       //   const InitializationSettings initializationSettings =
//       //       InitializationSettings(android: initializationSettingsAndroid);
//       //   await _flutterLocalNotificationsPlugin.initialize(
//       //     initializationSettings,
//       //     onDidReceiveNotificationResponse: (NotificationResponse response) {
//       //       debugPrint('Notification clicked: ${response.payload}');
//       //       // Handle notification click
//       //     },
//       //   );
//       // }

//       // Initialize foreground handler.
//       FirebaseMessaging.onMessage.listen((RemoteMessage message) {
//         debugPrint('Got a message whilst in the foreground!');
//         debugPrint('Message data: ${message.data}');

//         if (message.notification != null) {
//           debugPrint('Message notification details:');
//           // debugPrint('Title: ${message.notification?.title}');
//           debugPrint('Body: ${message.notification?.body}');
//           // debugPrint('Data: ${message.data}');

//           try {
//             if (web.Notification.permission == 'granted') {
//                 web.Notification.new(
//                   message.notification?.title ?? 'New Notification',
//                   web.NotificationOptions(
//                     body: message.notification?.body ??
//                         'You have a new notification',
//                   ),
//                 );
//               } else {
//                 debugPrint('Browser notification permission not granted.');
//               }
//           } catch (e) {
//             debugPrint('Error showing notification: $e');
//           }
//         }
//       });

//       // // Get initial message if app was launched from notification.
//       // RemoteMessage? initialMessage = await _firebaseMessaging.getInitialMessage();
//       // if (initialMessage != null) {
//       //   _handleMessage(initialMessage);
//       // }

//       // Handle background/terminated state messages.
//       // FirebaseMessaging.onMessageOpenedApp.listen(_handleMessage);
//       // FirebaseMessaging.onBackgroundMessage(_firebaseBackgroundMessageHandler);

//       // Get FCM token.
//       final token = await getFCMToken();

//       if (token != null) {
//         await saveFCMToken(token: token);
//       }

//       // Save new tokens whenever Firebase refreshes them.
//       _firebaseMessaging.onTokenRefresh.listen((token) async {
//         debugPrint('FCM token refreshed.');
//         await saveFCMToken(token: token);
//       });

//     } catch (e) {
//       debugPrint('Error initializing push notifications: $e');
//     }
//   }

//   // Get FCM token.
//   static Future<String?> getFCMToken() async {
//     try {
//       String? token;

//       token = await _firebaseMessaging.getToken(
//         vapidKey: 'BFL8V4srpeJFyDHTB97Mz8PfiYBIi9LiPGHsfU2z9d4fvRTs9P-2I0mssJiZriSWojK5YhTQX71DdJ0GHeGJhHc',
//       );

//       if (token != null) {
//         debugPrint('FCM token for this user: $token');
//       } else {
//         debugPrint('FCM token is invalid.');
//       }

//       return token;
//     } catch (e) {
//       debugPrint('Could not get FCM token: $e');
//       return null;
//     }
//   }

//   // Saves the FCM token for the current user profile once they sign in.
//   static Future<void> saveFCMToken({String? token}) async {
//     try {
//       final curUser = SupaFlow.client.auth.currentUser;

//       if (curUser == null) {
//         debugPrint('User is not signed in.');
//         return;
//       }

//       if (token == null) {
//         token = await getFCMToken();
//         if (token == null) {
//           debugPrint('FCM token could not be retrieved.');
//           return;
//         }
//       }

//       await SupaFlow.client
//         .from('profiles')
//         .upsert({'id': curUser.id, 'fcm_token': token})
//         .select('id, fcm_token');

//       debugPrint('FCM token was saved to the current user profile.');
//     } catch (e) {
//       debugPrint('Could not save FCM token to the current user profile: $e');
//     }
//   }

//   // Sets the FCM token for the current user profile to null once they sign out.
//   static Future<void> removeFCMToken() async {
//     try {
//       final curUser = SupaFlow.client.auth.currentUser;
  
//       if (curUser == null) {
//         debugPrint('User is not signed in.');
//         return;
//       }
  
//       await SupaFlow.client
//         .from('profiles')
//         .update({'fcm_token': null})
//         .eq('id', curUser.id);
  
//       debugPrint('FCM token was removed for the current user profile.');
//     } catch (e) {
//       debugPrint('FCM token could not be removed from the current user profile: $e');
//     }
//   }

//   static Future<void> setAllowNotifications(bool notifications_allowed) async {
//     try {
//       final curUser = SupaFlow.client.auth.currentUser;

//       if (curUser == null) {
//         debugPrint('User is not signed in.');
//         return;
//       }
  
//       await SupaFlow.client
//         .from('profiles')
//         .update({'allowed_notifications': notifications_allowed})
//         .eq('id', curUser.id);

//       debugPrint('Notifications will now be $notifications_allowed.');
//     } catch (e) {
//       debugPrint('Notifications could not be changed for the current user profile: $e');
//     }
//   }
// }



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
        // Request permission when the user presses the enable button.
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

        debugPrint(
            'User granted permission: ${settings.authorizationStatus}');

        if (settings.authorizationStatus != AuthorizationStatus.authorized) {
          await SupaFlow.client
              .from('profiles')
              .update({'notifications_enabled': false})
              .eq('id', curUser.id);

          debugPrint('Notification permission was not granted.');
          return;
        }

        // Get the FCM token after permission is granted.
        final token = await getFCMToken();

        if (token == null) {
          debugPrint('FCM token could not be retrieved.');
          return;
        }

        // Save the token and enable notifications.
        await SupaFlow.client
            .from('profiles')
            .update({
              'fcm_token': token,
              'notifications_enabled': true
            })
            .eq('id', curUser.id);

        debugPrint('Notifications have been enabled.');
      } else {
        // Disable notifications without deleting the FCM token.
        await SupaFlow.client
            .from('profiles')
            .update({'notifications_enabled': false})
            .eq('id', curUser.id);

        debugPrint('Notifications have been disabled.');
      }
    } catch (e) {
      debugPrint('Notifications could not be changed for the current user profile: $e');
    }
  }
}
