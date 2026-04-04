# Kids Learning Games Platform - API Reference

## Firestore Collections Schema

### `/users/{userId}`

User profile documents.

**Fields:**
- `email` (string) - User email address
- `role` (enum: "parent" | "kid") - User role
- `parentId` (string, optional) - Parent user ID for kid accounts
- `name` (string) - Display name
- `age` (number, optional) - User age
- `avatarUrl` (string, optional) - Profile image URL
- `createdAt` (timestamp) - Account creation date
- `lastActive` (timestamp) - Last activity timestamp
- `isBanned` (boolean) - Account ban status
- `settings` (map) - User settings
  - `dailyLimit` (number) - Daily play time limit in minutes
  - `playHoursStart` (number) - Allowed play start hour (0-23)
  - `playHoursEnd` (number) - Allowed play end hour (0-23)
  - `soundEnabled` (boolean) - Sound effects enabled
  - `musicEnabled` (boolean) - Background music enabled
  - `hapticEnabled` (boolean) - Haptic feedback enabled

**Security Rules:**
- Read: Own profile or parent viewing child profiles
- Write: Own profile only

---

### `/progress/{progressId}`

Game progress tracking per user per level.

**Fields:**
- `userId` (string) - User ID
- `category` (string) - Game category: "quiz", "dragdrop", "puzzle", "memory", "crossword", "story"
- `level` (number) - Level number
- `starsEarned` (number) - Stars earned (0-3)
- `highScore` (number) - Best score achieved
- `bestTime` (number) - Best completion time in seconds
- `attempts` (number) - Number of attempts
- `lastPlayed` (timestamp) - Last play timestamp
- `unlocked` (boolean) - Level unlocked status
- `metadata` (map) - Game-specific metadata

**Security Rules:**
- Read/Write: Own progress only

---

### `/game_content/{contentId}`

Game content and questions.

**Fields:**
- `category` (string) - Game category
- `level` (number) - Level number
- `type` (string) - Content type
- `data` (map) - Content data (varies by game type)
  - **Quiz:** `questions` array with objects:
    - `id` (string)
    - `text` (string) - Question text
    - `options` (array) - Array of 4 options
    - `correct` (number) - Index of correct answer (0-3)
    - `imageUrl` (string, optional)
    - `hint` (string, optional)
  - **Drag Drop:** `pairs` array with objects:
    - `id` (string)
    - `leftItem` (string) - Item text
    - `leftImage` (string, optional) - Item image URL
    - `rightTarget` (string) - Target text
    - `rightImage` (string, optional) - Target image URL
  - **Puzzle:** Config object:
    - `gridSize` (number) - Grid size (3, 4, or 5)
    - `imageUrl` (string) - Puzzle image URL
    - `showReference` (boolean)
    - `showMoves` (boolean)
    - `showTimer` (boolean)
  - **Memory:** `cards` array with objects:
    - `id` (string)
    - `frontImage` (string)
    - `backImage` (string)
    - `pairId` (string)
  - **Crossword:** `words` array with objects:
    - `word` (string)
    - `clue` (string)
    - `row` (number)
    - `col` (number)
    - `direction` (string) - "across" or "down"
- `hints` (string, optional) - Level hints
- `imageUrl` (string, optional) - Level image URL
- `isActive` (boolean) - Content active status
- `recommendedAge` (number) - Recommended age
- `difficulty` (enum: "easy" | "medium" | "hard")
- `tags` (array of strings) - Content tags
- `createdAt` (timestamp)
- `updatedAt` (timestamp)

**Security Rules:**
- Read: Authenticated users, active content only
- Write: Admin users only

---

### `/stories/{storyId}`

Story content for TTS reader.

**Fields:**
- `title` (string) - Story title
- `content` (string) - Story content (HTML formatted)
- `author` (string) - Author name
- `userId` (string, optional) - Creator user ID (for kid-created stories)
- `isPublic` (boolean) - Public visibility
- `difficulty` (enum: "easy" | "medium" | "hard")
- `imageUrls` (array of strings) - Story image URLs
- `vocabulary` (array of strings) - Vocabulary words to highlight
- `featured` (boolean) - Featured story flag
- `reads` (number) - Read count
- `createdAt` (timestamp)

**Security Rules:**
- Read: Public stories or own stories
- Create: Authenticated users (own story)
- Update/Delete: Own stories only
- Admin: Full access

---

### `/analytics/{analyticsId}`

User gameplay analytics.

**Fields:**
- `userId` (string) - User ID
- `category` (string) - Game category
- `level` (number) - Level played
- `score` (number) - Final score
- `stars` (number) - Stars earned (0-3)
- `timeSpent` (number) - Time spent in seconds
- `answersCorrect` (number) - Correct answers count
- `answersTotal` (number) - Total questions/answers
- `timestamp` (timestamp) - Play timestamp
- `sessionId` (string) - Unique session ID

**Security Rules:**
- Create: Authenticated users (own data)
- Read: Own data only
- Admin: Full read access

---

### `/admins/{adminId}`

