/// Nearby Place Model
/// This class represents a place found near the user (hospital, police station, pharmacy)
class NearbyPlace {
  final String id;           // Unique identifier
  final String name;         // Place name
  final String placeType;    // Type: "hospital", "police", "pharmacy"
  final double latitude;     // GPS latitude coordinate
  final double longitude;    // GPS longitude coordinate
  final String? address;     // Street address (optional)
  final String? phoneNumber; // Contact number (optional)
  final double? distance;    // Distance in kilometers (optional)

  NearbyPlace({
    required this.id,
    required this.name,
    required this.placeType,
    required this.latitude,
    required this.longitude,
    this.address,
    this.phoneNumber,
    this.distance,
  });

  /// Convert place to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'placeType': placeType,
      'latitude': latitude,
      'longitude': longitude,
      'address': address,
      'phoneNumber': phoneNumber,
      'distance': distance,
    };
  }

  /// Create place from JSON data
  factory NearbyPlace.fromJson(Map<String, dynamic> json) {
    return NearbyPlace(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      placeType: json['placeType'] ?? '',
      latitude: json['latitude'] ?? 0.0,
      longitude: json['longitude'] ?? 0.0,
      address: json['address'],
      phoneNumber: json['phoneNumber'],
      distance: json['distance'],
    );
  }
}
