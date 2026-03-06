import 'dart:convert';
import 'dart:io';
import 'package:back_officemape/src/core/core.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class AppLoginJournalProvider with ChangeNotifier {
  AppLoginJournalProvider(this.accessToken, this._items);

  final String? accessToken;
  List<Map<String, dynamic>> _items = [];

  List<Map<String, dynamic>> get items {
    return [..._items];
  }

  Future<void> addNewJournal(Map<String, dynamic> journalData) async {
    final url = EnvConfig.baseUrl + '/system/apploginjournal';
    if (accessToken != '') {
      try {
        await http
            .post(
          Uri.parse(url),
          headers: {
            HttpHeaders.contentTypeHeader: 'application/json',
            HttpHeaders.acceptHeader: 'application/json',
            HttpHeaders.authorizationHeader: 'Bearer $accessToken'
          },
          body: json.encode(journalData),
        )
            .then((http.Response response) {
          Map<String, dynamic> _response =
              json.decode(response.body) as Map<String, dynamic>;
          AppLogger.i('apploginjournal response $_response');
        });
      } catch (error) {
       // AppLogger.e("apploginjournal error", error);
        throw (HttpException(error.toString()));
      }
    }
  }
}
