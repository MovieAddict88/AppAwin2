class AppConstants {
  // App Info
  static const String appName = 'Kids Learning Games';
  static const String adminAppName = 'Kids Learning Admin';

  // Game Configuration
  static const int maxStars = 3;
  static const double starThreshold1 = 0.50; // 50% score
  static const double starThreshold2 = 0.75; // 75% score
  static const double starThreshold3 = 0.90; // 90% score

  // Quiz Game
  static const int quizQuestionsPerLevel = 5;
  static const int quizMaxLevels = 20;
  static const int quizTimePerQuestion = 30; // seconds
  static const int quizBaseScore = 100;
  static const int quizWrongAnswerPenalty = 10;
  static const int quizTimeBonus = 50;

  // Drag & Drop Game
  static const int dragDropMaxLevels = 15;
  static const int dragDropPairsPerLevel = 8;
  static const int dragDropScorePerPair = 50;

  // Puzzle Game
  static const int puzzleMaxLevels = 15;
  static const int puzzleBaseScore = 100;
  static const int puzzleMovePenalty = 2;

  // Memory Game
  static const int memoryMaxLevels = 12;
  static const int memoryBaseScore = 200;
  static const int memoryAttemptPenalty = 5;

  // Crossword Game
  static const int crosswordMaxLevels = 10;
  static const int crosswordGridSize = 8;
  static const int crosswordScorePerWord = 50;
  static const int crosswordMaxHints = 3;

  // Story
  static const int storyTotalStories = 20;
  static const double ttsMinSpeed = 0.5;
  static const double ttsMaxSpeed = 2.0;

  // Parent Controls
  static const int minDailyLimit = 30; // minutes
  static const int maxDailyLimit = 120; // minutes
  static const int defaultPin = '1234';

  // Analytics
  static const int analyticsRetentionDays = 90;

  // Admin
  static const List<String> adminRoles = ['super_admin', 'content_editor', 'viewer'];
  static const Duration adminSessionTimeout = Duration(minutes: 30);

  // Storage
  static const int maxImageSize = 5 * 1024 * 1024; // 5MB
  static const List<String> allowedImageTypes = ['jpg', 'jpeg', 'png'];

  // Offline
  static const int cachedLevelsPerGame = 3;
  static const int maxOfflineQueue = 50;

  // Animation
  static const Duration defaultAnimationDuration = Duration(milliseconds: 300);
  static const Duration confettiDuration = Duration(seconds: 3);
}

class AppStrings {
  // General
  static const String loading = 'Loading...';
  static const String error = 'Error';
  static const String success = 'Success';
  static const String retry = 'Retry';
  static const String cancel = 'Cancel';
  static const String save = 'Save';
  static const String delete = 'Delete';
  static const String edit = 'Edit';
  static const String add = 'Add';
  static const String back = 'Back';
  static const String next = 'Next';
  static const String done = 'Done';

  // Authentication
  static const String signIn = 'Sign In';
  static const String signUp = 'Sign Up';
  static const String signOut = 'Sign Out';
  static const String email = 'Email';
  static const String password = 'Password';
  static const String confirmPassword = 'Confirm Password';
  static const String forgotPassword = 'Forgot Password?';
  static const String orContinueWith = 'Or continue with';
  static const String noAccount = "Don't have an account?";
  static const String haveAccount = 'Already have an account?';

  // Games
  static const String quiz = 'Quiz';
  static const String dragDrop = 'Drag & Drop';
  static const String puzzle = 'Puzzle';
  static const String memory = 'Memory';
  static const String crossword = 'Crossword';
  static const String story = 'Story';

  // Progress
  static const String level = 'Level';
  static const String score = 'Score';
  static const String stars = 'Stars';
  static const String time = 'Time';
  static const String attempts = 'Attempts';
  static const String bestScore = 'Best Score';
  static const String bestTime = 'Best Time';

  // Parent
  static const String parentDashboard = 'Parent Dashboard';
  static const String settings = 'Settings';
  static const String dailyLimit = 'Daily Limit';
  static const String playHours = 'Play Hours';
  static const String resetProgress = 'Reset Progress';
  static const String exportData = 'Export Data';

  // Admin
  static const String adminDashboard = 'Admin Dashboard';
  static const String users = 'Users';
  static const String content = 'Content';
  static const String analytics = 'Analytics';
  static const String reports = 'Reports';
  static const String auditLogs = 'Audit Logs';
  static const String systemSettings = 'System Settings';

  // Messages
  static const String levelCompleted = 'Level Completed!';
  static const String gameCompleted = 'Game Completed!';
  static const String newHighScore = 'New High Score!';
  static const String tryAgain = 'Try Again';
  static const String correct = 'Correct!';
  static const String incorrect = 'Incorrect';
}
