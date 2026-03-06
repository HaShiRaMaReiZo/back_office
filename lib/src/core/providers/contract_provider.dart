import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:back_officemape/src/core/core.dart';

class ContractProvider with ChangeNotifier {
  ContractProvider(this.accessToken, this._items);

  final String? accessToken;
  List<Map<String, dynamic>> _items = [];
  Map<String, dynamic> _item = {};

  List<Map<String, dynamic>> get items {
    return [..._items];
  }

  Map<String, dynamic> get item {
    return _item;
  }

  Future<void> getSearchedContractsForBOApp(
    Map<String, dynamic> conditions,
  ) async {
    final url = EnvConfig.baseUrl +
        '/contract/contract/get_searched_contracts_for_bo_app';
    AppLogger.d('url : $url');
    AppLogger.i('accessToken : $accessToken');
    try {
      if (accessToken != '') {
        final response = await http.post(
          Uri.parse(url),
          headers: {
            HttpHeaders.contentTypeHeader: 'application/json',
            HttpHeaders.acceptHeader: 'application/json',
            HttpHeaders.authorizationHeader: 'Bearer $accessToken'
          },
          body: json.encode(conditions),
        );

        final extractedResult =
            json.decode(response.body) as Map<String, dynamic>;

        AppLogger.d('response.body $extractedResult');
        final extractedData = extractedResult['data'];
        List<Map<String, dynamic>> searchContracts = List.from(extractedData);
        _items = searchContracts;
        AppLogger.i('searched contracts is successfully loaded');
        notifyListeners();
      }
    } catch (error) {
      //log.e('error', error);
      throw error;
    }
  }

  Future<void> getContractInfoForBOApp(
    int contractId,
    int contractSequence,
  ) async {
    final url = EnvConfig.baseUrl +
        '/contract/contract/$contractId/sequence/$contractSequence/get_contract_info_for_bo_app';

    AppLogger.d('url : $url');

    try {
      final response = await http.get(Uri.parse(url), headers: {
        HttpHeaders.contentTypeHeader: 'application/json',
        HttpHeaders.acceptHeader: 'application/json',
        HttpHeaders.authorizationHeader: 'Bearer $accessToken'
      });

      final extractedResult =
          json.decode(response.body) as Map<String, dynamic>;
      Map<String, dynamic> contractInfo = extractedResult['data'];
      _item = contractInfo;

      AppLogger.i('contract info: $contractInfo');
      notifyListeners();
    } catch (error) {
      // log.e('error', error);
      throw error;
    }
  }
}
