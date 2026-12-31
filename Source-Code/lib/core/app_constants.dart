abstract final class AppConstants {
  static const String appName = 'MELORA';
  static const String tagline = 'Voices of Living Heritage';
  static const String subtitle = 'Indian Folk Music & Culture';
  static const String version = '1.0.0';

  // SharedPreferences keys
  static const String prefThemeMode = 'melora_theme_mode';
  static const String prefLanguage = 'melora_language';
  static const String prefFavorites = 'melora_favorites';
  static const String prefRecentlyPlayed = 'melora_recently_played';
  static const String prefRecentlyViewed = 'melora_recently_viewed';
  static const String prefPlaylists = 'melora_playlists';
  static const String prefNotes = 'melora_notes';
  static const String prefBestQuizScore = 'melora_best_quiz_score';
  static const String prefQuizzesCompleted = 'melora_quizzes_completed';
  static const String prefTotalPlays = 'melora_total_plays';

  static const int maxRecentItems = 12;

  static const List<String> regions = [
    'All',
    'North',
    'West',
    'East',
    'South',
    'Northeast',
    'Central',
  ];

  static const List<String> moods = [
    'All',
    'Celebration',
    'Devotional',
    'Harvest',
    'Love & Ballads',
    'Storytelling',
    'Martial',
  ];
}
