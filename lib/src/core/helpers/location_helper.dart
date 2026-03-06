import 'package:back_officemape/src/core/core.dart';
import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';

const GOOGLE_API_KEY = 'AIzaSyATgoPrkLX_NdCN1eRT8wSp_KXDdsVCPIA';

class LocationHelper {
  // static String generateLocationPreviewImage(double latitude,  double longitude ) {
  //   return 'https://maps.googleapis.com/maps/api/staticmap?center=&$latitude,$longitude&zoom=16&size=600x300&maptype=roadmap&markers=color:red%7Clabel:A%7C$latitude,$longitude&key=$GOOGLE_API_KEY';
  // }

  // static Future<String> getPlaceAddress(double lat, double lng) async {
  //   final url =
  //       'https://maps.googleapis.com/maps/api/geocode/json?latlng=$lat,$lng&key=$GOOGLE_API_KEY';
  //   final response = await http.get(Uri.parse(url));
  //   final resResults = json.decode(response.body)['results'];
  //    String formattedAddress="";
  //   if (resResults.length > 0) {
  //     formattedAddress = resResults[0]['formatted_address'];
  //   }

  //   return formattedAddress;
  // }

  // static Future<String> geLocationLog(double lat, double lng) async {
  //   final url =
  //       'https://maps.googleapis.com/maps/api/geocode/json?latlng=$lat,$lng&key=$GOOGLE_API_KEY';
  //   final response = await http.get(Uri.parse(url));
  //   final resResults = json.decode(response.body)['results'];
  //   String addressComponents='';
  //   if (resResults.length > 0) {
  //     addressComponents = json.decode(response.body)['results'][0].toString();
  //   }

  //   return addressComponents;
  // }

  static void requestPermission({
    required Function() onGranted,
    required Future Function() onNotGranted,
  }) async {
    LocationPermission permission = await Geolocator.checkPermission();
    if (permission != LocationPermission.always) {
      permission = await Geolocator.requestPermission();
      if (permission != LocationPermission.always) {
        await onNotGranted();
        requestPermission(onGranted: onGranted, onNotGranted: onNotGranted);
      } else {
        onGranted();
      }
    } else {
      onGranted();
    }
  }

  static Future<Map<String, dynamic>> getCurrentLocation(
      BuildContext context) async {
    Map<String, dynamic> _locationTracking = {};
    try {
      Position position = await Geolocator.getCurrentPosition(
          desiredAccuracy: LocationAccuracy.high);

      List<Placemark> p =
          await placemarkFromCoordinates(position.latitude, position.longitude);
      Placemark place = p[0];
      String currentAddress =
          "${place.thoroughfare}, ${place.subThoroughfare},${place.name},${place.subLocality}";

      _locationTracking.addAll({
        "geoLatitude": position.latitude.toString(),
        "geoLongitude": position.longitude.toString(),
        "geoAddress": currentAddress,
      });
      AppLogger.i('locationTracking $_locationTracking');
    } catch (e) {
      _locationTracking.addAll({
        "geoLocationLog": 'Permission Denied',
      });

      AppLogger.e('failed to get location tracking : ${e.toString()}');
    }
    return _locationTracking;
  }
}
