# AppAwin2 - Kids Learning Games Platform

A comprehensive Flutter-based educational gaming platform with dual applications: a kid-focused learning app and an admin content management system, backed by Firebase.

## 📱 Overview

This repository contains two complete Flutter applications:

### Kid App (`kid_app/`)
- 6 educational games (Quiz, Drag & Drop, Puzzle, Memory, Crossword, Story)
- Level progression with star-based unlocking
- TTS story reader with word highlighting
- Parent dashboard with real-time analytics
- Offline support with automatic sync
- Kid-friendly UI with animations and sound effects

### Admin App (`admin_app/`)
- Full CRUD management for all game content
- User management with progress tracking
- Advanced analytics (retention, cohorts, drop-off)
- Visual content editors
- Bulk CSV/JSON import/export
- Role-based access control (3 levels)
- Responsive design for all devices

### Shared Package (`shared/`)
Common code shared between both apps including:
- Data models
- Firebase services
- Shared widgets (StarRating, LevelCard, CategoryIcon)
- Themes and utilities

## 🚀 Quick Start

### Prerequisites
- Flutter SDK 3.0+
- Firebase account (free tier)
- Android Studio or VS Code
- Node.js (for seeding data)

### Setup Steps

1. **Create Firebase Project**
   ```
   Go to console.firebase.google.com → Create Project
   ```

2. **Enable Services**
   - Authentication (Email/Password)
   - Firestore Database
   - Storage

3. **Configure Flutter Apps**
   ```bash
   # Download google-services.json from Firebase Console
   # Place in:
   # - kid_app/android/app/google-services.json
   # - admin_app/android/app/google-services.json
   ```

4. **Install Dependencies**
   ```bash
   cd kid_app && flutter pub get
   cd ../admin_app && flutter pub get
   cd ../shared && flutter pub get
   cd ../scripts && npm install
   ```

5. **Seed Initial Data**
   ```bash
   # Get service account key from Firebase Console
   # Place as scripts/service-account-key.json
   npm run seed
   ```

6. **Run Applications**
   ```bash
   # Kid App
   cd kid_app
   flutter run

   # Admin App
   cd admin_app
   flutter run
   ```

## 📦 Building APKs

Use the provided build script:

```bash
./build.sh
```

Or build manually:

```bash
# Kid App
cd kid_app
flutter build apk --release
# Output: build/app/outputs/flutter-apk/app-release.apk

# Admin App
cd admin_app
flutter build apk --release
# Output: build/app/outputs/flutter-apk/app-release.apk
```

## 📁 Project Structure

```
AppAwin2/
├── shared/                      # Shared code package
│   ├── models/                  # Firestore data models
│   ├── services/               # Firebase service classes
│   ├── widgets/                # Reusable widgets
│   ├── utils/                  # Constants, helpers, themes
│   └── firebase/               # Security rules
│
├── kid_app/                    # Kids learning app
│   ├── lib/
│   │   ├── screens/            # App screens
│   │   │   ├── auth/           # Authentication
│   │   │   ├── home/           # Home & game selection
│   │   │   ├── parent/         # Parent dashboard
│   │   │   ├── story/          # Story reader
│   │   │   └── settings/       # Settings
│   │   └── main.dart           # App entry
│   └── android/                # Android configuration
│
├── admin_app/                  # Admin management app
│   ├── lib/
│   │   ├── screens/            # Admin screens
│   │   │   ├── auth/           # Admin login
│   │   │   ├── dashboard/      # Admin dashboard
│   │   │   ├── content/        # Content managers
│   │   │   ├── users/          # User management
│   │   │   └── analytics/      # Analytics views
│   │   └── main.dart           # App entry
│   └── android/                # Android configuration
│
├── scripts/                    # Utility scripts
│   ├── seed_firestore.js       # Database seeding script
│   └── package.json            # Node dependencies
│
├── docs/                       # Documentation
│   ├── SETUP_GUIDE.md          # Detailed setup instructions
│   ├── API_REFERENCE.md        # Firestore schema & API docs
│   └── README.md               # This file
│
├── build.sh                    # Build script for APKs
└── README.md                   # This file
```

## 🎮 Features

### Kid App Features
- ✅ **6 Educational Games** - Quiz, Drag & Drop, Puzzle, Memory, Crossword, Story
- ✅ **Level Progression** - Star-based unlocking system (1-3 stars per level)
- ✅ **TTS Story Reader** - Adjustable speed, word highlighting, 20 pre-made stories
- ✅ **Story Creation** - Template-based story builder for kids
- ✅ **Parent Dashboard** - 5 chart types (Bar, Line, Pie, Radar)
- ✅ **Analytics** - Track progress, time played, accuracy
- ✅ **Offline Mode** - Cache levels, sync when online
- ✅ **Parent Controls** - Time limits, schedules, game restrictions
- ✅ **Avatar Selection** - 8 kid-friendly avatars
- ✅ **Sound & Haptics** - Confetti animations, sound effects
- ✅ **Day/Night Mode** - Eye protection toggle