Admin user accounts.

**Fields:**
- `email` (string) - Admin email
- `role` (enum: "super_admin" | "content_editor" | "viewer")
- `name` (string) - Admin name
- `createdAt` (timestamp)
- `lastLogin` (timestamp)

**Security Rules:**
- Read: Admin users only
- Write: Own profile or super admin
- Create: Super admin only

---

### `/audit_logs/{logId}`

Admin action audit trail.

**Fields:**
- `adminId` (string) - Admin user ID
- `adminEmail` (string) - Admin email
- `action` (string) - Action type: "create", "update", "delete", "ban", "reset"
- `targetType` (string) - Target type: "user", "content", "setting"
- `targetId` (string) - Target document ID
- `changes` (map) - Before/after values
- `ipAddress` (string) - Admin IP address
- `timestamp` (timestamp)

**Security Rules:**
- Create: Admin users only
- Read: Super admin only

---

### `/system_settings/{settingId}`

Application-wide settings.

**Fields:**
- `settingId` (string) - Setting ID (document ID)
- `value` (any) - Setting value
- `updatedBy` (string) - Last updater
- `updatedAt` (timestamp)

**Common Settings:**
- `daily_limit` (number) - Default daily play limit in minutes
- `maintenance_mode` (boolean) - Maintenance mode toggle
- `force_update_version` (string) - Minimum app version
- `auto_approve_stories` (boolean) - Auto-approve kid stories
- `profanity_filter` (boolean) - Profanity filter enabled

**Security Rules:**
- Read: Authenticated users
- Write: Super admin only

---

### `/reports/{reportId}`

Content/user reports.

**Fields:**
- `reportedBy` (string) - Reporter user ID
- `contentType` (enum: "story" | "question" | "user")
- `contentId` (string) - Reported content ID
- `reason` (string) - Report reason
- `status` (enum: "pending" | "resolved" | "dismissed")
- `resolvedBy` (string, optional) - Resolving admin ID
- `createdAt` (timestamp)

**Security Rules:**
- Create: Authenticated users
- Read: Admin users
- Update: Admin users

---

## Firebase Storage Structure

```
/game_images/
  /quiz/{level}/{questionId}.jpg
  /puzzles/{level}/{puzzleId}.jpg
  /memory/{level}/card_{pairId}_{side}.jpg
  /dragdrop/{level}/{itemId}_{side}.jpg
  /stories/{storyId}/cover.jpg

/avatars/
  /default/avatar_{1-8}.png
  /user/{userId}.jpg

/temp/
  /uploads/{sessionId}/*  (auto-delete after 24hrs)
```

**Security Rules:**
- Read: Authenticated users
- Write: Authenticated users
- Auto-delete temp files after 24 hours

---

## Common Query Patterns

### Get User Progress by Category

```dart
final snapshot = await FirebaseFirestore.instance
  .collection('progress')
  .where('userId', isEqualTo: userId)
  .where('category', isEqualTo: 'quiz')
  .orderBy('level')
  .get();
```

### Get Active Game Content

```dart
final snapshot = await FirebaseFirestore.instance
  .collection('game_content')
  .where('category', isEqualTo: 'quiz')
  .where('isActive', isEqualTo: true)
  .orderBy('level')
  .get();
```

### Get Public Stories

```dart
final snapshot = await FirebaseFirestore.instance
  .collection('stories')
  .where('isPublic', isEqualTo: true)
  .where('featured', isEqualTo: true)
  .orderBy('createdAt', descending: true)
  .limit(20)
  .get();
```

### Get User Analytics (Last 7 Days)

```dart
final weekAgo = DateTime.now().subtract(Duration(days: 7));
final snapshot = await FirebaseFirestore.instance
  .collection('analytics')
  .where('userId', isEqualTo: userId)
  .where('timestamp', isGreaterThanOrEqualTo: Timestamp.fromDate(weekAgo))
  .orderBy('timestamp', descending: true)
  .get();
```

---

## Indexing Requirements

Create the following composite indexes in Firestore:

1. **progress collection:**
   - Fields: `userId`, `category`
   - Order: Ascending, Ascending

2. **analytics collection:**
   - Fields: `userId`, `timestamp`
   - Order: Ascending, Descending

3. **stories collection:**
   - Fields: `userId`, `createdAt`
   - Order: Ascending, Descending
   - Fields: `isPublic`, `featured`, `createdAt`
   - Order: Ascending, Ascending, Descending

4. **game_content collection:**
   - Fields: `category`, `isActive`, `level`
   - Order: Ascending, Ascending, Ascending

---

## Data Validation

### Star Calculation
- 3 stars: Score ≥ 90%
- 2 stars: Score ≥ 75%
- 1 star: Score ≥ 50%
- 0 stars: Score < 50%

### Level Unlocking
- Level 1: Always unlocked
- Level N+1: Requires Level N with ≥ 1 star
- Parent can override any unlock

### Age Recommendations
- Easy: Ages 3-5
- Medium: Ages 6-8
- Hard: Ages 9-12
