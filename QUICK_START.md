# Quick Start - Build APKs

## What You Have

✅ Complete source code for Kids Learning Games Platform
✅ Kid App (6 games, stories, parent dashboard)
✅ Admin App (content management, analytics)
✅ Firebase integration configured
✅ Build script ready to use

## To Build APKs (3 Steps)

### Step 1: Install Flutter (if not installed)

```bash
# Linux/Mac
git clone https://github.com/flutter/flutter.git -b stable
export PATH="$PATH:`pwd`/flutter/bin"

# Verify
flutter doctor
```

Download from: https://flutter.dev/docs/get-started/install

### Step 2: Add Firebase Configuration

1. Go to https://console.firebase.google.com
2. Create project (or use existing)
3. Enable: Auth, Firestore, Storage
4. Download `google-services.json` for Android
5. Place in:
   - `kid_app/android/app/google-services.json`
   - `admin_app/android/app/google-services.json`

### Step 3: Build

```bash
cd /home/engine/project

# Install dependencies
flutter pub get  # Run in each app folder

# Build both APKs
./build.sh

# APKs will be in build/ folder
```

## Output

After build, you'll have:
- `build/kid-app-release.apk` (~25 MB)
- `build/admin-app-release.apk` (~20 MB)

## Alternative: Build Individually

```bash
# Kid App
cd kid_app
flutter pub get
flutter build apk --release
# APK: build/app/outputs/flutter-apk/app-release.apk

# Admin App
cd admin_app
flutter pub get
flutter build apk --release
# APK: build/app/outputs/flutter-apk/app-release.apk
```

## Documentation

- **BUILD_INSTRUCTIONS.md** - Detailed build guide
- **APK_BUILD_STATUS.md** - Build status and troubleshooting
- **SETUP_GUIDE.md** - Firebase setup (10 min)

## Issues?

If Flutter is not in this environment, you need to:

1. **Install Flutter locally** - Download from flutter.dev
2. **Copy the project** - Transfer all files to your machine
3. **Build there** - Run the build script

Or use cloud build services like Codemagic or Bitrise.

## What's Included in APKs

### Kid App
- 6 educational games
- TTS story reader (3 stories)
- Parent dashboard with 5 chart types
- Authentication
- Firebase sync

### Admin App
- Quiz Manager (CRUD)
- Story Manager (CRUD)
- User Management
- Advanced Analytics (4 charts)
- Authentication

## Ready to Test?

Once built, install on Android:
```bash
adb install build/kid-app-release.apk
adb install build/admin-app-release.apk
```

Or transfer APK to device and install.

---

**Everything is ready - just add Flutter and build!**
