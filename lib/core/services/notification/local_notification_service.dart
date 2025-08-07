// import 'package:awesome_notifications/awesome_notifications.dart';
// import 'package:flutter/material.dart';
// import 'dart:developer';
//
// import '../../utils/common_helpers.dart';
//
// class LocalNotificationService {
//
//   Future<void> initialize() async {
//
//
//     await AwesomeNotifications().initialize(
//       null,
//       [
//         NotificationChannel(
//           channelKey: 'new_matches_channel',
//           channelName: 'New Matches',
//           channelDescription: 'Notifications for new matches',
//           defaultColor: Colors.blue,
//           ledColor: Colors.white,
//         ),
//         NotificationChannel(
//           channelKey: 'messages_channel',
//           channelName: 'Messages',
//           channelDescription: 'Notifications for messages',
//           defaultColor: Colors.green,
//           ledColor: Colors.white,
//         ),
//         NotificationChannel(
//           channelKey: 'new_likes_channel',
//           channelName: 'New Likes',
//           channelDescription: 'Notifications for new likes',
//           defaultColor: Colors.red,
//           ledColor: Colors.white,
//         ),
//         NotificationChannel(
//           channelKey: 'super_likes_channel',
//           channelName: 'Super Likes',
//           channelDescription: 'Notifications for super likes',
//           defaultColor: Colors.purple,
//           ledColor: Colors.white,
//         ),
//         NotificationChannel(
//           channelKey: 'others_channel',
//           channelName: 'Others',
//           channelDescription: 'Other notifications',
//           defaultColor: Colors.orange,
//           ledColor: Colors.white,
//         ),
//       ],
//     );
//
//     await requestPermission();
//   }
//
//   Future<void> requestPermission() async {
//     bool isAllowed = await AwesomeNotifications().isNotificationAllowed();
//     if (!isAllowed) {
//       await AwesomeNotifications().requestPermissionToSendNotifications();
//     }
//   }
//
//   Future<void> createLocalNotification({
//     required String channelKey,
//     required String title,
//     required String body,
//   }) async {
//     await AwesomeNotifications().createNotification(
//       content: NotificationContent(
//         id: createUniqueId(),
//         channelKey: channelKey,
//         title: title,
//         body: body,
//       ),
//     );
//   }
// }
