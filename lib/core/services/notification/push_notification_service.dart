// import 'package:therapist/core/services/injection/injectiontion_container.dart';
// import 'package:firebase_core/firebase_core.dart';
// import 'package:firebase_messaging/firebase_messaging.dart';
// import 'package:awesome_notifications/awesome_notifications.dart';
// import '../../common/app/cache_helper.dart';
// import '../../utils/common_helpers.dart';
//
// import 'dart:developer';
//
// class PushNotificationService {
//   const PushNotificationService(this._firebaseMessaging);
//
//   final FirebaseMessaging _firebaseMessaging;
//
//
//
//   Future<void> initialize() async {
//     // Request permissions on iOS
//     NotificationSettings settings = await _firebaseMessaging.requestPermission(
//       alert: true,
//       badge: true,
//       sound: true,
//     );
//
//
//
//     if (settings.authorizationStatus == AuthorizationStatus.authorized) {
//       log('User granted permission');
//     } else {
//       log('User declined or has not accepted permission');
//     }
//
//
//     // Handle foreground messages
//     FirebaseMessaging.onMessage.listen((RemoteMessage message)  {
//         _createNotification(message);
//     });
//
//     // Handle background and terminated state
//     FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
//     FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
//       log("App opened from notification: ${message.data}");
//     });
//   }
//
//
//   Future<String?> getToken() async {
//     final cacheHelper = sl<CacheHelper>();
//
//     String? token = await _firebaseMessaging.getToken();
//     if (token != null) {
//       log('Generated FCM Token: $token'); // Print the FCM token
//
//       cacheHelper.cacheFcmToken(token);
//
//
//     } else {
//       log('Failed to generate FCM token');
//     }
//     return token;
//   }
//
//
// }
//
// void _createNotification(RemoteMessage message){
//
//
//   log('Message data: ${message.data}');
//   if (message.notification != null) {
//     log('Message contains a notification: ${message.notification}');
//
//     Map<String, dynamic> data = message.data;
//
//     String channelKey = data['channelKey'] ?? 'others_channel';
//     String? imageUrl = data['image'];
//
//
//     AwesomeNotifications().createNotification(
//       content: NotificationContent(
//         id: createUniqueId(),
//         channelKey: channelKey,
//         title: message.notification!.title ?? 'New Notification',
//         body: message.notification!.body ?? 'You have a new Notification',
//         bigPicture: imageUrl,
//         notificationLayout: imageUrl != null
//             ? NotificationLayout.BigPicture
//             : NotificationLayout.Default,
//       ),
//     );
//
//     log('channelKey - $channelKey\n'
//         'title - ${message.notification!.title}\n'
//         'body - ${message.notification!.body}\n'
//         'imageUrl - $imageUrl');
//
//   } else {
//     log('Message does not contain a notification.');
//   }
//
//
// }
//
// Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
//   await Firebase.initializeApp();
//   AwesomeNotifications().createNotificationFromJsonData(message.data);
// }
