import 'package:geolocator/geolocator.dart';

/// Location Service
/// Handles GPS location permissions and getting user's current location
class LocationService {
  
  /// Check if location permission is granted
  /// Returns: true if permission is granted, false otherwise
  static Future<bool> checkLocationPermission() async {
    final status = await Geolocator.checkPermission();
    
    if (status == LocationPermission.denied) {
      // Permission denied, request it
      final result = await Geolocator.requestPermission();
      return result == LocationPermission.whileInUse ||
             result == LocationPermission.always;
    } else if (status == LocationPermission.deniedForever) {
      // Permission permanently denied, open app settings
      await Geolocator.openLocationSettings();
      return false;
    }
    
    return true;
  }

  /// Get current user location
  /// Returns Position object with latitude and longitude
  /// Throws exception if permission denied or other errors occur
  static Future<Position> getCurrentLocation() async {
    try {
      // Check permission first
      final hasPermission = await checkLocationPermission();
      
      if (!hasPermission) {
        throw Exception('Location permission not granted');
      }

      // Get current position with high accuracy
      final position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

      return position;
    } catch (e) {
      throw Exception('Error getting location: $e');
    }
  }

  /// Check if location service is enabled on device
  /// Returns: true if enabled, false otherwise
  static Future<bool> isLocationServiceEnabled() async {
    return await Geolocator.isLocationServiceEnabled();
  }

  /// Calculate distance between two coordinates in kilometers
  /// [startLatitude]: Starting point latitude
  /// [startLongitude]: Starting point longitude
  /// [endLatitude]: End point latitude
  /// [endLongitude]: End point longitude
  /// Returns: Distance in kilometers
  static double calculateDistance(
    double startLatitude,
    double startLongitude,
    double endLatitude,
    double endLongitude,
  ) {
    return Geolocator.distanceBetween(
      startLatitude,
      startLongitude,
      endLatitude,
      endLongitude,
    ) / 1000; // Convert meters to kilometers
  }
}
