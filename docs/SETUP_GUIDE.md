# Kids Learning Games Platform - Setup Guide

## Prerequisites

- Flutter SDK (3.0 or higher)
- Android Studio / VS Code with Flutter extension
- Firebase account (free tier works)
- Node.js (for seed script)

## Initial Setup (30 minutes)

### 1. Create Firebase Project

1. Go to [Firebase Console](https://console.firebase.google.com)
2. Click "Add project"
3. Enter project name: `kids-learning-games`
4. Disable Google Analytics (optional)
5. Click "Create project"

### 2. Enable Authentication

1. In Firebase Console, go to **Authentication** → **Sign-in method**
2. Enable **Email/Password**
3. Click Save

### 3. Create Firestore Database

1. In Firebase Console, go to **Firestore Database**
2. Click "Create database"
3. Choose a location (e.g., nam5 (us-central))
4. Select **Start in Test Mode** (will apply rules later)
5. Click "Enable"

### 4. Apply Security Rules

1. Go to **Firestore Database** → **Rules** tab
2. Replace the rules with the content from `shared/firebase/security_rules.txt`
3. Click "Publish"

### 5. Create Storage Bucket

1. In Firebase Console, go to **Storage**
2. Click "Get Started"
3. Choose rules:
   ```
   rules_version = '2';
   service firebase.storage {
     match /b/{bucket}/o {
       match /{allPaths=**} {
         allow read: if request.auth != null;
         allow write: if request.auth != null;
       }
     }
   }
   ```
4. Click "Enable"

### 6. Create Admin User

1. In Firebase Console, go to **Authentication** → **Users**
2. Click "Add user"
3. Email: `admin@example.com`
4. Password: `admin123` (or any secure password)
5. Click "Add user"

### 7. Configure Flutter Apps

#### Kid App

1. In Firebase Console, go to **Project Settings** (gear icon)
2. Scroll to "Your apps" section
3. Click **Android** icon
4. Package name: `com.example.kid_app`
5. Download `google-services.json`
6. Place it in: `kid_app/android/app/google-services.json`

#### Admin App

1. In the same Project Settings page
2. Click **Android** icon again (or go to existing Android app)
3. Package name: `com.example.admin_app`
4. Download `google-services.json`
5. Place it in: `admin_app/android/app/google-services.json`

### 8. Get Service Account Key (for seeding data)

1. In Firebase Console, go to **Project Settings** → **Service Accounts**
2. Click "Generate new private key"
3. Download and rename to `service-account-key.json`
4. Place it in: `scripts/service-account-key.json`
5. ⚠️ **Keep this file secure!** Never commit it to Git!

### 9. Update Android Build Files

Both `kid_app/android/build.gradle` and `admin_app/android/build.gradle` need:

```gradle
buildscript {
    repositories {
        google()
        mavenCentral()
    }
    dependencies {
        classpath 'com.android.tools.build:gradle:7.3.0'
        classpath 'com.google.gms:google-services:4.3.15'
    }
}

allprojects {
    repositories {
        google()
        mavenCentral()
    }
}
```

Add to `kid_app/android/app/build.gradle` and `admin_app/android/app/build.gradle` (first line):

```gradle
apply plugin: 'com.google.gms.google-services'
```

### 10. Install Dependencies

```bash
# Install Node dependencies for seed script
cd scripts
npm install
cd ..

# Install Flutter dependencies
cd kid_app
flutter pub get
cd ../admin_app
flutter pub get
cd ../shared
flutter pub get
```

### 11. Seed Initial Data

```bash
cd scripts
npm run seed
```

### 12. Create Default Avatar Images

Create placeholder avatar images and place in Firebase Storage:

1. Go to **Storage** in Firebase Console
2. Create folder: `avatars/default/`
3. Upload 8 avatar images named:
   - `avatar_1.png` to `avatar_8.png`
4. Make them public

## Running the Apps

### Kid App

```bash
cd kid_app
flutter run
# Or for release build:
flutter run --release
```

### Admin App

```bash
cd admin_app
flutter run
# Or for web:
flutter run -d chrome
```

## Building APKs

### Kid App Release APK

```bash
cd kid_app
flutter build apk --release
# Output: build/app/outputs/flutter-apk/app-release.apk
```

### Admin App Release APK

```bash
cd admin_app
flutter build apk --release
# Output: build/app/outputs/flutter-apk/app-release.apk
```

## Troubleshooting

### Issue: "google-services.json not found"

**Solution:** Make sure you placed the `google-services.json` file in the correct location:
- Kid App: `kid_app/android/app/google-services.json`
- Admin App: `admin_app/android/app/google-services.json`

### Issue: "PERMISSION_DENIED: Missing or insufficient permissions"

**Solution:** Make sure you applied the Firestore security rules correctly. Check the **Rules** tab in Firestore Database.

### Issue: Flutter dependencies not resolving

**Solution:**
```bash
flutter clean
flutter pub get
```

### Issue: Seed script fails

**Solution:**
1. Make sure `service-account-key.json` is in `scripts/` folder
2. Verify the key has proper permissions
3. Check that Firestore is enabled in Test Mode

## Project Structure

```
project/
├── shared/              # Shared code package
│   ├── models/          # Data models
│   ├── services/        # Firebase services
│   ├── widgets/         # Shared widgets
│   └── utils/           # Utilities and themes
├── kid_app/             # Main kids game app
│   ├── lib/
│   │   ├── screens/     # App screens
│   │   └── main.dart
│   └── android/
├── admin_app/           # Admin content management app
│   ├── lib/
│   │   ├── screens/     # Admin screens
│   │   └── main.dart
│   └── android/
├── scripts/             # Utility scripts
│   └── seed_firestore.js
└── docs/                # Documentation
```

## Next Steps

1. Customize the app colors and themes in `shared/utils/theme.dart`
2. Add your own game content through the Admin App
3. Test all 6 games
4. Configure proper release signing for Play Store deployment
5. Add analytics events in production

## Support

For issues or questions:
- Check Firebase Console logs
- Review Flutter doctor: `flutter doctor`
- Check Android device/emulator logs with: `adb logcat`
