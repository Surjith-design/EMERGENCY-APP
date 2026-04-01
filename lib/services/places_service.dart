import '../models/models.dart';
import 'location_service.dart';

/// Places Service
/// Handles finding nearby hospitals, police stations, and pharmacies
/// Note: Uses mock data for demo. In production, integrate with Google Places API
class PlacesService {
  
  /// Mock data for hospitals
  /// In a real app, this would come from Google Places API
  static const List<Map<String, dynamic>> mockHospitals = [
    {
      'id': 'h1',
      'name': 'City Medical Hospital',
      'latitude': 40.7128,
      'longitude': -74.0060,
      'address': '123 Main St, New York',
      'phone': '+1-555-0100',
    },
    {
      'id': 'h2',
      'name': 'Emergency Care Center',
      'latitude': 40.7150,
      'longitude': -74.0070,
      'address': '456 Park Ave, New York',
      'phone': '+1-555-0101',
    },
    {
      'id': 'h3',
      'name': 'Community Hospital',
      'latitude': 40.7108,
      'longitude': -74.0050,
      'address': '789 5th Ave, New York',
      'phone': '+1-555-0102',
    },
  ];

  /// Mock data for police stations
  static const List<Map<String, dynamic>> mockPoliceStations = [
    {
      'id': 'p1',
      'name': 'Downtown Police Station',
      'latitude': 40.7135,
      'longitude': -74.0065,
      'address': '100 Center St, New York',
      'phone': '+1-911',
    },
    {
      'id': 'p2',
      'name': 'Midtown Police Precinct',
      'latitude': 40.7155,
      'longitude': -74.0075,
      'address': '200 E 42nd St, New York',
      'phone': '+1-911',
    },
  ];

  /// Mock data for pharmacies
  static const List<Map<String, dynamic>> mockPharmacies = [
    {
      'id': 'ph1',
      'name': 'HealthCare Pharmacy',
      'latitude': 40.7120,
      'longitude': -74.0055,
      'address': '300 Broadway, New York',
      'phone': '+1-555-0103',
    },
    {
      'id': 'ph2',
      'name': 'QuickMeds Pharmacy',
      'latitude': 40.7145,
      'longitude': -74.0080,
      'address': '500 Madison Ave, New York',
      'phone': '+1-555-0104',
    },
  ];

  /// Find nearby hospitals based on current location
  /// [userLatitude]: User's current latitude
  /// [userLongitude]: User's current longitude
  /// [radiusKm]: Search radius in kilometers (default 10km)
  /// Returns: List of nearby hospitals sorted by distance
  Future<List<NearbyPlace>> findNearbyHospitals(
    double userLatitude,
    double userLongitude, {
    double radiusKm = 10,
  }) async {
    return _findNearbyPlaces(
      mockHospitals,
      'hospital',
      userLatitude,
      userLongitude,
      radiusKm,
    );
  }

  /// Find nearby police stations based on current location
  Future<List<NearbyPlace>> findNearbyPoliceStations(
    double userLatitude,
    double userLongitude, {
    double radiusKm = 10,
  }) async {
    return _findNearbyPlaces(
      mockPoliceStations,
      'police',
      userLatitude,
      userLongitude,
      radiusKm,
    );
  }

  /// Find nearby pharmacies based on current location
  Future<List<NearbyPlace>> findNearbyPharmacies(
    double userLatitude,
    double userLongitude, {
    double radiusKm = 10,
  }) async {
    return _findNearbyPlaces(
      mockPharmacies,
      'pharmacy',
      userLatitude,
      userLongitude,
      radiusKm,
    );
  }

  /// Helper method to find nearby places
  /// Converts mock data to NearbyPlace objects and filters by distance
  static List<NearbyPlace> _findNearbyPlaces(
    List<Map<String, dynamic>> places,
    String placeType,
    double userLatitude,
    double userLongitude,
    double radiusKm,
  ) {
    final nearbyPlaces = <NearbyPlace>[];

    for (final place in places) {
      // Calculate distance using Haversine formula
      final distance = LocationService.calculateDistance(
        userLatitude,
        userLongitude,
        place['latitude'] as double,
        place['longitude'] as double,
      );

      // Only include places within radius
      if (distance <= radiusKm) {
        nearbyPlaces.add(
          NearbyPlace(
            id: place['id'] as String,
            name: place['name'] as String,
            placeType: placeType,
            latitude: place['latitude'] as double,
            longitude: place['longitude'] as double,
            address: place['address'] as String?,
            phoneNumber: place['phone'] as String?,
            distance: distance,
          ),
        );
      }
    }

    // Sort by distance (closest first)
    nearbyPlaces.sort((a, b) => (a.distance ?? 0).compareTo(b.distance ?? 0));
    return nearbyPlaces;
  }
}
