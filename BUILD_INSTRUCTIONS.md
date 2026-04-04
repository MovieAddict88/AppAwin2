# Build Instructions for Kids Learning Games Platform

## Prerequisites

To build APK files, you need:

1. **Flutter SDK** (3.0 or higher)
   ```bash
   # Download from https://flutter.dev/docs/get-started/install
   # Or use snap on Linux:
   sudo snap install flutter --classic
   ```

2. **Android SDK** (included with Flutter)
   ```bash
   flutter doctor --android-licenses
   ```

3. **Java Development Kit** (JDK 11 or higher)
   ```bash
   # On Ubuntu/Debian:
   sudo apt install openjdk-11-jdk

   # Verify installation:
   java -version
   ```

4. **Valid Android device or emulator** (optional, for testing)

## Quick Build

### Using the Build Script

The repository includes a build script that builds both apps:

```bash
cd /home/engine/project
chmod +x build.sh
./build.sh
```

This will create:
- `build/kid-app-release.apk`
- `build/admin-app-release.apk`

### Manual Build

#### Build Kid App

```bash
cd kid_app

# Install dependencies (first time only)
flutter pub get

# Build release APK
flutter build apk --release

# APK location:
# build/app/outputs/flutter-apk/app-release.apk
```

#### Build Admin App

```bash
cd admin_app

# Install dependencies (first time only)
flutter pub get

# Build release APK
flutter build apk --release

# APK location:
# build/app/outputs/flutter-apk/app-release.apk
```

## Build Variants

### Debug Build (For testing)

```bash
flutter build apk --debug
```

### Release Build (For distribution)

```bash
flutter build apk --release
```

### App Bundle (For Play Store)

```bash
flutter build appbundle --release
```

**Note**: Google Play requires `.aab` (App Bundle) files, not `.apk` files.

## Before Building

### 1. Install Dependencies

```bash
# Install Flutter SDK (if not installed)
# Download from https://flutter.dev/docs/get-started/install

# Verify Flutter installation
flutter doctor

# Install app dependencies
cd kid_app && flutter pub get
cd ../admin_app && flutter pub get
cd ../shared && flutter pub get
```

### 2. Accept Android Licenses

```bash
flutter doctor --android-licenses
# Accept all licenses by typing 'y'
```

### 3. Verify Environment

```bash
flutter doctor
```

Expected output:
```
[✓] Flutter (Channel stable, 3.x.x)
[✓] Android toolchain - develop for Android devices
[✓] Android Studio (version)
[✓] VS Code (version)
[✓] Connected device
```

### 4. Firebase Configuration (Required)

**CRITICAL**: You must add `google-services.json` files before building:

```bash
# Download google-services.json from Firebase Console
# Place in:
kid_app/android/app/google-services.json
admin_app/android/app/google-services.json
```

Without these files, the apps will crash at startup.

## Troubleshooting Build Issues

### Issue: "flutter: command not found"

**Solution**:
```bash
# Add Flutter to PATH
export PATH="$PATH:/path/to/flutter/bin"
# Or add to ~/.bashrc
echo 'export PATH="$PATH:/path/to/flutter/bin"' >> ~/.bashrc
source ~/.bashrc
```

### Issue: "Android SDK not found"

**Solution**:
```bash
# Let Flutter download required components
flutter precache --android
flutter doctor
```

### Issue: Build fails with "Kotlin not found"

**Solution**: This is handled by the build configuration. Ensure you have:
```bash
cd kid_app/android
./gradlew wrapper --gradle-version 7.3.0
```

### Issue: "google-services.json not found"

**Solution**:
1. Go to Firebase Console
2. Project Settings → Your apps
3. Download google-services.json for Android
4. Place in `android/app/` folder for each app

### Issue: Out of memory during build

**Solution**:
```bash
# Increase JVM memory
export GRADLE_OPTS="-Xmx4g -XX:MaxPermSize=512m"
flutter build apk --release
```

### Issue: Build is slow

**Solution**:
```bash
# Use Gradle daemon
export GRADLE_OPTS="-Dorg.gradle.daemon=true"

# Build with multiple cores
flutter build apk --release --dart-define=BUILD_MODE=release
```

## APK File Locations

After successful build:

