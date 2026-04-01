# ⚡ Quick Start - Run in 2 Minutes! 

## Installation: Copy-Paste These Commands

### 1️⃣ Get Dependencies (1 minute)
```bash
flutter pub get
```

### 2️⃣ Run the App (30 seconds)
```bash
flutter run
```

**That's it! App will launch in 30-60 seconds.** ✅

---

## What Device Do I Need?

### Option A: Android Emulator (Easiest)
```bash
# Start emulator first
flutter emulators launch Pixel_4

# Then run app
flutter run
```

### Option B: Physical Android Phone
1. Connect via USB
2. Enable USB Debugging in settings
3. Run: `flutter run`

### Option C: iOS (Optional)
Works on iOS too, but Android is easier for testing.

---

## If It Doesn't Work

### "flutter command not found"
→ Install Flutter from: flutter.dev/docs/get-started/install

### "No connected devices"
→ Start your Android emulator first

### "Build failed"
→ Run these commands:
```bash
flutter clean
flutter pub get
flutter run
```

---

## What You'll See

1. **Home Screen** ← Landing page with 4 buttons
2. **4 Main Buttons:**
   - 🏥 Find Nearby Hospitals
   - 🚔 Find Nearby Police
   - 💊 Find Nearby Pharmacies
   - 🆘 Emergency SOS
3. **3 Bottom Tabs:**
   - Home
   - Contacts (save emergency contacts)
   - First Aid (help tips)

---

## Test These Features

```
✅ Tap "Hospitals" → Grant location permission → See nearby hospitals
✅ Tap "Emergency" → See emergency actions and your location
✅ Go to Contacts tab → Tap "+" → Add emergency contact
✅ Go to First Aid tab → Tap a card → See instructions
```

---

## Key Files

| File | What it does |
|------|---|
| `lib/main.dart` | App entry point |
| `lib/screens/` | Different screens (home, contacts, etc) |
| `lib/services/` | Business logic (location, contacts, etc) |
| `README.md` | Full documentation |
| `SETUP_GUIDE.md` | Detailed setup guide |

---

## Common Commands

```bash
flutter run              # Launch app
flutter run -v          # Verbose (show detailed output)
flutter clean           # Clear build files
flutter pub get         # Get dependencies
r                       # Hot reload (keeps app state)
R                       # Hot restart (full reload)
q                       # Stop app
```

---

## Make Changes & Hot Reload

1. Edit a dart file (e.g., change a color)
2. Press `r` in terminal
3. App updates in 1 second
4. Perfect for development!

---

## Need Help?

📖 **Read These Files:**
- `README.md` - Feature overview
- `SETUP_GUIDE.md` - Detailed help
- `PROJECT_SUMMARY.md` - Complete summary
- `CODE_PATTERNS.md` - Code reference

---

## That's All! 🎉

You now have a complete emergency help app!

**Start coding:** `flutter run`

**Questions?** Check the documentation files.

**Happy building!** 🚀
