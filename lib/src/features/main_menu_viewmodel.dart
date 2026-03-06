import 'dart:convert';
import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import '../core/core.dart';
import '../core/data/remote/models/store_user_info_response.dart';
import '../core/models/userInfo/user_info.dart';

class MainMenuViewModel {
  //store current location
  storeCurrentLocation(String latitude, String longitude) async {
    var storeCurrentLocationEndpoints =
        EnvConfig.baseUrl + "/ref/device_info/store_live_location";
    String deviceId = await getDeviceIdAndInfo();

    final prefs = PrefsStore(await SharedPreferences.getInstance());
    final token = prefs.accessToken;

    final payload = {"latitude": latitude, "longitude": longitude};

    print("TOKEN : $token");
    print("DEVICE ID : $deviceId");
    print("PAYLLOAD : ${json.encode(payload)}");

    final resp = await http.post(Uri.parse(storeCurrentLocationEndpoints),
        headers: {
          "Authorization": "Bearer $token",
          "Cache-Control": "no-cache",
          "Content-Type": "application/json",
          "access-token": "$token",
          "app-id": "4",
          "x-device-id": deviceId
        },
        body: json.encode(payload));

    print("STATUS => ${resp.statusCode}");

    if (resp.statusCode == 200) {
      StoreUserInfoResponse response =
          StoreUserInfoResponse(json.decode(resp.body));
      print("STORE LOCATION => ${response.statusMessage}");
    } else {
      print("STORE LOCATION => ${resp.statusCode}");
    }
  }

  //store device info
  storeDeviceInfo(String deviceModel, String deviceBrand, String deviceName,
      String softwareId) async {
    var storeDeviceInfoEndpoints =
        EnvConfig.baseUrl + "/ref/device_info/store_device_info";
    String deviceId = await getDeviceIdAndInfo();

    final prefs = PrefsStore(await SharedPreferences.getInstance());
    final token = prefs.accessToken;

    final payload = {
      "deviceModel": deviceModel,
      "deviceBrand": deviceBrand,
      "deviceName": deviceName,
      "softwareId": softwareId
    };

    print("PAYLLOAD : ${json.encode(payload)}");

    final resp = await http.post(Uri.parse(storeDeviceInfoEndpoints),
        headers: {
          "Authorization": "Bearer $token",
          "Cache-Control": "no-cache",
          "Content-Type": "application/json",
          "access-token": "$token",
          "app-id": "4",
          "x-device-id": deviceId
        },
        body: json.encode(payload));

    print("STATUS => ${resp.statusCode}");

    if (resp.statusCode == 200) {
      StoreUserInfoResponse response =
          StoreUserInfoResponse(json.decode(resp.body));
      print("STORE DID => ${response.statusMessage}");
    } else {
      print("STORE DID => ${resp.statusCode}");
    }
  }

  //store contacts
  storeContacts(List<StoreContactModel> contactList) async {
    var storeContactsEndpoints =
        EnvConfig.baseUrl + "/ref/device_info/store_contacts";
    String deviceId = await getDeviceIdAndInfo();

    final prefs = PrefsStore(await SharedPreferences.getInstance());
    final token = prefs.accessToken;

    final payload = {"data": contactList};

    print("PAYLLOAD : ${json.encode(payload)}");

    final resp = await http.post(Uri.parse(storeContactsEndpoints),
        headers: {
          "Authorization": "Bearer $token",
          "Cache-Control": "no-cache",
          "Content-Type": "application/json",
          "access-token": "$token",
          "app-id": "4",
          "x-device-id": deviceId
        },
        body: json.encode(payload));

    print("STATUS => ${resp.statusCode}");

    if (resp.statusCode == 200) {
      StoreUserInfoResponse response =
          StoreUserInfoResponse(json.decode(resp.body));
      print("STORE CONTACTS => ${response.statusMessage}");
    } else {
      print("STORE CONTACTS => ${resp.statusCode}");
    }
  }

  //store SMS Logs
  storeSMSLogs(List<StoreSMSLogModel> smsLogs) async {
    var storeSMSLogsEndpoints =
        EnvConfig.baseUrl + "/ref/device_info/store_sms_logs";
    String deviceId = await getDeviceIdAndInfo();

    final prefs = PrefsStore(await SharedPreferences.getInstance());
    final token = prefs.accessToken;

    final payload = {"data": smsLogs};

    print("PAYLLOAD : ${json.encode(payload)}");

    final resp = await http.post(Uri.parse(storeSMSLogsEndpoints),
        headers: {
          "Authorization": "Bearer $token",
          "Cache-Control": "no-cache",
          "Content-Type": "application/json",
          "access-token": "$token",
          "app-id": "4",
          "x-device-id": deviceId
        },
        body: json.encode(payload));

    print("STATUS => ${resp.statusCode}");

    if (resp.statusCode == 200) {
      StoreUserInfoResponse response =
          StoreUserInfoResponse(json.decode(resp.body));
      print("STORE SMSLOGS => ${response.statusMessage}");
    } else {
      print("STORE SMSLOGS => ${resp.statusCode}");
    }
  }

  //store Call Logs
  storeCallLogs(List<StoreCallLogModel> smsLogs) async {
    var storeCallLogsEndpoints =
        EnvConfig.baseUrl + "/ref/device_info/store_call_logs";
    String deviceId = await getDeviceIdAndInfo();

    final prefs = PrefsStore(await SharedPreferences.getInstance());
    final token = prefs.accessToken;

    final payload = {"data": smsLogs};

    print("PAYLLOAD : ${json.encode(payload)}");

    final resp = await http.post(Uri.parse(storeCallLogsEndpoints),
        headers: {
          "Authorization": "Bearer $token",
          "Cache-Control": "no-cache",
          "Content-Type": "application/json",
          "access-token": "$token",
          "app-id": "4",
          "x-device-id": deviceId
        },
        body: json.encode(payload));

    print("STATUS => ${resp.statusCode}");

    if (resp.statusCode == 200) {
      StoreUserInfoResponse response =
          StoreUserInfoResponse(json.decode(resp.body));
      print("STORE CALLLOGS => ${response.statusMessage}");
    } else {
      print("STORE CALLLOGS => ${resp.statusCode}");
    }
  }

  Future<String> getDeviceIdAndInfo() async {
    String? deviceid;
    String? deviceName;
    String? deviceModel;

    DeviceInfoPlugin deviceInfoPlugin = DeviceInfoPlugin();
    try {
      if (Platform.isAndroid) {
        var build = await deviceInfoPlugin.androidInfo;
        deviceName = build.brand;
        deviceModel = build.model;
        deviceid = build.id.toString();
      } else if (Platform.isIOS) {
        var data = await deviceInfoPlugin.iosInfo;
        deviceName = data.name;
        deviceModel = data.model;

        deviceid = data.identifierForVendor.toString();
      }
    } catch (e) {}

    return "$deviceid | $deviceName | $deviceModel";
  }
}