### Kid App
```
kid_app/build/app/outputs/flutter-apk/app-release.apk
```

### Admin App
```
admin_app/build/app/outputs/flutter-apk/app-release.apk
```

If using the build script:
```
build/kid-app-release.apk
build/admin-app-release.apk
```

## Installing APK on Device

### Using ADB (Android Debug Bridge)

```bash
# Enable USB debugging on device
# Connect device via USB

# List devices
adb devices

# Install Kid App
adb install kid_app/build/app/outputs/flutter-apk/app-release.apk

# Install Admin App
adb install admin_app/build/app/outputs/flutter-apk/app-release.apk

# Uninstall
adb uninstall com.example.kid_app
adb uninstall com.example.admin_app
```

### Manual Installation

1. Transfer APK file to Android device
2. Open file manager on device
3. Navigate to APK file
4. Tap to install
5. Allow installation from unknown sources if prompted

## App Information

### Kid App
- **Package Name**: `com.example.kid_app`
- **App Name**: Kids Learning Games
- **Min SDK**: 21 (Android 5.0)
- **Target SDK**: 34 (Android 14)
- **Architecture**: arm64-v8a, armeabi-v7a

### Admin App
- **Package Name**: `com.example.admin_app`
- **App Name**: Kids Learning Admin
- **Min SDK**: 21 (Android 5.0)
- **Target SDK**: 34 (Android 14)
- **Architecture**: arm64-v8a, armeabi-v7a

## Building for Different Architectures

### Universal APK (includes all architectures)
```bash
flutter build apk --release
```

### Specific Architecture (smaller file size)
```bash
# ARM64 (most modern devices)
flutter build apk --release --target-platform android-arm64

# ARM32 (older devices)
flutter build apk --release --target-platform android-arm
```

### Split APKs (Google Play recommended)
```bash
flutter build apk --split-per-abi --release
```

This creates:
- `app-armeabi-v7a-release.apk`
- `app-arm64-v8a-release.apk`
- `app-x86_64-release.apk`

## Signing for Release

### Debug Signing (Automatic)
Debug builds use the default Android debug keystore.

### Release Signing (Required for Play Store)

1. **Create a keystore**:
```bash
keytool -genkey -v -keystore kid-app-release.keystore \
  -alias kid_app -keyalg RSA -keysize 2048 -validity 10000
```

2. **Configure signing** in `android/app/build.gradle`:
```gradle
android {
    signingConfigs {
        release {
            keyAlias keystoreProperties['keyAlias']
            keyPassword keystoreProperties['keyPassword']
            storeFile keystoreProperties['storeFile'] ? file(keystoreProperties['storeFile']) : null
            storePassword keystoreProperties['storePassword']
        }
    }
    buildTypes {
        release {
            signingConfig signingConfigs.release
        }
    }
}
```

3. **Create key.properties** (DO NOT commit to Git):
```properties
storePassword=your_store_password
keyPassword=your_key_password
keyAlias=kid_app
storeFile=kid-app-release.keystore
```

## Verification

### After Build

```bash
# Verify APK size
ls -lh kid_app/build/app/outputs/flutter-apk/app-release.apk

# Check APK contents (requires Android SDK)
aapt dump badging kid_app/build/app/outputs/flutter-apk/app-release.apk

# Verify package name
aapt dump badging kid_app/build/app/outputs/flutter-apk/app-release.apk | grep package
```

### Test on Device

```bash
# Install and launch
adb install kid_app/build/app/outputs/flutter-apk/app-release.apk
adb shell am start -n com.example.kid_app/.MainActivity

# Check logs
adb logcat -s flutter
```

## Summary

To build both APKs:

```bash
cd /home/engine/project

# 1. Ensure Flutter is installed and configured
flutter doctor

# 2. Install dependencies
flutter pub get  # in each app directory

# 3. Add google-services.json files (from Firebase Console)

# 4. Build
./build.sh

# Or build manually:
cd kid_app && flutter build apk --release
cd ../admin_app && flutter build apk --release
```

The APK files will be generated and ready for testing and distribution.

---

**Note**: If Flutter is not available in your environment, you need to install it first. Visit https://flutter.dev/docs/get-started/install for installation instructions.
