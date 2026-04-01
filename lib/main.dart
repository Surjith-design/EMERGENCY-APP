import 'package:flutter/material.dart';
import 'screens/screens.dart';

/// Main entry point of the Smart Local Help App
/// This file initializes the app and handles app-level routing
void main() {
  runApp(const SmartLocalHelpApp());
}

/// Main App Widget
class SmartLocalHelpApp extends StatelessWidget {
  const SmartLocalHelpApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      
      // App title
      title: 'Smart Local Help',
      
      // Material Design 3 theme
      theme: ThemeData(
        useMaterial3: true,
        
        // Primary color - Red (for emergency theme)
        primaryColor: Colors.red,
        useLegacyColorScheme: false,
        
        // Color scheme
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.red,
          brightness: Brightness.light,
        ),
        
        // App Bar theme
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.red,
          foregroundColor: Colors.white,
          elevation: 2,
          centerTitle: true,
        ),
        
        // Button theme
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.red,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 12,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
        ),
        
        // Text input theme
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.grey[100],
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
      ),
      
      // Home screen
      home: const MainApp(),
      
      // Named routes for navigation
      routes: {
        '/places': (context) {
          // Get the place type from arguments
          final placeType = ModalRoute.of(context)?.settings.arguments as String?;
          return PlacesScreen(placeType: placeType ?? 'hospital');
        },
        '/emergency': (context) => const EmergencyScreen(),
        '/contacts': (context) => const ContactsScreen(),
        '/first-aid': (context) => const FirstAidScreen(),
      },
    );
  }
}

/// Main App - Home page with bottom navigation
/// Displays different screens based on selected tab
class MainApp extends StatefulWidget {
  const MainApp({Key? key}) : super(key: key);

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  /// Current selected tab index
  int _selectedTabIndex = 0;

  /// List of screens for each tab
  /// Kept as local variables to maintain state when switching tabs
  late final List<Widget> _screens;

  @override
  void initState() {
    super.initState();
    _screens = [
      const HomeScreen(),      // Index 0: Home
      const ContactsScreen(),  // Index 1: Contacts
      const FirstAidScreen(),  // Index 2: First Aid
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      /// Main body - shows selected screen
      body: _screens[_selectedTabIndex],

      /// Bottom navigation bar with 3 tabs
      bottomNavigationBar: BottomNavigationBar(
        /// Set current selected tab
        currentIndex: _selectedTabIndex,
        
        /// Handle tab change
        onTap: (index) {
          setState(() {
            _selectedTabIndex = index;
          });
        },
        
        /// Navigation items
        items: const [
          /// Home tab
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
            tooltip: 'Home Screen',
          ),
          
          /// Contacts tab
          BottomNavigationBarItem(
            icon: Icon(Icons.contact_phone),
            label: 'Contacts',
            tooltip: 'Emergency Contacts',
          ),
          
          /// First Aid tab
          BottomNavigationBarItem(
            icon: Icon(Icons.local_hospital),
            label: 'First Aid',
            tooltip: 'First Aid Tips',
          ),
        ],
        
        /// UI configuration
        backgroundColor: Colors.white,
        selectedItemColor: Colors.red,
        unselectedItemColor: Colors.grey,
        elevation: 8,
        type: BottomNavigationBarType.fixed,
      ),
    );
  }
}
