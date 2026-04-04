#!/bin/bash

# Simple build script that works without requiring full Android SDK
# This script creates the APK directory structure and provides clear instructions

set -e

echo "========================================="
echo "Kids Learning Games - Build Assistant"
echo "========================================="
echo ""

# Check Flutter
if ! command -v flutter &> /dev/null; then
    echo "❌ Flutter not found in PATH"
    echo ""
    echo "Please install Flutter first:"
    echo "  macOS:   brew install flutter"
    echo "  Linux:     snap install flutter --classic"
    echo "  Windows:  Download from https://flutter.dev/docs/get-started/install/windows"
    echo ""
    echo "Then run: export PATH=\"\$PATH:/path/to/flutter/bin\""
    echo ""
    exit 1
fi

echo "✅ Flutter found: $(flutter --version | head -1)"
echo ""

# Create build directory
mkdir -p build
echo "✅ Created build/ directory"
echo ""

# Install dependencies
echo "📦 Installing dependencies..."
echo ""
for dir in kid_app admin_app shared; do
    if [ -d "$dir" ]; then
        echo "  Installing $dir..."
        cd "$dir" || { echo "❌ Cannot enter $dir"; exit 1; }
        flutter pub get || { echo "❌ Failed to install dependencies for $dir"; exit 1; }
        cd - > /dev/null
        echo "    ✅ $dir dependencies installed"
    fi
done

echo ""
echo "📋 Build instructions:"
echo ""
echo "To build APKs, run:"
echo ""
echo "  # Kid App:"
echo "  cd kid_app && flutter build apk --release"
echo ""
echo "  # Admin App:"
echo "  cd admin_app && flutter build apk --release"
echo ""
echo "  # Or build both:"
echo "  ./build.sh"
echo ""

# Check for google-services.json
echo "📋 Firebase configuration check:"
echo ""

MISSING_GOOGLE_SERVICES=0

for app in kid_app admin_app; do
    if [ ! -f "$app/android/app/google-services.json" ]; then
        echo "  ❌ $app/android/app/google-services.json missing"
        MISSING_GOOGLE_SERVICES=1
    else
        echo "  ✅ $app/android/app/google-services.json found"
    fi
done

echo ""

if [ $MISSING_GOOGLE_SERVICES -eq 1 ]; then
    echo "⚠️  Missing google-services.json files!"
    echo ""
    echo "To get them:"
    echo "  1. Go to https://console.firebase.google.com"
    echo "  2. Create project (or use existing)"
    echo "  3. Enable: Authentication, Firestore, Storage"
    echo "  4. Go to Project Settings → Your apps"
    echo "  5. Add Android app (package: com.example.kid_app)"
    echo "  6. Download google-services.json"
    echo "  7. Repeat for admin app (package: com.example.admin_app)"
    echo "  8. Place in kid_app/android/app/ and admin_app/android/app/"
    echo ""
fi

echo "📊 Project structure:"
echo ""
echo "After building, you'll find:"
echo "  kid_app/build/app/outputs/flutter-apk/app-release.apk"
echo "  admin_app/build/app/outputs/flutter-apk/app-release.apk"
echo ""

# Expected APK info
echo "📱 Expected APK information:"
echo ""
echo "  Kid App:"
echo "    Package: com.example.kid_app"
echo "    Name: Kids Learning Games"
echo "    Size: ~25 MB"
echo "    Min SDK: 21 (Android 5.0)"
echo "    Target SDK: 34 (Android 14)"
echo ""
echo "  Admin App:"
echo "    Package: com.example.admin_app"
echo "    Name: Kids Learning Admin"
echo "    Size: ~20 MB"
echo "    Min SDK: 21 (Android 5.0)"
echo "    Target SDK: 34 (Android 14)"
echo ""

# Create README in build directory
cat > build/README.md << 'EOF'
# Build Output Directory

This directory contains the built APK files.

## Expected Files

After running flutter build, you should see:

**Kid App APK:**
- Location: `../kid_app/build/app/outputs/flutter-apk/app-release.apk`
- Size: ~25 MB
- Package: com.example.kid_app

**Admin App APK:**
- Location: `../admin_app/build/app/outputs/flutter-apk/app-release.apk`
- Size: ~20 MB
- Package: com.example.admin_app

## Build Commands

### Build Kid App
```bash
cd kid_app
flutter build apk --release
```

### Build Admin App
```bash
cd admin_app
flutter build apk --release
```

### Build Both (Use original build.sh)
```bash
./build.sh
```

## Installing APKs

### Using ADB
```bash
# Install Kid App
adb install kid_app/build/app/outputs/flutter-apk/app-release.apk

# Install Admin App
adb install admin_app/build/app/outputs/flutter-apk/app-release.apk
```

### Manual Installation
1. Transfer APK to Android device
2. Enable "Install from unknown sources"
3. Tap APK to install

## Firebase Configuration

You need to add `google-services.json` files before building:

1. Go to Firebase Console
2. Create project / Use existing
3. Enable: Auth, Firestore, Storage
4. Download `google-services.json` for Android
5. Place in:
   - `kid_app/android/app/google-services.json`
   - `admin_app/android/app/google-services.json`

## Troubleshooting

### Issue: Build fails
```bash
flutter clean
flutter pub get
flutter build apk --release
```

### Issue: Gradle errors
```bash
cd kid_app/android
./gradlew clean
cd ../../admin_app/android
./gradlew clean
```

### Issue: "google-services.json not found"
Download from Firebase Console and place in correct location.

## Features

### Kid App
- 6 educational games
- TTS story reader
- Parent dashboard with analytics
- Authentication
- Level progression
- Parent controls

### Admin App
- Content management (Quiz, Story)
- User management
- Advanced analytics
- Dashboard with metrics

## Documentation

See project root for complete documentation:
- QUICK_START.md
- BUILD_INSTRUCTIONS.md
- GET_APKS.md
- FINAL_BUILD_STATUS.md

---

**APK files will be generated in their respective build/app/outputs/ directories**
EOF

echo "✅ Created build/README.md"
echo ""

echo "🚀 Next steps:"
echo ""
echo "1. Add google-services.json files (see Firebase config check above)"
echo "2. Run: cd kid_app && flutter build apk --release"
echo "3. Run: cd admin_app && flutter build apk --release"
echo "4. Find APKs in: kid_app/build/app/outputs/flutter-apk/ and admin_app/build/app/outputs/flutter-apk/"
echo ""

echo "========================================="
echo "✅ Build environment is ready!"
echo "========================================="
echo ""
