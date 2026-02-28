
import 'dart:ui';

import 'package:geolocator/geolocator.dart';

class LocationService{
  bool isPermissionEnabled(LocationPermission locationPermission) {
    return locationPermission == LocationPermission.whileInUse ||
        locationPermission == LocationPermission.always;
  }

  Future<bool> handleLocationPermission({
     VoidCallback? onSuccess,
  }) async {
    //check if user permission is given
    final LocationPermission locationPermission =
    await Geolocator.checkPermission();
    if (isPermissionEnabled(locationPermission)) {
      //check, is user GPS service enabled
      final bool isGpsEnabled =
      await Geolocator.isLocationServiceEnabled();
      if (isGpsEnabled) {
        onSuccess?.call();
        return true;
      } else {
        // if not, then open the location setting
        await Geolocator.openLocationSettings();
      }
    } else {
      //if not, then ask for permission
      final LocationPermission permission =
      await Geolocator.requestPermission();
      if (isPermissionEnabled(permission)) {
        handleLocationPermission(onSuccess: onSuccess);
      }
    }
    return false;
  }

  Future<Position?>getCurrentLocation() async {
    // //Check if user permission is given
    // final LocationPermission locationPermission =
    //     await Geolocator.checkPermission();

    final bool isSuccess = await handleLocationPermission();
    if(isSuccess){
      return Geolocator.getCurrentPosition();
    }
    return null;
  }

}