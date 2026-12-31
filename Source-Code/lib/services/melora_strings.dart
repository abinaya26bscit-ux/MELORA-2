/// Lightweight offline English (`en`) and Tamil (`ta`) strings for MELORA.
class MeloraStrings {
  const MeloraStrings._({required this.code});

  final String code;
  bool get isTamil => code == 'ta';

  static const MeloraStrings en = MeloraStrings._(code: 'en');
  static const MeloraStrings ta = MeloraStrings._(code: 'ta');

  static MeloraStrings of(String code) => code == 'ta' ? ta : en;

  // Navigation
  String get navHome => isTamil ? 'முகப்பு' : 'Home';
  String get navExplore => isTamil ? 'ஆராய்' : 'Explore';
  String get navInstruments => isTamil ? 'கருவிகள்' : 'Instruments';
  String get navQuiz => isTamil ? 'வினாடி' : 'Quiz';

  // Brand & Welcome
  String get tagline => isTamil ? 'வாழும் பாரம்பரியக் குரல்கள்' : 'Voices of Living Heritage';
  String get welcomeTitle => isTamil ? 'மெலோராவிற்கு வரவேற்கிறோம்' : 'Welcome to MELORA';
  String get goodMorning => isTamil ? 'காலை வணக்கம்' : 'Good Morning';
  String get goodAfternoon => isTamil ? 'மதிய வணக்கம்' : 'Good Afternoon';
  String get goodEvening => isTamil ? 'மாலை வணக்கம்' : 'Good Evening';

  // Sections
  String get folkCategories => isTamil ? 'நாட்டுப்புற வகைகள்' : 'Folk Categories';
  String get popularStates => isTamil ? 'பிரபல மாநிலங்கள்' : 'Popular States';
  String get featuredArtists => isTamil ? 'சிறப்பு கலைஞர்கள்' : 'Featured Artists';
  String get recentlyViewed => isTamil ? 'சமீபத்தில் பார்த்தவை' : 'Recently Viewed';
  String get recentlyViewedSubtitle =>
      isTamil ? 'மறுதொடக்கத்திலும் சேமிக்கப்படும்' : 'Saved across app restarts';
  String get myFavorites => isTamil ? 'என் விருப்பங்கள்' : 'My Favorites';
  String get myLibrary => isTamil ? 'என் நூலகம்' : 'My Library';
  String get clear => isTamil ? 'அழி' : 'Clear';

  // Language switcher
  String get languageTitle => isTamil ? 'மொழி / Language' : 'Language / மொழி';
  String get languageSubtitle => isTamil
      ? 'உங்கள் மொழித் தேர்வு சேமிக்கப்படும்'
      : 'Your choice is saved across restarts';
  String get englishLabel => 'English';
  String get tamilLabel => 'தமிழ்';
  String get shortToggleLabel => isTamil ? 'தமிழ்' : 'EN';

  // Core screens
  String get exploreTitle => isTamil ? 'கலாச்சார அட்லஸ்' : 'Cultural Atlas';
  String get instrumentsTitle => isTamil ? 'நாட்டுப்புற கருவிகள்' : 'Folk Instruments';
  String get quizTitle => isTamil ? 'நாட்டுப்புற பாரம்பரிய வினாடி வினா' : 'Folk Heritage Quiz';
}

/// Persisted recently viewed item stored in SharedPreferences.
class RecentlyViewedEntry {
  const RecentlyViewedEntry({
    required this.kind,
    required this.id,
    required this.title,
    required this.subtitle,
  });

  /// `state` | `instrument` | `tradition` | `song`
  final String kind;
  final String id;
  final String title;
  final String subtitle;

  String encode() => '$kind::$id::$title::$subtitle';

  static RecentlyViewedEntry? tryDecode(String raw) {
    final parts = raw.split('::');
    if (parts.length < 4) return null;
    final kind = parts[0].trim();
    final id = parts[1].trim();
    final title = parts[2].trim();
    final subtitle = parts.sublist(3).join('::').trim();
    if (kind.isEmpty || id.isEmpty || title.isEmpty) return null;
    return RecentlyViewedEntry(
      kind: kind,
      id: id,
      title: title,
      subtitle: subtitle,
    );
  }
}
