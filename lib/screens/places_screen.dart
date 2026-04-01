import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import '../services/services.dart';
import '../models/models.dart';
import '../widgets/widgets.dart';

/// Places Screen
/// Shows nearby hospitals, police stations, or pharmacies based on user location
class PlacesScreen extends StatefulWidget {
  /// Type of place to find: 'hospital', 'police', or 'pharmacy'
  final String placeType;

  const PlacesScreen({
    Key? key,
    required this.placeType,
  }) : super(key: key);

  @override
  State<PlacesScreen> createState() => _PlacesScreenState();
}

class _PlacesScreenState extends State<PlacesScreen> {
  /// List of nearby places found
  List<NearbyPlace> _nearbyPlaces = [];
  
  /// Loading state
  bool _isLoading = false;
  
  /// Error message
  String? _errorMessage;
  
  /// User location
  Position? _userLocation;

  @override
  void initState() {
    super.initState();
    _findNearbyPlaces();
  }

  /// Find nearby places based on user location and place type
  Future<void> _findNearbyPlaces() async {
    try {
      setState(() {
        _isLoading = true;
        _errorMessage = null;
      });

      // Check if location service is enabled
      final isLocationEnabled = await LocationService.isLocationServiceEnabled();
      if (!isLocationEnabled) {
        setState(() {
          _errorMessage = 'Please enable location services';
          _isLoading = false;
        });
        return;
      }

      // Get current user location
      _userLocation = await LocationService.getCurrentLocation();

      final placesService = PlacesService();
      List<NearbyPlace> places;

      // Find places based on type
      switch (widget.placeType) {
        case 'hospital':
          places = await placesService.findNearbyHospitals(
            _userLocation!.latitude,
            _userLocation!.longitude,
          );
          break;
        case 'police':
          places = await placesService.findNearbyPoliceStations(
            _userLocation!.latitude,
            _userLocation!.longitude,
          );
          break;
        case 'pharmacy':
          places = await placesService.findNearbyPharmacies(
            _userLocation!.latitude,
            _userLocation!.longitude,
          );
          break;
        default:
          throw Exception('Unknown place type');
      }

      setState(() {
        _nearbyPlaces = places;
        _isLoading = false;
      });

      // Show message if no places found
      if (places.isEmpty) {
        setState(() {
          _errorMessage = 'No ${widget.placeType}s found nearby. Try expanding the search radius.';
        });
      }
    } catch (e) {
      setState(() {
        _errorMessage = 'Error: ${e.toString()}';
        _isLoading = false;
      });
    }
  }

  /// Get screen title based on place type
  String _getTitle() {
    switch (widget.placeType) {
      case 'hospital':
        return 'Nearby Hospitals';
      case 'police':
        return 'Nearby Police Stations';
      case 'pharmacy':
        return 'Nearby Pharmacies';
      default:
        return 'Nearby Places';
    }
  }

  /// Get icon based on place type
  IconData _getIcon() {
    switch (widget.placeType) {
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

  /// Handle call button press
  void _handleCall(NearbyPlace place) async {
    if (place.phoneNumber != null && place.phoneNumber!.isNotEmpty) {
      try {
        await EmergencyService.makeCall(place.phoneNumber!);
      } catch (e) {
        _showErrorDialog('Failed to make call: ${e.toString()}');
      }
    }
  }

  /// Handle directions button press
  void _handleDirections(NearbyPlace place) {
    // TODO: Integrate with Google Maps or other maps service
    _showInfoDialog(
      'Open Directions',
      'Coordinates: ${place.latitude}, ${place.longitude}\n\n'
          'Name: ${place.name}\n'
          'In a real app, this would open Google Maps with directions.',
    );
  }

  /// Show error dialog
  void _showErrorDialog(String message) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Error'),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  /// Show info dialog
  void _showInfoDialog(String title, String message) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_getTitle()),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: LoadingOverlay(
        isLoading: _isLoading,
        message: 'Finding ${widget.placeType}s...',
        child: Column(
          children: [
            // Error message display
            if (_errorMessage != null)
              Container(
                margin: const EdgeInsets.all(12),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.orange[100],
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.orange[400]!),
                ),
                child: Row(
                  children: [
                    Icon(Icons.warning, color: Colors.orange[700]),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        _errorMessage!,
                        style: TextStyle(
                          fontSize: 13,
                          color: Colors.orange[900],
                        ),
                      ),
                    ),
                  ],
                ),
              ),

            // List of nearby places
            Expanded(
              child: _nearbyPlaces.isEmpty
                  ? _buildEmptyState()
                  : ListView.builder(
                      itemCount: _nearbyPlaces.length,
                      itemBuilder: (context, index) {
                        final place = _nearbyPlaces[index];
                        return PlaceCard(
                          place: place,
                          onCallPressed: () => _handleCall(place),
                          onDirectionsPressed: () => _handleDirections(place),
                        );
                      },
                    ),
            ),

            // Refresh button
            Padding(
              padding: const EdgeInsets.all(16),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: _findNearbyPlaces,
                  icon: const Icon(Icons.refresh),
                  label: const Text('Refresh'),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    backgroundColor: Colors.blue,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Build empty state widget when no places found
  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(_getIcon(), size: 64, color: Colors.grey[400]),
          const SizedBox(height: 16),
          Text(
            'No ${widget.placeType}s found',
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(
            'Try enabling location or check your connection',
            style: TextStyle(color: Colors.grey[600]),
          ),
        ],
      ),
    );
  }
}
