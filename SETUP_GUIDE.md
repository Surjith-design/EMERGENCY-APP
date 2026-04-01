# Setup & Development Guide 📖

## Project Setup

### Step 1: Install Flutter
If you haven't installed Flutter yet:
1. Download from [flutter.dev](https://flutter.dev)
2. Extract the ZIP file
3. Add Flutter to your PATH
4. Run `flutter doctor` to check installation

### Step 2: Create Android Emulator (or use physical device)
```bash
# List available emulators
flutter emulators

# Create a new emulator (if needed)
flutter emulators create --name Pixel_4
flutter emulators launch Pixel_4
```

### Step 3: Clone/Download the Project
```bash
cd Smart_Local_Help_App
```

### Step 4: Get Dependencies
```bash
flutter pub get
```

### Step 5: Run the App
```bash
# Run on connected device/emulator
flutter run

# Or specify device
flutter run -d <device-id>
```

---

## Understanding the Code Structure 🏗️

### `/lib/main.dart`
**Entry point of the app**
- Initializes Material App with theme
- Sets up bottom navigation
- Defines routes for navigation
- Manages overall app state

**Key Concepts:**
- `MainApp` is a StatefulWidget that manages tab switching
- Theme is configured for Material Design 3
- Color scheme uses red as primary color for emergency theme

### `/lib/screens/*`
**UI pages/screens of the app**

#### `home_screen.dart`
- Grid of 4 action buttons
- Quick tips section
- Entry point for all major features

#### `places_screen.dart`
- Shows nearby hospitals/police/pharmacies
- Calls `PlacesService` to find places
- Uses loading state and error handling
- Action buttons for calling and directions

#### `emergency_screen.dart`
- Emergency SOS functionality
- Shows current location
- Call 911 button
- Call emergency contact button
- Send SMS with location

#### `contacts_screen.dart`
- Add/Edit/Delete emergency contacts
- Stores up to 2 contacts
- Uses local storage (SharedPreferences)
- Shows primary contact highlighted

#### `first_aid_screen.dart`
- Expandable cards with first aid tips
- 8 different emergency scenarios
- Step-by-step instructions with numbering

### `/lib/services/*`
**Business logic & functionality**

#### `location_service.dart`
```dart
// Get current location
Position location = await LocationService.getCurrentLocation();

// Calculate distance between two points
double distance = LocationService.calculateDistance(lat1, lon1, lat2, lon2);

// Check permission
bool hasPermission = await LocationService.checkLocationPermission();
```

#### `contacts_service.dart`
```dart
// Save a contact
await contactsService.saveContact(contact);

// Get all contacts
List<EmergencyContact> contacts = await contactsService.getAllContacts();

// Delete contact
await contactsService.deleteContact(contactId);
```

#### `places_service.dart`
```dart
// Find nearby hospitals
List<NearbyPlace> hospitals = await placesService.findNearbyHospitals(lat, lng);

// Find nearby police stations
List<NearbyPlace> police = await placesService.findNearbyPoliceStations(lat, lng);

// Find nearby pharmacies
List<NearbyPlace> pharmacies = await placesService.findNearbyPharmacies(lat, lng);
```

#### `emergency_service.dart`
```dart
// Make a call
await EmergencyService.makeCall(phoneNumber);

// Send SMS
await EmergencyService.sendSMS(phoneNumber, message);

// Call 911
await EmergencyService.callEmergency();
```

### `/lib/models/*`
**Data structures**

#### `emergency_contact.dart`
```dart
EmergencyContact contact = EmergencyContact(
  id: '1',
  name: 'Mom',
  phoneNumber: '+1-555-1234',
  relation: 'Mother',
);
```

#### `nearby_place.dart`
```dart
NearbyPlace place = NearbyPlace(
  id: 'h1',
  name: 'City Hospital',
  placeType: 'hospital',
  latitude: 40.7128,
  longitude: -74.0060,
  address: '123 Main St',
  phoneNumber: '+1-555-0100',
  distance: 2.5, // kilometers
);
```

### `/lib/widgets/*`
**Reusable UI components**

#### `emergency_button.dart`
Large colorful button with icon and text
```dart
EmergencyButton(
  icon: Icons.local_hospital,
  label: 'Hospitals',
  color: Colors.red,
  onPressed: () {},
)
```

#### `place_card.dart`
Card displaying place information
```dart
PlaceCard(
  place: nearbyPlace,
  onCallPressed: () => handleCall(),
  onDirectionsPressed: () => handleDirections(),
)
```

#### `loading_overlay.dart`
Overlay showing loading spinner
```dart
LoadingOverlay(
  isLoading: _isLoading,
  message: 'Finding hospitals...',
  child: myWidget,
)
```

---

## How to Modify the App 🛠️

### Change Emergency Number
Edit `/lib/screens/emergency_screen.dart`:
```dart
// Line 36: Change from '911' to your country's number
await EmergencyService.callEmergency(emergencyNumber: '112'); // EU
```

### Add More First Aid Tips
Edit `/lib/screens/first_aid_screen.dart`:
```dart
final tips = [
  // Add new FirstAidTip here
  FirstAidTip(
    title: 'Your Topic',
    icon: Icons.your_icon,
    steps: [
      'Step 1',
      'Step 2',
      'Step 3',
    ],
  ),
];
```

### Change Search Radius
Edit `/lib/services/places_service.dart`:
```dart
// Line 137: Default is 10km, change radiusKm parameter
Future<List<NearbyPlace>> findNearbyHospitals(
  double userLatitude,
  double userLongitude, {
  double radiusKm = 15, // Changed from 10 to 15
})
```

### Add More Mock Places
Edit `/lib/services/places_service.dart`:
```dart
static const List<Map<String, dynamic>> mockHospitals = [
  {
    'id': 'h1',
    'name': 'Hospital Name',
    'latitude': 40.7128,
    'longitude': -74.0060,
    'address': 'Street Address',
    'phone': '+1-555-0100',
  },
  // Add more hospitals here
];
```

### Integrate Real Google Places API
1. Get API key from Google Cloud Console
2. Install: `flutter pub add google_maps_webservice`
3. Replace mock data in `places_service.dart` with real API calls

### Change App Colors
Edit `/lib/main.dart`:
```dart
// Line 23: Change primary color
primaryColor: Colors.blue, // Changed from red to blue

// Line 36: Change color scheme seed
seedColor: Colors.blue,
```

### Customize Theme
Edit `/lib/main.dart` `ThemeData` section:
```dart
// Modify these properties:
appBarTheme: const AppBarTheme(
  backgroundColor: Colors.red,      // Change app bar color
  // Add more customizations
),
```

---

## Common Tasks 🎯

### Add a New Screen
1. Create file in `/lib/screens/my_screen.dart`
2. Create StatelessWidget or StatefulWidget
3. Add to screens index file
4. Import in `main.dart`
5. Add navigation route

### Add a New Service
1. Create file in `/lib/services/my_service.dart`
2. Create methods for business logic
3. Add to services index file
4. Import and use in screens

### Add Error Handling
```dart
try {
  // Your code
  await LocationService.getCurrentLocation();
} catch (e) {
  // Show error to user
  _showErrorDialog('Error: ${e.toString()}');
}
```

### Show Loading State
```dart
LoadingOverlay(
  isLoading: _isLoading,
  message: 'Loading...',
  child: MyWidget(),
)
```

---

## Testing Tips 🧪

### Test Location Service
1. Run app on emulator
2. Go to Android Emulator settings
3. Set location to specific coordinates
4. Go to Home → Tap Hospital/Police/Pharmacy button
5. Should show nearby places

### Test Emergency Calls
1. Physical device: Actually dials the number
2. Emulator: May show "Call failed" message
3. To test: Use a real device or reduce call to console log

### Test Contacts Storage
1. Add a contact
2. Restart app (hot restart)
3. Contact should still be there
4. Data persists using SharedPreferences

### Test SMS Functionality
1. Physical device only
2. Tap "Emergency" → "Send Emergency SMS"
3. Phone SMS dialog appears with pre-filled message
4. Can send to any contact

---

## Performance Optimization ⚡

### Already Implemented:
- ✅ Lazy loading of place lists
- ✅ Efficient state management
- ✅ Local storage (no unnecessary API calls)
- ✅ Proper error handling
- ✅ Loading indicators for UX

### Further Optimizations:
- Use `const` constructors where possible
- Cache API responses
- Use `RepaintBoundary` for complex widgets
- Optimize images in assets
- Use `ListView.builder` for large lists

---

## Debugging 🐛

### Enable Debug Logging
```bash
flutter run -v
```

### Use Print Statements
```dart
print('Debug: User location: $position');
```

### Use Dart DevTools
```bash
flutter pub global activate devtools
devtools
# Then open in browser on http://localhost:9100
```

### Hot Reload vs Hot Restart
```bash
# Hot Reload - keeps app state (faster)
r

# Hot Restart - full restart (slower but clears state)
R

# Stop
q
```

---

## Building for Release 📦

### Android APK
```bash
flutter build apk --release
# Output: build/app/outputs/flutter-apk/app-release.apk
```

### Android App Bundle
```bash
flutter build appbundle --release
# Output: build/app/outputs/bundle/release/app-release.aab
```

### For iOS
```bash
flutter build ios --release
# Then use Xcode to build and deploy
```

---

## Troubleshooting Common Issues 🔧

### "flutter" command not found
- Add Flutter to PATH environment variable
- Restart terminal/IDE

### pubspec.lock conflicts
```bash
flutter clean
flutter pub get
```

### Build fails
```bash
flutter clean
flutter pub get
flutter run
```

### Location permission not asked
- Run on Android 6.0+ device/emulator
- Android asks runtime permissions in app

### Hot reload not working
- Use hot restart: press R
- Or stop and run again

---

## Next Steps 🚀

1. **Run the app** - Follow Step 5 above
2. **Explore screens** - Navigate through all tabs
3. **Test features** - Try location, contacts, emergency
4. **Read code comments** - Understand each function
5. **Modify code** - Try changing colors, text, adding features
6. **Expand features** - Add new functionality

---

**Happy coding! 🎉 Feel free to modify and extend this app!**
