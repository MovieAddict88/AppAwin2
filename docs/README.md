# Kids Learning Games Platform

A comprehensive Flutter-based educational gaming platform with dual applications: a kid-focused learning app and an admin content management system.

## 📱 Applications

### Kid App
- 6 educational games with level progression
- Star-based unlocking system
- TTS story reader
- Parent dashboard with analytics
- Offline support
- Kid-friendly UI

### Admin App
- Full CRUD for game content
- User management
- Advanced analytics
- Bulk import/export
- Role-based access control
- Responsive design

## 🚀 Quick Start

```bash
# Clone the repository
git clone <repository-url>
cd project

# Setup Firebase (see docs/SETUP_GUIDE.md)
# 1. Create Firebase project
# 2. Enable Authentication
# 3. Create Firestore database
# 4. Apply security rules
# 5. Download google-services.json for both apps

# Install dependencies
cd kid_app && flutter pub get
cd ../admin_app && flutter pub get
cd ../shared && flutter pub get

# Run Kid App
cd ../kid_app
flutter run

# Run Admin App
cd ../admin_app
flutter run
```

## 📁 Project Structure

```
project/
├── shared/                  # Shared code package
│   ├── models/             # Data models
│   ├── services/          # Firebase services
│   ├── widgets/            # Shared widgets
│   ├── utils/              # Utilities
│   └── firebase/           # Firebase configuration
│
├── kid_app/                # Kids game application
│   ├── lib/
│   │   ├── screens/        # App screens
│   │   ├── widgets/        # Kid-specific widgets
│   │   ├── services/       # Kid app services
│   │   └── main.dart       # App entry point
│   └── android/            # Android configuration
│
├── admin_app/              # Admin application
│   ├── lib/
│   │   ├── screens/        # Admin screens
│   │   ├── widgets/        # Admin widgets
│   │   ├── services/       # Admin services
│   │   └── main.dart       # App entry point
│   └── android/            # Android configuration
│
├── scripts/                # Utility scripts
│   ├── seed_firestore.js   # Database seeding script
│   └── package.json        # Node dependencies
│
└── docs/                   # Documentation
    ├── SETUP_GUIDE.md      # Complete setup instructions
    ├── API_REFERENCE.md    # Firestore API documentation
    └── README.md           # This file
```

## 🎮 Games

### 1. Quiz Game
- Multiple choice questions
- 20 levels, 5 questions per level
- Timer (30 seconds per question)
- Image support
- Instant feedback

### 2. Drag & Drop
- Match items to categories
- 15 levels with increasing difficulty
- Snap-to-zone with haptic feedback
- Success animations

### 3. Puzzle Game
- Sliding puzzles (3x3, 4x4, 5x5)
- 15 levels
- Move counter and timer
- Reference image support

### 4. Memory Game
- Card matching (4x4, 6x6, 8x8 grids)
- 12 levels
- Flip animations
- Sound effects

### 5. Crossword Game
- Picture clues
- 8x8 maximum grid
- Hint system
- Letter-by-letter input

### 6. Story with TTS
- Pre-made stories (20 total)
- Text-to-speech reading
- Word highlighting
- Adjustable speed
- Story creation mode

## 🛠️ Tech Stack

### Frontend
- **Framework:** Flutter (Dart)
- **State Management:** Riverpod
- **Navigation:** go_router
- **Charts:** fl_chart
- **TTS:** flutter_tts
- **Storage:** shared_preferences, hive

### Backend
- **Database:** Cloud Firestore
- **Authentication:** Firebase Auth
- **Storage:** Firebase Storage
- **Functions:** Firebase Functions (optional)

### Development
- **Language:** Dart 3.0+
- **Android SDK:** 21-34
- **Target SDK:** 34

## 📊 Features

### Kid App
- ✅ Parent account with multiple kid profiles
- ✅ 6 fully functional games
- ✅ Level progression with star unlocking
- ✅ TTS story reader with highlighting
- ✅ Parent dashboard with 5 chart types
- ✅ Analytics and statistics
- ✅ Offline mode with sync
- ✅ Parent controls (time limits, schedules)
- ✅ Avatar selection (8 options)
- ✅ Confetti animations and sound effects
- ✅ Day/night mode

### Admin App
- ✅ Full CRUD for all game content
- ✅ Visual content editors
- ✅ User management dashboard
- ✅ Advanced analytics (cohort, retention, drop-off)
- ✅ Bulk CSV import/export
- ✅ Audit log viewer
- ✅ System settings panel
- ✅ Role-based access (3 roles)
- ✅ Responsive design
- ✅ Real-time updates

## 🔧 Configuration

### Firebase Setup
See [SETUP_GUIDE.md](SETUP_GUIDE.md) for detailed Firebase setup instructions.

### Environment Variables
No environment variables required. Configuration is done through Firebase configuration files.

### Security Rules
Apply the security rules from `shared/firebase/security_rules.txt` to protect your database.

## 📦 Building APKs

### Kid App
```bash
cd kid_app
flutter build apk --release
# Output: build/app/outputs/flutter-apk/app-release.apk
```

### Admin App
```bash
cd admin_app
flutter build apk --release
# Output: build/app/outputs/flutter-apk/app-release.apk
```

### Release Signing
Add your signing configuration to `android/app/build.gradle`:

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

## 🗄️ Seeding Initial Data

```bash
cd scripts
npm install
npm run seed
```

This will:
- Create sample quiz questions (5 levels)
- Create drag & drop pairs (3 levels)
- Create sample stories (3 stories)
- Create default admin user

## 📚 Documentation

- [Setup Guide](SETUP_GUIDE.md) - Complete setup instructions
- [API Reference](API_REFERENCE.md) - Firestore schema and API documentation

## 🔐 Security

- All Firebase security rules are included
- Role-based access control
- Audit logging for admin actions
- Secure image storage

## 🌐 Browser Support

Admin app supports web deployment:

```bash
cd admin_app
flutter build web
# Output: build/web/
```

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch
3. Commit your changes
4. Push to the branch
5. Open a Pull Request

## 📄 License

This project is proprietary and confidential.

## 👥 Support

For issues or questions, please refer to the documentation or contact the development team.

## 🎯 Roadmap

- [ ] Add more game types
- [ ] Multiplayer features
- [ ] Achievement system
- [ ] Leaderboards
- [ ] Push notifications
- [ ] iOS support
- [ ] Web support for kid app
- [ ] More languages
- [ ] Advanced analytics dashboard

## ⚡ Performance

- Target: 60fps on mid-range devices (3GB RAM)
- Optimized images with caching
- Offline-first architecture
- Efficient state management with Riverpod

## 🧪 Testing

Run tests:

```bash
cd kid_app
flutter test

cd ../admin_app
flutter test
```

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

After running the seed script:

**Admin:**
- Email: `admin@example.com`
- Password: (Set in Firebase Authentication Console)

Create the admin user in Firebase Console:
1. Go to Authentication → Users
2. Click "Add user"
3. Enter email and password
4. Click "Add user"

---

**Built with ❤️ for kids everywhere**
