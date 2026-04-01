/// Emergency Contact Model
/// This class represents an emergency contact saved by the user
class EmergencyContact {
  final String id;           // Unique identifier
  final String name;         // Contact name
  final String phoneNumber;  // Contact phone number
  final String relation;     // Relationship (e.g., "Mother", "Doctor")

  EmergencyContact({
    required this.id,
    required this.name,
    required this.phoneNumber,
    required this.relation,
  });

  /// Convert contact to JSON for storage
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'phoneNumber': phoneNumber,
      'relation': relation,
    };
  }

  /// Create contact from JSON data
  factory EmergencyContact.fromJson(Map<String, dynamic> json) {
    return EmergencyContact(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      phoneNumber: json['phoneNumber'] ?? '',
      relation: json['relation'] ?? '',
    );
  }
}
