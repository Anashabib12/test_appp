import 'dart:developer';
import 'package:flutter/cupertino.dart';
import 'package:shared_preferences/shared_preferences.dart';


class StorageService {
  SharedPreferences? _prefs;

  Future<void> init() async {
    try {
      _prefs = await SharedPreferences.getInstance();
    } catch (e, s) {
      log(e.toString(), stackTrace: s);
    }
  }

  static const String _accessTokenKey = 'access-token';
  static const String _refreshTokenKey = 'refresh-token';
  static const String _userDataKey = 'user-data';
  static const String _isGuestUserKey = 'is-guest-user';
  static const String _languageKey = 'language';

  Future<void> saveAccessToken(String? token) async {
    debugPrint('Saving access token: $token');

    if (token == null) {
      return;
    }
    debugPrint('Saving access token: $token');
    await _prefs?.setString(_accessTokenKey, token);
  }

  String? getAccessToken() {
    return _prefs?.getString(_accessTokenKey);
  }

  Future<void> saveRefreshToken(String? refreshToken) async {
    if (refreshToken == null) {
      return;
    }
    debugPrint('Saving access token: $refreshToken');

    await _prefs?.setString(_refreshTokenKey, refreshToken);
  }

  String? getRefreshToken() {
    return _prefs?.getString(_refreshTokenKey);
  }

  Future<void> saveUserData(String userJson) async {
    await _prefs?.setString(_userDataKey, userJson);
  }

  String? getUserData() {
    return _prefs?.getString(_userDataKey);
  }

  Future<void> saveLanguage(Locale locale) async {
    await _prefs?.setString(_languageKey, locale.languageCode);
  }

  Locale? getLanguage() {
    final languageCode = _prefs?.getString(_languageKey);
    if (languageCode == null) {
      return null;
    }
    return Locale(languageCode);
  }

  Future<void> saveIsGuestUser(bool isGuestUser) async {
    await _prefs?.setBool(_isGuestUserKey, isGuestUser);
    // Get.find<UniversalController>().isGuestLogin.value = isGuestUser;
  }

  bool getIsGuestUser() {
    return _prefs?.getBool(_isGuestUserKey) ?? false;
  }

  bool? get isGuest {
    return _prefs?.getBool(_isGuestUserKey);
  }

  Future<void> clear() async {
    await _prefs?.clear();
  }
}
