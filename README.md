# Smart Local Help App 🚨

A beginner-friendly Flutter emergency help application that provides quick access to nearby hospitals, police stations, pharmacies, and emergency services.

## Features 🎯

### 1. **Home Screen** 🏠
- 4 main action buttons:
  - Find Nearby Hospitals
  - Find Nearby Police Stations
  - Find Nearby Pharmacies
  - Emergency SOS
- Quick tips section for user guidance
- Clean Material Design UI

### 2. **Location Feature** 📍
- Uses GPS to get current user location
- Automatically finds nearby places within 10km radius
- Shows distance to each location
- Displays address and phone number

### 3. **Emergency SOS** 🆘
- One-tap calling to 911
- Call saved emergency contact
- Send emergency SMS with location coordinates
- GPS location link for easy map access
- Emergency tips displayed

### 4. **Emergency Contacts** 📞
- Save up to 2 emergency contacts locally
- Store name, phone number, and relation
- Edit and delete contacts
- Primary contact marked for quick access
- Data persisted locally on device

### 5. **First Aid Tips** 🏥
- Offline first aid guide
- Expandable cards with step-by-step instructions:
  - CPR (Cardiopulmonary Resuscitation)
  - Choking
  - Severe Bleeding
  - Burns
  - Shock
  - Poisoning
  - Fractures & Sprains
  - Head/Neck/Spine Injuries
- Easy to read and understand

### 6. **Clean UI** 🎨
- Material Design 3
- Color-coded by emergency type:
  - Red for Emergency/Hospitals
  - Blue for Police
  - Green for Pharmacies
- Bottom navigation for easy access
- Loading indicators for better UX
- Error handling with user-friendly messages

## Project Structure 📁

```
lib/
├── main.dart              # App entry point & main navigation
├── screens/
│   ├── home_screen.dart           # Home with 4 action buttons
│   ├── places_screen.dart         # Nearby places finder
│   ├── emergency_screen.dart      # Emergency SOS screen
│   ├── contacts_screen.dart       # Emergency contacts management
│   ├── first_aid_screen.dart      # First aid tips
│   └── screens.dart               # Screens index
├── services/
│   ├── location_service.dart      # GPS location handling
│   ├── contacts_service.dart      # Local contact storage
│   ├── places_service.dart        # Nearby places finder
│   ├── emergency_service.dart     # Call & SMS functionality
│   └── services.dart              # Services index
├── models/
│   ├── emergency_contact.dart     # Contact data model
│   ├── nearby_place.dart          # Place data model
│   └── models.dart                # Models index
└── widgets/
    ├── emergency_button.dart      # Custom action button
    ├── place_card.dart            # Place information card
    ├── loading_overlay.dart       # Loading indicator overlay
    └── widgets.dart               # Widgets index
```

## Technologies Used 🛠️

- **Flutter** - UI Framework
- **Dart** - Programming Language
- **Material Design 3** - UI Design System
- **geolocator** - GPS Location Services
- **google_maps_flutter** - Maps Integration (ready)
- **google_maps_webservice** - Google Places API (ready)
- **url_launcher** - Phone Calls & SMS
- **shared_preferences** - Local Storage for Contacts

## Setup Instructions 🚀

