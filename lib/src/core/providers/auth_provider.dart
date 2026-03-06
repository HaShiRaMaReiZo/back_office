import 'dart:async';


import 'package:back_officemape/src/core/data/local/prefs_store.dart';
import 'package:back_officemape/src/core/data/repositories/auth_repository.dart';
import 'package:back_officemape/src/core/utils/utils.dart';
import 'package:flutter/material.dart';


class LocalAuthProvider with ChangeNotifier {
  final PrefsStore _prefsStore;
  late bool isLoggedIn;

  LocalAuthProvider(this._prefsStore) {
    isLoggedIn = _prefsStore.accessToken.isNullOrEmpty;
  }

  Future<void> logout() async {
    await _prefsStore.clearAccountInfo();
    isLoggedIn = false;
    notifyListeners();
  }
}


class AuthProvider with ChangeNotifier {
  AuthRepository? _repo;
  AuthProvider({AuthRepository? repo}) {
    _repo = repo;
    refresh();
  }

  bool get isAuthenticated => _repo?.isLoggedIn ?? false;

  String? get accessToken => _repo?.accountInfo?.accessToken;

  Future<void> logout() async {
    await _repo?.clearUserInfo();
    refresh();
  }

  void refresh() {
    notifyListeners();
  }
}
