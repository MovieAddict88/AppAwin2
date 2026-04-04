# Kids Learning Games Platform - Deployment Guide

## Overview

This guide covers deploying the Kids Learning Games Platform to production.

## Prerequisites

- Firebase project with all services enabled
- Google Play Developer account (for Play Store)
- App signing keystore
- Both apps built and tested

## Pre-Deployment Checklist

### Kid App
- [ ] All 6 games tested and working
- [ ] TTS story reader functioning
- [ ] Parent dashboard analytics displaying correctly
- [ ] Offline mode tested
- [ ] Sound effects and animations working
- [ ] All screen transitions smooth (60fps)
- [ ] No memory leaks
- [ ] Firebase connection stable

### Admin App
- [ ] All CRUD operations working
- [ ] User management functional
- [ ] Analytics charts rendering correctly
- [ ] Bulk import/export tested
- [ ] Audit logging active
- [ ] Role-based access working

### Firebase
- [ ] Security rules applied
- [ ] Firestore indexes created
- [ ] Storage CORS configured
- [ ] Admin user created
- [ ] Initial data seeded

## Play Store Deployment

### 1. Prepare Signing

Create a keystore for app signing:

```bash
keytool -genkey -v -keystore kid-app-release.keystore -alias kid_app -keyalg RSA -keysize 2048 -validity 10000

keytool -genkey -v -keystore admin-app-release.keystore -alias admin_app -keyalg RSA -keysize 2048 -validity 10000
```

**⚠️ IMPORTANT: Store these keystore files securely! Never commit them to Git.**

### 2. Configure Signing

Create `android/key.properties` (in each app):

```properties
storePassword=your_store_password
keyPassword=your_key_password
keyAlias=your_key_alias
storeFile=path/to/keystore/file
```

Update `android/app/build.gradle`:

```gradle
def keystoreProperties = new Properties()
def keystorePropertiesFile = rootProject.file('key.properties')
if (keystorePropertiesFile.exists()) {
    keystoreProperties.load(new FileInputStream(keystorePropertiesFile))
}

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

### 3. Build Release APK/AAB

```bash
# Kid App
cd kid_app
flutter build apk --release
# OR for Play Store (preferred)
flutter build appbundle --release

# Admin App
cd admin_app
flutter build apk --release
# OR for Play Store (preferred)
flutter build appbundle --release
```

### 4. Play Store Setup

1. Go to [Google Play Console](https://play.google.com/console)
2. Create new app for Kid App
3. Create new app for Admin App
4. Fill in store listing information:
   - App name
   - Description
   - Screenshots (at least 2)
   - Icon (512x512)
   - Feature graphic (1024x500)
5. Set content rating
6. Set pricing and distribution
7. Upload APK or AAB
8. Fill out content questionnaire
9. Submit for review

### 5. Store Listing Information

#### Kid App
- **Title:** Kids Learning Games - Fun Educational Games for Kids
- **Short Description:** 6 fun educational games for kids with stories, quizzes, puzzles & more!
- **Full Description:**
  ```
  Kids Learning Games is an educational app featuring 6 fun games designed for children ages 3-10.

  🎮 FEATURES:
  • Quiz Game - Learn with multiple choice questions
  • Drag & Drop - Match items to categories
  • Puzzle Game - Solve sliding puzzles
  • Memory Game - Improve memory with card matching
  • Crossword Game - Learn vocabulary with picture clues
  • Story Reader - Enjoy stories with text-to-speech

  👨‍👩‍👧 FOR PARENTS:
  • Track your child's progress with detailed analytics
  • Set daily play time limits
  • Schedule allowed play hours
  • View completion statistics and achievements
  • Export progress reports

  ✅ EDUCATIONAL BENEFITS:
  • Improve vocabulary and reading skills
  • Develop problem-solving abilities
  • Enhance memory and concentration
  • Learn colors, numbers, animals, and more
  • Build confidence through achievements

  KEY FEATURES:
  • Star-based progression system
  • Kid-friendly interface with colorful design
  • Offline mode for learning anywhere
  • 8 adorable avatars to choose from
  • Sound effects and animations
  • Parent PIN protection for settings

  Download now and start your child's learning adventure!

  Ages: 3-10
  ```
- **Keywords:** kids learning games, educational games, children, kids quiz, kids puzzle, educational app

#### Admin App
- **Title:** Kids Learning Admin - Content Management
- **Short Description:** Manage content, users, and analytics for Kids Learning Games
- **Full Description:**
  ```
  Admin companion app for Kids Learning Games platform.

  FEATURES:
  • Full content management for all 6 games
  • User management with progress tracking
  • Advanced analytics and reporting
  • Bulk import/export capabilities
  • Role-based access control
  • Audit logging

  Note: This app is for administrators only. Regular users should download the Kids Learning Games app.
  ```

## Firebase Production Checklist

### Security Rules
- ✅ Applied production rules (from `shared/firebase/security_rules.txt`)
- ✅ No test mode enabled
- ✅ Proper user access controls
- ✅ Admin role verification

### Database Indexes
Create these indexes in Firestore Console:

1. **progress collection**
   - Fields: `userId` (asc), `category` (asc)
   - Collection Group: No

2. **analytics collection**
   - Fields: `userId` (asc), `timestamp` (desc)
   - Collection Group: No

3. **stories collection**
   - Fields: `isPublic` (asc), `featured` (asc), `createdAt` (desc)
   - Collection Group: No

4. **game_content collection**
   - Fields: `category` (asc), `isActive` (asc), `level` (asc)
   - Collection Group: No

### Storage Rules
```javascript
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