### Prerequisites
- Flutter SDK installed ([flutter.dev](https://flutter.dev))
- Android Emulator or Physical Android Device
- Android SDK with API level 21+

### Installation Steps

1. **Navigate to project directory:**
   ```bash
   cd smart_local_help_app
   ```

2. **Get Flutter dependencies:**
   ```bash
   flutter pub get
   ```

3. **Run on Android Emulator/Device:**
   ```bash
   flutter run
   ```

4. **Build APK (for distribution):**
   ```bash
   flutter build apk --release
   ```

## Permissions Required 🔐

The app requests these permissions (handled automatically):

- **Location** - To find nearby places using GPS
- **Call Phone** - For emergency calls
- **Send SMS** - For emergency SMS with location
- **Internet** - For location and map services

Users can grant/deny permissions when the app requests them.

## How to Use 📖

### Finding Nearby Places
1. Open app and go to **Home** tab
2. Tap one of the 4 buttons (Hospitals, Police, Pharmacies)
3. App requests location permission
4. Select "While Using the App" to enable location
5. View list of nearby places sorted by distance
6. Tap **Call** to call the place
7. Tap **Directions** to view coordinates

### Emergency SOS
1. Go to **Home** tab
2. Tap **Emergency** button (bottom right in grid)
3. Choose action:
   - **Call 911** - Direct emergency call
   - **Call Emergency Contact** - Calls saved primary contact
   - **Send Emergency SMS** - Sends SMS with your GPS location
4. Share coordinates with emergency services if needed

### Managing Contacts
1. Go to **Contacts** tab
2. Tap **+** to add a contact (max 2)
3. Enter name, phone, and relation
4. First contact becomes "Primary Contact"
5. Edit or delete contacts using menu

### First Aid Tips
1. Go to **First Aid** tab
2. Browse available first aid topics
3. Tap a card to expand and view step-by-step instructions
4. Use as reference in emergency situations

## Code Quality 💻

- ✅ **Well-Commented** - Every function has clear comments
- ✅ **Beginner-Friendly** - Easy to understand and modify
- ✅ **Modular** - Separated into screens, services, models, widgets
- ✅ **Reusable Components** - Custom widgets for consistent UI
- ✅ **Error Handling** - Graceful error messages for users
- ✅ **State Management** - Using StatefulWidget for simplicity

## Constants & Configuration 🔧

### Location Search Radius
- Default: 10 kilometers
- Can be modified in `places_service.dart`

### Emergency Number
- Default: 911 (US)
- Change in `emergency_screen.dart` for other regions

### Max Emergency Contacts
- Maximum: 2 contacts
- Configurable in `contacts_screen.dart`

## Sample Coordinates (for Testing)

The app comes with mock data for testing:
- **Location**: New York City, USA
- **Sample Hospitals**: 3 nearby hospitals
- **Sample Police**: 2 nearby police stations
- **Sample Pharmacies**: 2 nearby pharmacies

## Future Enhancements 🔮

- [ ] Integrate real Google Places API
- [ ] Google Maps view for directions
- [ ] Share emergency info via WhatsApp/Email
- [ ] Accident reporter with photo capture
- [ ] Weather alerts
- [ ] Nearby ATMs and banks
- [ ] Offline map support
- [ ] Multi-language support
- [ ] Dark mode theme
- [ ] Push notifications for emergencies

## Troubleshooting 🐛

### Location not working?
- Ensure location permission is granted
- Check if device has location service enabled
- Try on device instead of emulator

### Can't make phone calls?
- Emulator needs additional configuration
- Physical device will work out of the box
- Check if phone permission is granted

### SharedPreferences not working?
- Contacts might not save on cold restart
- Clear app cache: `flutter clean`
- Rebuild: `flutter pub get && flutter run`

## Performance Tips ⚡

- App uses local storage (no internet required for offline features)
- Location requests have timeout to prevent hanging
- UI updates are optimized with proper state management
- Cards are lazy-loaded in lists for better performance

## Security Notes 🔒

- Emergency contacts stored locally (not uploaded to cloud)
- Location data only used for finding nearby places
- No ads or tracking
- No personal data collection
- Open source code for transparency

## Learning Resources 📚

This project demonstrates:
- Flutter widget composition
- State management with StatefulWidget
- Navigation and routing
- Async/await for background tasks
- Local data persistence
- Permission handling
- Building Material Design UIs
- Custom widget creation
- Error handling patterns

## Credits 👨‍💻

Built as a beginner-friendly Flutter project for learning emergency services integration.

## License 📄

This project is open source and available for educational purposes.

---

**⚠️ REMINDER**: This app is for educational purposes. For real emergencies, always call emergency services directly (911 in US, 999 in UK, 112 in EU, etc.)

**Happy coding! 🎉**
