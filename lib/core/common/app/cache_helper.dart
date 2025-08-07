import 'dart:convert';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:therapist/features/auth/data/models/therapist_model.dart';

class CacheHelper {
  const CacheHelper(this._prefs);

  final SharedPreferences _prefs;

  static const _therapistIdKey = 'therapist_id';
  static const _therapistKey = 'therapist';
  static const _isLoggedInKey = 'is_logged_in';
  static const _firstTimerKey = 'is_therapist_first_timer';
  static const _accessTokenKey = 'access-token';
  static const _refreshTokenKey = 'refresh-token';
  static const _fcmTokenKey = 'fcm-token';
  static const _languageCodeKey = 'languageCode';

  // Cache therapist ID
  Future<bool> cacheTherapistId(String therapistId) async {
    try {
      final result = await _prefs.setString(_therapistIdKey, therapistId);
      return result;
    } catch (_) {
      return false;
    }
  }

  // Cache therapist
  Future<bool> cacheTherapist(TherapistModel therapist) async {
    try {
      final therapistJson = jsonEncode(therapist.toJson());
      final result = await _prefs.setString(_therapistKey, therapistJson);
      return result;
    } catch (e) {
      log('Error caching therapist: $e');
      return false;
    }
  }

  // Cache access token
  Future<bool> cacheAccessToken(String token) async {
    try {
      final result = await _prefs.setString(_accessTokenKey, token);
      return result;
    } catch (_) {
      return false;
    }
  }

  // Cache refresh token
  Future<bool> cacheRefreshToken(String token) async {
    try {
      final result = await _prefs.setString(_refreshTokenKey, token);
      return result;
    } catch (_) {
      return false;
    }
  }

  // Cache fcm token
  Future<bool> cacheFcmToken(String token) async {
    try {
      final result = await _prefs.setString(_fcmTokenKey, token);
      return result;
    } catch (_) {
      return false;
    }
  }

  // Cache language code
  Future<bool> cacheLanguageCode(String languageCode) async {
    try {
      final result = await _prefs.setString(_languageCodeKey, languageCode);
      return result;
    } catch (_) {
      return false;
    }
  }

  // Get therapist ID
  String? getTherapistId() {
    return _prefs.getString(_therapistIdKey);
  }

  // Get therapist data
  TherapistModel? getTherapist() {
    final therapistJson = _prefs.getString(_therapistKey);

    if (therapistJson != null) {
      final therapistMap = jsonDecode(therapistJson);
      final therapist = TherapistModel.fromJson(therapistMap);
      return therapist;
    } else {
      log('getTherapist: Therapist does not exist');
      return null;
    }
  }

  // Get access token
  String? getAccessToken() {
    return _prefs.getString(_accessTokenKey);
  }

  // Get refresh token
  String? getRefreshToken() {
    return _prefs.getString(_refreshTokenKey);
  }

  // Get fcm token
  String? getFcmToken() {
    return _prefs.getString(_fcmTokenKey);
  }

  // Get language code
  String getLanguageCode() {
    return _prefs.getString(_languageCodeKey) ??
        'en'; // Defaulting to English if not found
  }

  // Reset session
  Future<void> resetSession() async {
    await _prefs.remove(_isLoggedInKey);
    await _prefs.remove(_therapistIdKey);
    await _prefs.remove(_therapistKey);
    await _prefs.remove(_accessTokenKey);
    await _prefs.remove(_refreshTokenKey);
    await _prefs.remove(_fcmTokenKey);
    await _prefs.remove(_languageCodeKey); // Removing language code too
  }

  // Check if therapist is logged in
  bool isLoggedIn() => _prefs.getBool(_isLoggedInKey) ?? false;

  // Set the logged-in status
  Future<void> setIsLoggedIn(bool value) async {
    await _prefs.setBool(_isLoggedInKey, value);
  }

  // Check if therapist is a first-time therapist
  bool isFirstTime() => _prefs.getBool(_firstTimerKey) ?? true;

  // Set the first-time therapist status
  Future<void> setIsFirstTime(bool value) async {
    await _prefs.setBool(_firstTimerKey, value);
  }

  // Set Locale
  Future<Locale> setLocale(String languageCode) async {
    await cacheLanguageCode(languageCode); // Cache the language code
    return _locale(languageCode);
  }

  // Get Locale
  Future<Locale> getLocale() async {
    String languageCode = getLanguageCode(); // Get the language code from cache
    return _locale(languageCode);
  }

  Locale _locale(String languageCode) {
    switch (languageCode) {
      case 'en':
        return Locale('en', 'US');
      case 'hi':
        return Locale('hi', 'IN');
      default:
        return Locale('en', 'US');
    }
  }
}