## Monitoring & Analytics

### Firebase Analytics
Events to track:
- `game_started` - When a game is started
- `level_completed` - When a level is finished
- `story_completed` - When a story is finished
- `parent_dashboard_opened` - When parent accesses dashboard
- `admin_action` - Any admin action

### Crashlytics
Enable Firebase Crashlytics in both apps:

```dart
// In main.dart
import 'package:firebase_crashlytics/firebase_crashlytics.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();

  FlutterError.onError = (errorDetails) {
    FirebaseCrashlytics.instance.recordFlutterFatalError(errorDetails);
  };

  runApp(MyApp());
}
```

## Version Management

Use semantic versioning: `MAJOR.MINOR.PATCH`

### Kid App
- v1.0.0 - Initial release with all 6 games
- v1.1.0 - Add more levels
- v1.2.0 - Add new game type

### Admin App
- v1.0.0 - Initial release with full CRUD
- v1.1.0 - Advanced analytics improvements
- v1.2.0 - New content types

## Rollback Plan

### If Issues Occur:
1. **Minor bugs:** Fix in hotfix release (x.x.PATCH)
2. **Major issues:** Rollback to previous stable version
3. **Data issues:** Restore Firestore backup
4. **Security issues:** Immediate patch, disable affected features

### Rollback Steps:
1. Upload previous APK to Play Console
2. Increase version number
3. Roll back Firestore changes if needed
4. Communicate with users

## Post-Deployment

### Monitor
- Crashlytics for crashes
- Firebase Analytics for usage
- Firestore quotas and performance
- User reviews and feedback

### Regular Tasks
- Review analytics weekly
- Update content monthly
- Backup Firestore data regularly
- Update security rules as needed
- Respond to user feedback

## Support & Contact

For deployment issues:
- Check Play Console status
- Review Firebase console logs
- Test on multiple devices
- Contact Firebase support if needed

## Legal & Compliance

- ✅ Privacy Policy uploaded
- ✅ Terms of Service uploaded
- ✅ COPPA compliance (for kids app)
- ✅ GDPR compliance
- ✅ Data processing agreements

## Backup & Recovery

### Firestore Backup
```bash
# Export Firestore data
gcloud firestore export gs://your-backup-bucket

# Import Firestore data
gcloud firestore import gs://your-backup-bucket
```

### Regular Backups
- Daily automated backups
- Manual backup before major changes
- Test restore process monthly

---

**Last Updated:** April 2025
