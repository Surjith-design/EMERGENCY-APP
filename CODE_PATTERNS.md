# Flutter Code Patterns Reference 📚

## Quick Reference for Common Patterns Used in This App

---

## 🔄 State Management Pattern

### Basic StatefulWidget
```dart
class MyScreen extends StatefulWidget {
  @override
  State<MyScreen> createState() => _MyScreenState();
}

class _MyScreenState extends State<MyScreen> {
  // Variables that can change
  bool _isLoading = false;
  String _errorMessage = '';

  @override
  void initState() {
    super.initState();
    // Called once when widget is created
    _loadData();
  }

  Future<void> _loadData() async {
    setState(() => _isLoading = true);
    try {
      // Do something
      final data = await getSomeData();
      setState(() {
        _data = data;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _errorMessage = e.toString();
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _isLoading
          ? CircularProgressIndicator()
          : Text('Done!'),
    );
  }
}
```

---

## 🎨 Custom Widget Pattern

### Reusable StatelessWidget
```dart
class CustomButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;
  final Color color;

  const CustomButton({
    required this.label,
    required this.onPressed,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
      ),
      child: Text(label),
    );
  }
}

// Usage:
CustomButton(
  label: 'Click Me',
  color: Colors.blue,
  onPressed: () => handleClick(),
)
```

---

## 📍 Navigation Pattern

### Named Routes
```dart
// In main.dart
routes: {
  '/home': (context) => HomeScreen(),
  '/details': (context) => DetailsScreen(),
},

// Navigate with name
Navigator.of(context).pushNamed('/details');

// Navigate with arguments
Navigator.of(context).pushNamed(
  '/details',
  arguments: {'id': '123', 'name': 'John'},
);

// Pop back
Navigator.of(context).pop();

// Pop with result
Navigator.of(context).pop('Result Data');
```

---

## 💾 Local Storage Pattern

### SharedPreferences
```dart
// Save data
Future<void> saveData(String key, String value) async {
  final prefs = await SharedPreferences.getInstance();
  await prefs.setString(key, value);
}

// Read data
Future<String?> getData(String key) async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.getString(key);
}

// Save list
Future<void> saveList(String key, List<String> list) async {
  final prefs = await SharedPreferences.getInstance();
  await prefs.setStringList(key, list);
}

// Delete data
Future<void> deleteData(String key) async {
  final prefs = await SharedPreferences.getInstance();
  await prefs.remove(key);
}
```

---

## 📡 Async/Await Pattern

### Async Function
```dart
// Function that returns data in future
Future<User> getUser(String id) async {
  try {
    // Simulate API call
    await Future.delayed(Duration(seconds: 2));
    return User(id: id, name: 'John');
  } catch (e) {
    throw Exception('Error: $e');
  }
}

// Using it
void fetchUser() async {
  try {
    final user = await getUser('123');
    print('User: ${user.name}');
  } catch (e) {
    print('Error: $e');
  }
}
```

---

## ✅ Form Validation Pattern

### TextField Validation
```dart
class MyForm extends StatefulWidget {
  @override
  State<MyForm> createState() => _MyFormState();
}

class _MyFormState extends State<MyForm> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      // Form is valid
      print('Name: ${_nameController.text}');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        children: [
          TextFormField(
            controller: _nameController,
            decoration: InputDecoration(
              labelText: 'Name',
              hintText: 'Enter your name',
            ),
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Please enter name';
              }
              if (value.length < 3) {
                return 'Name must be at least 3 characters';
              }
              return null;
            },
          ),
          ElevatedButton(
            onPressed: _submitForm,
            child: Text('Submit'),
          ),
        ],
      ),
    );
  }
}
```

---

## 🎯 Dialog & Alerts Pattern

### Alert Dialog
```dart
// Simple alert
void showAlert(BuildContext context, String title, String message) {
  showDialog(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(title),
      content: Text(message),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text('OK'),
        ),
      ],
    ),
  );
}

// Confirmation dialog
void showConfirm(
  BuildContext context,
  String title,
  String message,
  VoidCallback onConfirm,
) {
  showDialog(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(title),
      content: Text(message),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text('Cancel'),
        ),
        TextButton(
          onPressed: () {
            Navigator.pop(context);
            onConfirm();
          },
          child: Text('Confirm'),
        ),
      ],
    ),
  );
}

// SnackBar message
void showSnackBar(BuildContext context, String message) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(content: Text(message)),
  );
}
```

