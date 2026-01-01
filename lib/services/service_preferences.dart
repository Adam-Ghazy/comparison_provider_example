// ignore_for_file: prefer_const_declarations, unused_field

import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

import '../modules/profile/models/user_me_model.dart';

class PreferenceService {
  static late SharedPreferences _preferences;

  static final _keyToken = 'token';
  static final _keyProfileMe = 'profileMe';

  static Future init() async {
    _preferences = await SharedPreferences.getInstance();
    return _preferences;
  }

  static Future clear() async {
    _preferences.remove(_keyToken);
    _preferences.remove(_keyProfileMe);
  }

  static Future setToken(String token) async {
    await _preferences.setString(_keyToken, token);
  }

  static String? getToken() {
    final data = _preferences.getString(_keyToken);

    if (data != null) return data;
    return null;
  }

  static Future setProfileMe(Map data) async {
    String dataEncode = jsonEncode(data);
    await _preferences.setString(_keyProfileMe, dataEncode);
  }

  static UserMeModel? getProfileMe() {
    final data = _preferences.getString(_keyProfileMe);
    if (data != null) return UserMeModel.fromJson(jsonDecode(data));
    return null;
  }
}