### Admin App Features
- ✅ **Content Management** - Full CRUD for all 6 game types
- ✅ **Visual Editors** - Drag-drop interfaces for content
- ✅ **Quiz Manager** - Image support, hints, bulk import/export
- ✅ **Story Manager** - Rich text editor, difficulty levels
- ✅ **User Management** - View, reset, ban users
- ✅ **Advanced Analytics** - Retention cohorts, drop-off analysis
- ✅ **Export Reports** - CSV, PDF summary reports
- ✅ **Audit Logs** - Track all admin actions
- ✅ **System Settings** - Maintenance mode, force updates
- ✅ **Role-Based Access** - Super Admin, Content Editor, Viewer
- ✅ **Responsive Design** - Works on phone, tablet, desktop

## 🛠️ Tech Stack

### Frontend
- **Flutter** 3.0+ (Dart)
- **Riverpod** - State management
- **go_router** - Navigation
- **fl_chart** - Analytics charts
- **flutter_tts** - Text-to-speech
- **shared_preferences** - Local storage
- **hive** - Offline database
- **cached_network_image** - Image caching

### Backend
- **Cloud Firestore** - Real-time database
- **Firebase Auth** - Authentication
- **Firebase Storage** - File storage
- **Firebase Functions** (Optional) - Backend triggers

## 📊 Games Overview

### 1. Quiz Game
- 20 levels, 5 questions per level
- 30-second timer per question
- Image support with hints
- Scoring: 100 base - 10/wrong + time bonus

### 2. Drag & Drop
- 15 levels with 4-8 pairs
- Snap-to-zone with haptic feedback
- Success animations
- Scoring: 50 points per correct pair

### 3. Puzzle Game
- Sliding puzzles (3x3, 4x4, 5x5)
- Reference image support
- Move counter and timer
- Scoring: 100 base - (moves × 2)

### 4. Memory Game
- Card matching (4x4, 6x6, 8x8 grids)
- 12 levels
- Flip animations & sound effects
- Scoring: 200 base - (attempts × 5)

### 5. Crossword Game
- Picture clues, 8x8 maximum grid
- 10 levels
- Hint system (3 per level)
- Scoring: 50 points per correct word

### 6. Story with TTS
- 20 pre-made stories
- Adjustable TTS speed (0.5x-2x)
- Word-by-word highlighting
- Story creation mode with templates

## 🔐 Security

- Firebase Security Rules included
- Role-based access control
- Audit logging for admin actions
- Secure image storage with CORS
- Input validation on all forms

## 📚 Documentation

- **[Setup Guide](docs/SETUP_GUIDE.md)** - Complete 30-minute setup instructions
- **[API Reference](docs/API_REFERENCE.md)** - Firestore schema and API documentation

## 📱 Screenshots

### Kid App
- Home screen with game categories
- Quiz game with multiple choice
- Story reader with TTS
- Parent dashboard with analytics

### Admin App
- Dashboard with metrics
- Quiz manager with filters
- User management list
- Advanced analytics charts

## 🔑 Default Credentials

After setup:

**Admin:**
- Email: `admin@example.com`
- Password: (Set in Firebase Console)

Create admin user:
1. Firebase Console → Authentication → Users
2. Click "Add user"
3. Enter email and password

## 🚧 Roadmap

- [ ] Add more game types
- [ ] Multiplayer features
- [ ] Achievement system
- [ ] Leaderboards
- [ ] Push notifications
- [ ] iOS support
- [ ] Web support for kid app
- [ ] More languages
- [ ] Advanced analytics dashboard

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch
3. Commit your changes
4. Push to the branch
5. Open a Pull Request

## 📄 License

Proprietary - All rights reserved

## 👥 Support

For issues or questions:
- Check documentation in `docs/` folder
- Review Firebase Console logs
- Run `flutter doctor` for environment issues

## ⚡ Performance

- Target: 60fps on mid-range devices (3GB RAM)
- Optimized images with caching
- Offline-first architecture
- Efficient state management

## 🧪 Testing

```bash
# Kid App tests
cd kid_app
flutter test

# Admin App tests
cd admin_app
flutter test

# Run with coverage
flutter test --coverage
```

## 📦 Deployment

### Play Store

1. Create signing keys
2. Configure `android/app/build.gradle`
3. Build release APK or AAB
4. Upload to Play Console

### Firebase Hosting (Admin Web)

```bash
cd admin_app
flutter build web
firebase deploy
```

---

**Built with ❤️ for kids everywhere**

*Version 1.0.0*
