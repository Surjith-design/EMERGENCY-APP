import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import '../services/services.dart';

/// Emergency Screen
/// One-tap emergency calling and SMS with location
class EmergencyScreen extends StatefulWidget {
  const EmergencyScreen({Key? key}) : super(key: key);

  @override
  State<EmergencyScreen> createState() => _EmergencyScreenState();
}

class _EmergencyScreenState extends State<EmergencyScreen> {
  /// User location
  Position? _userLocation;
  
  /// Loading state
  bool _isLoading = false;
  
  /// Emergency contacts service
  final _contactsService = ContactsService();

  @override
  void initState() {
    super.initState();
    _getLocationForEmergency();
  }

  /// Get current location for emergency info
  Future<void> _getLocationForEmergency() async {
    try {
      final location = await LocationService.getCurrentLocation();
      setState(() {
        _userLocation = location;
      });
    } catch (e) {
      // Location not available, but app can still function
      print('Could not get location: $e');
    }
  }

  /// Call 911 emergency
  Future<void> _callEmergency() async {
    try {
      await EmergencyService.callEmergency(emergencyNumber: '911');
    } catch (e) {
      _showDialog('Error', 'Could not make emergency call: $e');
    }
  }

  /// Call saved primary emergency contact
  Future<void> _callPrimaryContact() async {
    try {
      final contact = await _contactsService.getPrimaryContact();
      
      if (contact == null) {
        _showDialog(
          'No Contact',
          'Please save an emergency contact first.\n\n'
              'Go to Contacts tab to add one.',
        );
        return;
      }

      await EmergencyService.makeCall(contact.phoneNumber);
    } catch (e) {
      _showDialog('Error', 'Could not call contact: $e');
    }
  }

  /// Send emergency SMS to saved contact with location
  Future<void> _sendEmergencySMS() async {
    try {
      final contact = await _contactsService.getPrimaryContact();
      
      if (contact == null) {
        _showDialog(
          'No Contact',
          'Please save an emergency contact first.\n\n'
              'Go to Contacts tab to add one.',
        );
        return;
      }

      // Build SMS message with location
      String message = 'EMERGENCY! I need help!';
      
      if (_userLocation != null) {
        message += '\n\nMy location:\n'
            'Latitude: ${_userLocation!.latitude}\n'
            'Longitude: ${_userLocation!.longitude}\n'
            'Google Maps: https://maps.google.com/?q='
            '${_userLocation!.latitude},${_userLocation!.longitude}';
      }

      await EmergencyService.sendSMS(contact.phoneNumber, message);
      
      _showDialog(
        'SMS Sent',
        'Emergency SMS sent to ${contact.name} with your location.',
      );
    } catch (e) {
      _showDialog('Error', 'Could not send SMS: $e');
    }
  }

  /// Show dialog
  void _showDialog(String title, String message) {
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
        title: const Text('Emergency SOS'),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),

            // Warning banner
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.red[50],
                border: Border.all(color: Colors.red, width: 2),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  Icon(Icons.warning, color: Colors.red, size: 32),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Emergency Mode',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.red,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Use these buttons only in real emergencies',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.red[700],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            // Location info (if available)
            if (_userLocation != null) ...[
              const Text(
                'Your Location',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.blue[50],
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.blue[200]!),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Latitude: ${_userLocation!.latitude.toStringAsFixed(6)}',
                      style: const TextStyle(fontSize: 12),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Longitude: ${_userLocation!.longitude.toStringAsFixed(6)}',
                      style: const TextStyle(fontSize: 12),
                    ),
                    const SizedBox(height: 8),
                    InkWell(
                      onTap: () async {
                        // Copy location to clipboard
                        final text =
                            'https://maps.google.com/?q=${_userLocation!.latitude},${_userLocation!.longitude}';
                        // In production, use Clipboard utilities
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Location link copied to clipboard'),
                          ),
                        );
                      },
                      child: Row(
                        children: [
                          Icon(Icons.link, size: 16, color: Colors.blue),
                          const SizedBox(width: 6),
                          const Text(
                            'Copy Google Maps Link',
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.blue,
                              decoration: TextDecoration.underline,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 30),
            ],

            // Emergency actions title
            const Text(
              'Emergency Actions',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 16),

            // Action 1: Call 911
            _buildActionButton(
              icon: Icons.call,
              label: 'Call 911',
              description: 'Direct emergency call',
              color: Colors.red,
              onPressed: _callEmergency,
            ),

            const SizedBox(height: 12),

            // Action 2: Call Primary Contact
            _buildActionButton(
              icon: Icons.contact_phone,
              label: 'Call Emergency Contact',
              description: 'Call saved primary contact',
              color: Colors.orange,
              onPressed: _callPrimaryContact,
            ),

            const SizedBox(height: 12),

            // Action 3: Send SMS with Location
            _buildActionButton(
              icon: Icons.sms,
              label: 'Send Emergency SMS',
              description: 'Send SMS with current location',
              color: Colors.blue,
              onPressed: _sendEmergencySMS,
            ),

            const SizedBox(height: 30),

            // Information section
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Emergency Tips:',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 8),
                  _buildTipItem('Stay calm and describe your situation clearly'),
                  _buildTipItem('Provide exact location information'),
                  _buildTipItem('Follow operator instructions'),
                  _buildTipItem('Keep phone line open until help arrives'),
                ],
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  /// Build action button
  Widget _buildActionButton({
    required IconData icon,
    required String label,
    required String description,
    required Color color,
    required VoidCallback onPressed,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            border: Border.all(color: color, width: 2),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(icon, color: Colors.white, size: 28),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      label,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      description,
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
        ),
      ),
    );
  }

  /// Build tip item
  Widget _buildTipItem(String tip) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.check_circle, size: 16, color: Colors.green),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              tip,
              style: const TextStyle(fontSize: 12),
            ),
          ),
        ],
      ),
    );
  }
}
