import 'package:flutter/material.dart';
import '../models/models.dart';

/// Place Card Widget
/// Displays information about a nearby place (hospital, police, pharmacy)
/// with distance, address, and action buttons
class PlaceCard extends StatelessWidget {
  /// The place to display
  final NearbyPlace place;
  
  /// Callback when the call button is pressed
  final VoidCallback? onCallPressed;
  
  /// Callback when the directions button is pressed
  final VoidCallback? onDirectionsPressed;

  const PlaceCard({
    Key? key,
    required this.place,
    this.onCallPressed,
    this.onDirectionsPressed,
  }) : super(key: key);

  /// Get icon based on place type
  IconData _getPlaceIcon() {
    switch (place.placeType.toLowerCase()) {
      case 'hospital':
        return Icons.local_hospital;
      case 'police':
        return Icons.local_police;
      case 'pharmacy':
        return Icons.local_pharmacy;
      default:
        return Icons.location_on;
    }
  }

  /// Get color based on place type
  Color _getPlaceColor() {
    switch (place.placeType.toLowerCase()) {
      case 'hospital':
        return Colors.red;
      case 'police':
        return Colors.blue;
      case 'pharmacy':
        return Colors.green;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header: Icon and Place Name
            Row(
              children: [
                // Place icon
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: _getPlaceColor().withOpacity(0.2),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(
                    _getPlaceIcon(),
                    color: _getPlaceColor(),
                    size: 28,
                  ),
                ),
                const SizedBox(width: 12),
                
                // Name and distance
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Place name
                      Text(
                        place.name,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      
                      // Distance (if available)
                      if (place.distance != null)
                        Text(
                          '${place.distance!.toStringAsFixed(1)} km away',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey[600],
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
            
            const SizedBox(height: 10),
            
            // Address (if available)
            if (place.address != null) ...[
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.location_on_outlined,
                    size: 16,
                    color: Colors.grey[600],
                  ),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      place.address!,
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey[700],
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
            ],
            
            // Action buttons
            Row(
              children: [
                // Call button (if phone number available)
                if (place.phoneNumber != null && place.phoneNumber!.isNotEmpty)
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: onCallPressed,
                      icon: const Icon(Icons.call, size: 18),
                      label: const Text('Call'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _getPlaceColor(),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 8),
                      ),
                    ),
                  ),
                
                if (place.phoneNumber != null && place.phoneNumber!.isNotEmpty)
                  const SizedBox(width: 8),
                
                // Directions button
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: onDirectionsPressed,
                    icon: const Icon(Icons.directions, size: 18),
                    label: const Text('Directions'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.grey[600],
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 8),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
