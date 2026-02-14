import 'package:geolocator/geolocator.dart';


class PermissionService {
  PermissionService._priveteConstroctor();
  static PermissionService instance = PermissionService._priveteConstroctor();

  Future<bool> userLocationPermission() async {
    LocationPermission userLocationPermission =
        await Geolocator.checkPermission();
    bool locationService = await Geolocator.isLocationServiceEnabled();

    if (!locationService) {
      locationService = await Geolocator.openLocationSettings();
      if(!locationService)return false;
    }


    if (userLocationPermission == LocationPermission.deniedForever) {
      await Geolocator.openAppSettings();
     
    }

    if (userLocationPermission == LocationPermission.denied || userLocationPermission == LocationPermission.unableToDetermine) {

      userLocationPermission = await Geolocator.requestPermission();

      if (userLocationPermission == LocationPermission.deniedForever || userLocationPermission == LocationPermission.denied) {
        await Geolocator.openAppSettings();
        
      }
    }

    if (userLocationPermission == LocationPermission.always ||
        userLocationPermission == LocationPermission.whileInUse) {
      if (locationService) {
        return true;
      }
    }
    return locationService;
  }
}
