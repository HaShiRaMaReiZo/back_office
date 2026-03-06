import 'dart:convert';
import 'package:back_officemape/src/core/data/remote/models/responses/auth/account_info_response.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter/material.dart';

//r2oBOAppData
const String ACCOUNT_INFO_KEY = "account_info";
const String SKIPPED_VERSION = "skipped_version";
const String LAGUAGE_CODE = 'language_code';

//languages code
const String ENGLISH = 'en';
const String BURMESE = 'my';

class PrefsStore {
  late SharedPreferences _preferences;
  PrefsStore(SharedPreferences sharedPreferences) {
    _preferences = sharedPreferences;
  }

  setAccountInfo(AuthResponse authResponse) {
    _preferences.setString(ACCOUNT_INFO_KEY, json.encode(authResponse));
  }

  AuthResponse? get accountInfo {
    var data = _preferences.getString(ACCOUNT_INFO_KEY);
    if (data == null) {
      return null;
    }
    var map = json.decode(data);
    return map == null ? null : AuthResponse.fromJson(map);
  }

  String? get accessToken => accountInfo?.accessToken?? null;// interceptor, repo, provider
  bool get isAccessGrantedUser => assigments!= null && assigments!.isNotEmpty &&(assigments!.contains('boapp-ob-followup') ||
          assigments!.contains('boapp-ob-confirmation'));

  Future<void> clearAccountInfo() => _preferences.remove(ACCOUNT_INFO_KEY);

  int? get userId => accountInfo?.user.userId;
  String? get username => accountInfo?.user.userName;
  String? get userFullName => accountInfo?.user.userFullName;
  String? get userRemark => accountInfo?.user.userRemark;
  List<String>? get assigments => accountInfo?.user.assignments;

  setSkippedVersion(String currentVersion) {
    _preferences.setString(SKIPPED_VERSION, currentVersion);
  }

  String? get skippedVersion => _preferences.getString(SKIPPED_VERSION);


  setLocale(String languageCode) {
    _preferences.setString(LAGUAGE_CODE, languageCode);
  }

  Locale getLocale() {
    String languageCode = _preferences.getString(LAGUAGE_CODE) ?? "en";
    return _locale(languageCode);
  }

  Locale _locale(String languageCode) {
    switch (languageCode) {
      case ENGLISH:
        return Locale(ENGLISH, 'US');
      case BURMESE:
        return Locale(BURMESE, "MY");
      default:
        return Locale(ENGLISH, 'US');
    }
  }
}
