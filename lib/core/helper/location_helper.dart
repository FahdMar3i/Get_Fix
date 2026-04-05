import 'package:geolocator/geolocator.dart';
import 'package:latlong2/latlong.dart';

class LocationHelper {
  static Future<LatLng?> getCurrentLocation() async {
    bool serviceEnabled;
    LocationPermission permission;

    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) return null;

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) return null;
    }

    if (permission == LocationPermission.deniedForever) return null;

    try {
      final position = await Geolocator.getCurrentPosition().timeout(const Duration(seconds: 5));
      return LatLng(position.latitude, position.longitude);
    } catch (e) {
      final lastPos = await Geolocator.getLastKnownPosition();
      if (lastPos != null) {
        return LatLng(lastPos.latitude, lastPos.longitude);
      }
      return null;
    }
  }

  static double calculateDistance(LatLng point1, LatLng point2) {
    // Distance in meters
    final distanceInMeters = Geolocator.distanceBetween(
      point1.latitude,
      point1.longitude,
      point2.latitude,
      point2.longitude,
    );
    // Convert to kilometers
    return distanceInMeters / 1000;
  }
}
