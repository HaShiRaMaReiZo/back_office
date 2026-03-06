import 'dart:convert';

import 'package:back_officemape/src/core/data/remote/api_client.dart';
import 'package:back_officemape/src/core/models/userInfo/store_contact_model.dart';
import 'package:dio/dio.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../../../core.dart';
import '../models/store_user_info_response.dart';

class StoreUserInfoService {
  Future<void> storeCallLogs(List<StoreContactModel> contactList) async {
    var storeCallLogsEndpoints =
        EnvConfig.baseUrl + "/ref/device_info/store_contacts";
    final prefs = PrefsStore(await SharedPreferences.getInstance());
    final token = prefs.accessToken;

    final payload = {"data": contactList};

    final resp = await http.post(Uri.parse(storeCallLogsEndpoints),
        headers: {
          "app-id": "4",
          "Authorization": "Bearer $token",
        },
        body: payload);

    if (resp.statusCode == 200) {
      StoreUserInfoResponse response =
          StoreUserInfoResponse(json.decode(resp.body));
      print("STORE CALLLOGS => ${response.statusMessage}");
    }
  }
}


/*{
    "status_code": "SUCCESS",
    "status_message": "Successfully stored call logs for device imei no device-1111"
}*/