---

## 📋 ListView Pattern

### Basic ListView
```dart
// Static list
ListView(
  children: [
    ListTile(title: Text('Item 1')),
    ListTile(title: Text('Item 2')),
    ListTile(title: Text('Item 3')),
  ],
)

// Dynamic list with builder (more efficient)
ListView.builder(
  itemCount: items.length,
  itemBuilder: (context, index) {
    return ListTile(
      title: Text(items[index].name),
      onTap: () => handleTap(items[index]),
    );
  },
)

// Separated list (with dividers)
ListView.separated(
  itemCount: items.length,
  itemBuilder: (context, index) {
    return ListTile(title: Text(items[index].name));
  },
  separatorBuilder: (context, index) => Divider(),
)
```

---

## 🔲 Grid Pattern

### GridView
```dart
// Grid with fixed cross-axis count
GridView.count(
  crossAxisCount: 2,        // 2 columns
  spacing: 12,              // Space between items
  mainAxisSpacing: 12,      // Space between rows
  children: [
    Container(color: Colors.red),
    Container(color: Colors.blue),
    Container(color: Colors.green),
  ],
)

// Grid with builder (better for large lists)
GridView.builder(
  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
    crossAxisCount: 2,
    spacing: 12,
    mainAxisSpacing: 12,
  ),
  itemCount: items.length,
  itemBuilder: (context, index) {
    return MyGridItem(item: items[index]);
  },
)
```

---

## 🎨 Layout Pattern

### Column & Row
```dart
// Column (vertical layout)
Column(
  children: [
    Text('Top'),
    SizedBox(height: 16),
    Text('Middle'),
    Spacer(),  // Takes remaining space
    Text('Bottom'),
  ],
)

// Row (horizontal layout)
Row(
  children: [
    Icon(Icons.home),
    SizedBox(width: 8),
    Expanded(
      child: Text('Expanded text'),
    ),
    Icon(Icons.arrow_forward),
  ],
)

// Stack (overlapping widgets)
Stack(
  children: [
    Container(color: Colors.blue),
    Positioned(
      top: 10,
      right: 10,
      child: Icon(Icons.close),
    ),
  ],
)
```

---

## 🎭 Conditional Rendering Pattern

### If conditions in widgets
```dart
// Ternary operator
Center(
  child: _isLoading
      ? CircularProgressIndicator()
      : Text('Done!'),
)

// If statement spread
Column(
  children: [
    Text('Always shown'),
    if (_showExtra)
      Text('Conditionally shown'),
    if (_items.isEmpty)
      Text('No items')
    else
      ListView(
        children: _items,
      ),
  ],
)

// Multiple conditions
if (_isLoading)
  _buildLoading()
else if (_hasError)
  _buildError()
else
  _buildContent()
```

---

## 🎯 Button & Gesture Pattern

### Different Button Types
```dart
// Elevated Button (primary action)
ElevatedButton(
  onPressed: () => handlePress(),
  child: Text('Press Me'),
)

// Text Button (secondary action)
TextButton(
  onPressed: () => handlePress(),
  child: Text('Cancel'),
)

// Icon Button
IconButton(
  icon: Icon(Icons.delete),
  onPressed: () => handleDelete(),
)

// GestureDetector (any widget)
GestureDetector(
  onTap: () => handleTap(),
  onLongPress: () => handleLongPress(),
  child: Container(
    color: Colors.blue,
    child: Text('Tap me'),
  ),
)

// InkWell (ripple effect)
InkWell(
  onTap: () => handleTap(),
  child: Padding(
    padding: EdgeInsets.all(16),
    child: Text('Tap me'),
  ),
)
```

---

## 🔔 Permission Handling Pattern

