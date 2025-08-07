import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:get_it/get_it.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:therapist/core/common/app/cache_helper.dart';
import 'package:therapist/features/auth/auth_injection.dart';
import 'package:therapist/features/chats/chats_injection.dart';
import 'package:therapist/features/insights/insights_injection.dart';
import 'package:therapist/features/master/master_injection.dart';
import 'package:therapist/features/my_account/account_injection.dart';
import 'package:therapist/features/sessions/appointment_injection.dart';

import '../../../features/home/therapist_injection.dart';

final sl = GetIt.instance;

Future<void> init() async {
  final prefs = await SharedPreferences.getInstance();

  sl
    ..registerLazySingleton(() => prefs)
    ..registerLazySingleton(() => FirebaseFirestore.instance)
    ..registerLazySingleton(() => FirebaseStorage.instance)
    // ..registerLazySingleton(() => FirebaseMessaging.instance)
    ..registerLazySingleton(() => http.Client())
    ..registerLazySingleton(() => CacheHelper(sl()))
/*    ..registerLazySingleton(() => LocalNotificationService())
    ..registerLazySingleton(() => PushNotificationService(sl()))*/;

  /// Initialize each feature's injection
  initAuth();
  initMaster();
  initAccount();
  initTherapist();
  initAppointment();
  initInsights();
  initChat();
}
