# Setup Guide - Product Catalog App

## Quick Start

### Step 1: Prerequisites Check
```bash
# Verify Flutter installation
flutter doctor

# Expected output should show:
# [✓] Flutter (Channel stable)
# [✓] Android toolchain
# [✓] VS Code / Android Studio
```

### Step 2: Clone and Setup
```bash
# Navigate to your projects directory
cd ~/projects

# Clone the repository
git clone <your-repo-url>
cd product_catalog_app

# Get dependencies
flutter pub get
```

### Step 3: Run the App
```bash
# List available devices
flutter devices

# Run on connected device/emulator
flutter run

# Or run on specific device
flutter run -d <device-id>
```

## Detailed Setup Instructions

### For Windows Users

1. **Install Flutter**
   - Download Flutter SDK from https://flutter.dev/docs/get-started/install/windows
   - Extract to `C:\src\flutter`
   - Add to PATH: `C:\src\flutter\bin`
   - Run `flutter doctor` to verify

2. **Install Android Studio**
   - Download from https://developer.android.com/studio
   - Install Android SDK and Platform Tools
   - Create an AVD (Android Virtual Device)

3. **Setup IDE**
   - Install Flutter and Dart plugins in VS Code/Android Studio
   - Configure Flutter SDK path

4. **Run the App**
   ```bash
   # Start Android Emulator
   # Then run:
   flutter run
   ```

### For macOS Users (iOS Support)

1. **Install Xcode**
   - Install from App Store
   - Run: `sudo xcode-select --switch /Applications/Xcode.app/Contents/Developer`
   - Run: `sudo xcodebuild -runFirstLaunch`

2. **Install CocoaPods**
   ```bash
   sudo gem install cocoapods
   ```

3. **iOS Simulator**
   ```bash
   # List simulators
   xcrun simctl list devices

   # Run on iOS
   flutter run -d ios
   ```

4. **Info.plist Configuration** (Already included in project)
   - Network permissions configured
   - App transport security settings added

## Project Structure Overview

```
product_catalog_app/
│
├── android/                 # Android-specific files
├── ios/                     # iOS-specific files (requires macOS)
├── lib/
│   ├── core/               # Core utilities, theme, constants
│   ├── data/               # Models and repositories
│   ├── presentation/       # UI and ViewModels
│   └── services/           # Platform services
├── test/                   # Unit tests
├── assets/                 # Images and icons
├── pubspec.yaml           # Dependencies
└── README.md              # Documentation
```

## Running Tests

```bash
# Run all tests
flutter test

# Run specific test file
flutter test test/auth_viewmodel_test.dart

# Run with coverage
flutter test --coverage

# Generate mock files (if needed)
flutter pub run build_runner build --delete-conflicting-outputs
```

## Building for Release

### Android APK
```bash
# Build APK
flutter build apk --release

# Build App Bundle (for Play Store)
flutter build appbundle --release

# Output location:
# build/app/outputs/flutter-apk/app-release.apk
```

### iOS (macOS only)
```bash
# Build iOS
flutter build ios --release

# Or build without code signing
flutter build ios --release --no-codesign
```

## Troubleshooting

### Common Issues

1. **"Flutter not found"**
   ```bash
   # Add Flutter to PATH
   export PATH="$PATH:`pwd`/flutter/bin"
   ```

2. **"Gradle build failed"**
   ```bash
   cd android
   ./gradlew clean
   cd ..
   flutter clean
   flutter pub get
   ```

3. **"CocoaPods not installed" (macOS)**
   ```bash
   sudo gem install cocoapods
   cd ios
   pod install
   cd ..
   ```

4. **"No devices found"**
   - Ensure emulator is running
   - Or connect a physical device with USB debugging enabled

5. **"Build errors"**
   ```bash
   flutter clean
   flutter pub get
   flutter run
   ```

## IDE Setup

### VS Code
1. Install extensions:
   - Flutter
   - Dart
   - Flutter Widget Snippets

2. Set Flutter SDK path:
   - Cmd/Ctrl + Shift + P
   - Type "Flutter: Change SDK"
   - Select your Flutter SDK path

### Android Studio
1. Install plugins:
   - Flutter
   - Dart

2. Configure Flutter SDK:
   - File → Settings → Languages & Frameworks → Flutter
   - Set Flutter SDK path

## Demo Credentials

```
Email: admin@test.com
Password: Admin@123
```

## API Information

- **Base URL**: https://fakestoreapi.com
- **Endpoints Used**:
  - GET /products
  - GET /products/{id}
  - GET /products/categories
  - GET /products/category/{category}

## Performance Tips

1. **Build in Release Mode**
   ```bash
   flutter run --release
   ```

2. **Enable Multidex** (if needed for Android)
   - Already configured in `android/app/build.gradle`

3. **Optimize Images**
   - Images are cached using `cached_network_image`

## Git Workflow

```bash
# Initialize git (if not already)
git init

# Add all files
git add .

# Commit
git commit -m "Initial commit: Product Catalog App"

# Add remote
git remote add origin <your-repo-url>

# Push
git push -u origin main
```

## Next Steps After Setup

1. ✅ Verify app runs successfully
2. ✅ Test all features (login, products, search, details)
3. ✅ Run unit tests
4. ✅ Take screenshots for README
5. ✅ Update README with actual repo URL
6. ✅ Push to GitHub
7. ✅ Share repository link with HR

## Support

For any setup issues:
1. Check Flutter documentation: https://flutter.dev/docs
2. Review error messages carefully
3. Ensure all prerequisites are installed
4. Try `flutter clean` and rebuild

---

**Ready to impress! 🚀**