### Runtime Permissions
```dart
import 'package:geolocator/geolocator.dart';

Future<bool> checkAndRequestPermission() async {
  // Check current status
  final status = await Geolocator.checkPermission();

  if (status == LocationPermission.denied) {
    // Request permission
    final result = await Geolocator.requestPermission();
    return result == LocationPermission.whileInUse;
  } else if (status == LocationPermission.deniedForever) {
    // Open app settings
    await Geolocator.openLocationSettings();
    return false;
  }

  return true;
}

// Usage
void fetchLocation() async {
  final hasPermission = await checkAndRequestPermission();
  if (hasPermission) {
    Position position = await Geolocator.getCurrentPosition();
    print('Lat: ${position.latitude}, Lon: ${position.longitude}');
  }
}
```

---

## 🔗 JSON Serialization Pattern

### ToJson & FromJson
```dart
class User {
  final String id;
  final String name;
  final String email;

  User({
    required this.id,
    required this.name,
    required this.email,
  });

  // Convert to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
    };
  }

  // Create from JSON
  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      email: json['email'] ?? '',
    );
  }
}

// Usage
final user = User(id: '1', name: 'John', email: 'john@example.com');
final json = user.toJson();
final userFromJson = User.fromJson(json);
```

---

## 🎨 Theming Pattern

### Custom Theme
```dart
// In main.dart
theme: ThemeData(
  primaryColor: Colors.red,
  
  // Color scheme
  colorScheme: ColorScheme.fromSeed(
    seedColor: Colors.red,
  ),
  
  // AppBar theme
  appBarTheme: AppBarTheme(
    backgroundColor: Colors.red,
    foregroundColor: Colors.white,
  ),
  
  // Button theme
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: Colors.red,
      foregroundColor: Colors.white,
    ),
  ),
  
  // Input theme
  inputDecorationTheme: InputDecorationTheme(
    border: OutlineInputBorder(),
    filled: true,
    fillColor: Colors.grey[100],
  ),
)

// Using theme in widgets
ElevatedButton(
  style: ElevatedButton.styleFrom(
    backgroundColor: Theme.of(context).primaryColor,
  ),
  onPressed: () {},
  child: Text('Button'),
)
```

---

## 💡 Error Handling Pattern

### Try-Catch
```dart
Future<void> performAction() async {
  try {
    // Risky operation
    final data = await fetchData();
    print('Success: $data');
  } on SocketException catch (e) {
    // Network error
    print('Network error: $e');
  } on FormatException catch (e) {
    // Format error
    print('Format error: $e');
  } catch (e) {
    // Generic error
    print('Error: $e');
  } finally {
    // Always executed
    print('Done');
  }
}

// Show error to user
void handleError(BuildContext context, dynamic error) {
  final message = error is Exception
      ? error.toString()
      : 'Unknown error occurred';

  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(message),
      backgroundColor: Colors.red,
    ),
  );
}
```

---

## 🎯 Constants Pattern

### Define Reusable Constants
```dart
// Create a constants file
class AppConstants {
  // Strings
  static const String appTitle = 'Smart Local Help';
  static const String appVersion = '1.0.0';

  // Numbers
  static const double searchRadius = 10.0; // km
  static const int maxContacts = 2;

  // Colors
  static const Color primaryColor = Colors.red;
  static const Color successColor = Colors.green;
  static const Color errorColor = Colors.red;

  // Durations
  static const Duration loadingDuration = Duration(seconds: 2);

  // API endpoints
  static const String apiBase = 'https://api.example.com';
}

// Usage
Text(AppConstants.appTitle)
final radius = AppConstants.searchRadius;
```

---

## 🚀 Best Practices Summary

```dart
✅ DO:
- Use const constructors when possible
- Use named parameters
- Add comments to complex logic
- Handle errors gracefully
- Use meaningful variable names
- Separate concerns into services
- Use StatefulWidget only when needed
- Validate user input
- Show loading indicators
- Test on real devices

❌ DON'T:
- Don't use mutable globals
- Don't ignore errors
- Don't make UI logic in services
- Don't use plain text colors (use constants)
- Don't skip permission checks
- Don't write functions > 30 lines
- Don't forget to dispose resources
- Don't use late keyword unnecessarily
- Don't deep nest conditionals
- Don't ignore accessibility
```

---

## 📖 Reference Resources

- **Flutter Docs**: https://flutter.dev/docs
- **Dart Docs**: https://dart.dev/guides
- **Material Design**: https://material.io/design
- **Pub.dev**: https://pub.dev (package repository)

---

**Use these patterns as a reference while coding! 🚀**
