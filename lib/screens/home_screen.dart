import 'package:flutter/material.dart';
import '../widgets/widgets.dart';

/// Home Screen
/// Main screen with 4 action buttons for finding nearby places and emergency SOS
class HomeScreen extends StatelessWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header section
          const SizedBox(height: 20),
          
          // Welcome text
          const Text(
            'Smart Local Help',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Colors.red,
            ),
          ),
          
          // Subtitle
          Text(
            'Quick access to emergency services',
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey[600],
            ),
          ),
          
          const SizedBox(height: 30),
          
          // Main action buttons - 2x2 grid
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 1,
            children: [
              // Button 1: Find Hospitals
              EmergencyButton(
                icon: Icons.local_hospital,
                label: 'Hospitals',
                subtitle: 'Find nearby',
                color: Colors.red[400]!,
                onPressed: () {
                  // Navigate to hospitals screen
                  Navigator.of(context).pushNamed('/places', arguments: 'hospital');
                },
              ),
              
              // Button 2: Find Police Stations
              EmergencyButton(
                icon: Icons.local_police,
                label: 'Police',
                subtitle: 'Find nearby',
                color: Colors.blue[400]!,
                onPressed: () {
                  // Navigate to police stations screen
                  Navigator.of(context).pushNamed('/places', arguments: 'police');
                },
              ),
              
              // Button 3: Find Pharmacies
              EmergencyButton(
                icon: Icons.local_pharmacy,
                label: 'Pharmacies',
                subtitle: 'Find nearby',
                color: Colors.green[400]!,
                onPressed: () {
                  // Navigate to pharmacies screen
                  Navigator.of(context).pushNamed('/places', arguments: 'pharmacy');
                },
              ),
              
              // Button 4: Emergency SOS
              EmergencyButton(
                icon: Icons.call,
                label: 'Emergency',
                subtitle: 'SOS',
                color: Colors.red[700]!,
                onPressed: () {
                  // Navigate to emergency SOS screen
                  Navigator.of(context).pushNamed('/emergency');
                },
              ),
            ],
          ),
          
          const SizedBox(height: 30),
          
          // Info cards section
          const Text(
            'Quick Tips',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          
          const SizedBox(height: 12),
          
          // Tip 1: Always have contacts saved
          _buildTipCard(
            icon: Icons.contact_phone,
            title: 'Save Contacts',
            description: 'Add emergency contacts in the Contacts tab',
          ),
          
          // Tip 2: Enable location
          _buildTipCard(
            icon: Icons.location_on,
            title: 'Enable Location',
            description: 'Allow GPS access to find nearby services',
          ),
          
          // Tip 3: First Aid Tips
          _buildTipCard(
            icon: Icons.info,
            title: 'First Aid Guide',
            description: 'Check the First Aid tab for emergency tips',
          ),
          
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  /// Helper widget to build tip cards
  /// [icon]: Icon to display
  /// [title]: Tip title
  /// [description]: Tip description
  Widget _buildTipCard({
    required IconData icon,
    required String title,
    required String description,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            // Icon
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.blue[100],
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(icon, color: Colors.blue, size: 24),
            ),
            
            const SizedBox(width: 12),
            
            // Text content
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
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
    );
  }
}
