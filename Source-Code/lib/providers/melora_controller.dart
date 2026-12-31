import 'dart:async';

import 'package:material_ui/material_ui.dart' hide RepeatMode;

import '../core/app_constants.dart';
import '../models/folk_models.dart';
import '../services/favorites_lookup.dart';
import '../services/folk_audio_engine.dart';
import '../services/folk_catalog.dart';
import '../services/melora_strings.dart';
import '../services/storage_service.dart';

enum RepeatMode { off, all, one }

enum PlaybackStatus { idle, playing, paused, stopped, unavailable }

/// Unified application controller for theme, library persistence & audio preview player.
class MeloraController extends ChangeNotifier {
  MeloraController({StorageService? storage}) : _storage = storage {
    if (_storage != null) {
      _themeMode = _storage.loadThemeMode();
      _language = _storage.loadLanguage();
      _favorites = _storage.loadFavorites();
      _recentlyPlayed = List<String>.from(_storage.loadRecentlyPlayed());
      _recentlyViewed = List<String>.from(_storage.loadRecentlyViewed());
      _playlists = List<UserPlaylist>.from(_storage.loadPlaylists());
      _notes = List<HeritageNote>.from(_storage.loadNotes());
      _bestQuizScore = _storage.loadBestQuizScore();
      _quizzesCompleted = _storage.loadQuizzesCompleted();
      _totalPlays = _storage.loadTotalPlays();
    } else {
      _favorites = {'tr_kesariya', 'trad_baul', 'inst_kamaicha'};
      _recentlyPlayed = ['tr_kesariya', 'tr_moner'];
      _playlists = [
        const UserPlaylist(
          id: 'pl_desert_evening',
          name: 'Royal Desert Evenings',
          description: 'Warm ballads and temple twilight moods.',
          trackIds: ['tr_kesariya', 'tr_thar_moon', 'tr_sopana_dawn'],
        ),
        const UserPlaylist(
          id: 'pl_harvest_joy',
          name: 'Harvest & Celebration',
          description: 'High-energy dhol, garba & spring beats.',
          trackIds: ['tr_vaisakhi', 'tr_rangilo', 'tr_bihu_breeze'],
        ),
      ];
      _notes = [
        const HeritageNote(
          id: 'note_welcome',
          title: 'First listening reflection',
          body: 'Explore Baul Sangeet and Rajasthan’s Manganiyar ballads — notice how drone strings anchor every melody.',
          createdAtIso: 'Welcome note',
        ),
      ];
    }
  }

  final StorageService? _storage;

  // Theme
  ThemeMode _themeMode = ThemeMode.light;
  ThemeMode get themeMode => _themeMode;

  void setThemeMode(ThemeMode mode) {
    if (_themeMode == mode) return;
    _themeMode = mode;
    _storage?.saveThemeMode(mode);
    notifyListeners();
  }

  void toggleLightDark() {
    setThemeMode(_themeMode == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark);
  }

  // Language (English 'en' | Tamil 'ta')
  String _language = 'en';
  String get languageCode => _language;
  bool get isTamil => _language == 'ta';
  MeloraStrings get strings => MeloraStrings.of(_language);

  void setLanguage(String code) {
    final normalized = code == 'ta' ? 'ta' : 'en';
    if (_language == normalized) return;
    _language = normalized;
    _storage?.saveLanguage(normalized);
    notifyListeners();
  }

  void toggleLanguage() {
    setLanguage(_language == 'ta' ? 'en' : 'ta');
  }

  // Library & Persistence
  Set<String> _favorites = {};
  List<String> _recentlyPlayed = [];
  List<String> _recentlyViewed = [];
  List<UserPlaylist> _playlists = [];
  List<HeritageNote> _notes = [];
  int _bestQuizScore = 0;
  int _quizzesCompleted = 0;
  int _totalPlays = 0;

  Set<String> get favorites => Set.unmodifiable(_favorites);
  List<String> get recentlyPlayedIds => List.unmodifiable(_recentlyPlayed);
  List<UserPlaylist> get playlists => List.unmodifiable(_playlists);
  List<HeritageNote> get notes => List.unmodifiable(_notes);
  int get bestQuizScore => _bestQuizScore;
  int get quizzesCompleted => _quizzesCompleted;
  int get totalPlays => _totalPlays;

  bool isFavorite(String key) => _favorites.contains(key);

  void toggleFavorite(String key) {
    if (_favorites.contains(key)) {
      _favorites.remove(key);
    } else {
      _favorites.add(key);
    }
    _storage?.saveFavorites(_favorites);
    notifyListeners();
  }

  List<FolkTrack> get favoriteTracks => FolkCatalog.tracks
      .where((t) => _favorites.contains(t.id))
      .toList();

  List<FolkTradition> get favoriteTraditions => FolkCatalog.traditions
      .where((t) => _favorites.contains('trad_${t.id}'))
      .toList();

  List<FolkInstrument> get favoriteInstruments => FavoritesLookup.allInstruments
      .where((i) => _favorites.contains('inst_${i.id}'))
      .toList();

  List<FolkFestival> get favoriteFestivals => FolkCatalog.festivals
      .where((f) => _favorites.contains('fest_${f.id}'))
      .toList();

  List<FolkTrack> get recentlyPlayedTracks => _recentlyPlayed
      .map(FolkCatalog.trackById)
      .whereType<FolkTrack>()
      .toList();

  void clearRecentlyPlayed() {
    _recentlyPlayed.clear();
    _storage?.saveRecentlyPlayed(_recentlyPlayed);
    notifyListeners();
  }

  List<RecentlyViewedEntry> get recentlyViewedItems => _recentlyViewed
      .map(RecentlyViewedEntry.tryDecode)
      .whereType<RecentlyViewedEntry>()
      .toList();

  void recordViewed({
    required String kind,
    required String id,
    required String title,
    String subtitle = '',
  }) {
    final entry = RecentlyViewedEntry(
      kind: kind,
      id: id,
      title: title,
      subtitle: subtitle,
    ).encode();
    if (_recentlyViewed.isNotEmpty && _recentlyViewed.first == entry) return;
    _recentlyViewed.removeWhere((raw) {
      final parsed = RecentlyViewedEntry.tryDecode(raw);
      return parsed != null && parsed.kind == kind && parsed.id == id;
    });
    _recentlyViewed.insert(0, entry);
    if (_recentlyViewed.length > AppConstants.maxRecentItems) {
      _recentlyViewed = _recentlyViewed.sublist(0, AppConstants.maxRecentItems);
    }
    _storage?.saveRecentlyViewed(_recentlyViewed);
    notifyListeners();
  }

  void clearRecentlyViewed() {
    _recentlyViewed.clear();
    _storage?.saveRecentlyViewed(_recentlyViewed);
    notifyListeners();
  }

  // Playlists
  void createPlaylist(String name, {String description = ''}) {
    final trimmed = name.trim();
    if (trimmed.isEmpty) return;
    final playlist = UserPlaylist(
      id: 'pl_${DateTime.now().microsecondsSinceEpoch}',
      name: trimmed,
      description: description.trim(),
      trackIds: const [],
    );
    _playlists.insert(0, playlist);
    _storage?.savePlaylists(_playlists);
    notifyListeners();
  }

  void deletePlaylist(String playlistId) {
    _playlists.removeWhere((p) => p.id == playlistId);
    _storage?.savePlaylists(_playlists);
    notifyListeners();
  }

  void renamePlaylist(String playlistId, String newName, String newDescription) {
    final idx = _playlists.indexWhere((p) => p.id == playlistId);
    if (idx == -1 || newName.trim().isEmpty) return;
    _playlists[idx] = _playlists[idx].copyWith(
      name: newName.trim(),
      description: newDescription.trim(),
    );
    _storage?.savePlaylists(_playlists);
    notifyListeners();
  }

  void addTrackToPlaylist(String playlistId, String trackId) {
    final idx = _playlists.indexWhere((p) => p.id == playlistId);
    if (idx == -1) return;
    final current = List<String>.from(_playlists[idx].trackIds);
    if (!current.contains(trackId)) {
      current.add(trackId);
      _playlists[idx] = _playlists[idx].copyWith(trackIds: current);
      _storage?.savePlaylists(_playlists);
      notifyListeners();
    }
  }

  void removeTrackFromPlaylist(String playlistId, String trackId) {
    final idx = _playlists.indexWhere((p) => p.id == playlistId);
    if (idx == -1) return;
    final current = List<String>.from(_playlists[idx].trackIds)..remove(trackId);
    _playlists[idx] = _playlists[idx].copyWith(trackIds: current);
    _storage?.savePlaylists(_playlists);
    notifyListeners();
  }

  // Heritage Notes
  void addNote(String title, String body) {
    if (title.trim().isEmpty && body.trim().isEmpty) return;
    final now = DateTime.now();
    final formattedDate =
        '${now.day.toString().padLeft(2, '0')}/${now.month.toString().padLeft(2, '0')}/${now.year}';
    _notes.insert(
      0,
      HeritageNote(
        id: 'note_${now.microsecondsSinceEpoch}',
        title: title.trim().isEmpty ? 'Untitled reflection' : title.trim(),
        body: body.trim(),
        createdAtIso: formattedDate,
      ),
    );
    _storage?.saveNotes(_notes);
    notifyListeners();
  }

  void deleteNote(String noteId) {
    _notes.removeWhere((n) => n.id == noteId);
    _storage?.saveNotes(_notes);
    notifyListeners();
  }

  // Quiz stats
  void recordQuizResult(int score) {
    _quizzesCompleted += 1;
    if (score > _bestQuizScore) {
      _bestQuizScore = score;
      _storage?.saveBestQuizScore(_bestQuizScore);
    }
    _storage?.saveQuizzesCompleted(_quizzesCompleted);
    notifyListeners();
  }

  // Real Offline Audio + Fallback Preview Timer
  bool _isDisposed = false;
  late final FolkAudioEngine _audioEngine = FolkAudioEngine(
    onPositionChanged: (position) {
      if (_isDisposed || !_isUsingLiveAudio) return;
      final secs = position.inSeconds.clamp(0, _activeDurationSeconds);
      if (secs != _elapsedSeconds) {
        _elapsedSeconds = secs;
        _safeNotify();
      }
    },
    onDurationChanged: (duration) {
      if (_isDisposed) return;
      if (duration.inSeconds > 0 && duration.inSeconds != _activeDurationSeconds) {
        _activeDurationSeconds = duration.inSeconds;
        _safeNotify();
      }
    },
    onCompleted: () {
      if (_isDisposed || !_isUsingLiveAudio) return;
      if (_repeatMode == RepeatMode.one) {
        unawaited(_audioEngine.seek(Duration.zero));
        unawaited(_audioEngine.resume());
      } else {
        nextTrack();
      }
    },
    onError: (message) {
      if (_isDisposed || _currentTrack == null) return;
      _audioMessage = message;
      _playbackStatus = PlaybackStatus.unavailable;
      _safeNotify();
    },
  );

  void _safeNotify() {
    if (!_isDisposed) notifyListeners();
  }

  FolkTrack? _currentTrack;
  List<FolkTrack> _queue = List<FolkTrack>.from(FolkCatalog.tracks);
  PlaybackStatus _playbackStatus = PlaybackStatus.idle;
  String? _audioMessage;
  bool _isPlaying = false;
  bool _isUsingLiveAudio = false;
  int _elapsedSeconds = 0;
  int _activeDurationSeconds = 1;
  bool _shuffle = false;
  RepeatMode _repeatMode = RepeatMode.all;
  Timer? _ticker;

  FolkTrack? get currentTrack => _currentTrack;
  PlaybackStatus get playbackStatus => _playbackStatus;
  String? get audioMessage => _audioMessage;
  bool get isPlaying => _isPlaying;
  bool get isPaused => _playbackStatus == PlaybackStatus.paused;
  bool get isStopped => _playbackStatus == PlaybackStatus.stopped;
  bool get isUsingLiveAudio => _isUsingLiveAudio;
  int get elapsedSeconds => _elapsedSeconds;
  int get activeDurationSeconds => _currentTrack == null ? 0 : _activeDurationSeconds;
  bool get shuffle => _shuffle;
  RepeatMode get repeatMode => _repeatMode;

  String get playbackStatusLabel => switch (_playbackStatus) {
        PlaybackStatus.playing => _isUsingLiveAudio ? 'Playing • Live Audio' : 'Playing • Preview',
        PlaybackStatus.paused => 'Paused',
        PlaybackStatus.stopped => 'Stopped',
        PlaybackStatus.unavailable => 'Audio unavailable • Safe preview',
        PlaybackStatus.idle => 'Ready to play',
      };

  void clearAudioMessage() {
    if (_audioMessage == null) return;
    _audioMessage = null;
    notifyListeners();
  }

  double get playbackProgress {
    if (_currentTrack == null || _activeDurationSeconds <= 0) return 0;
    return (_elapsedSeconds / _activeDurationSeconds).clamp(0.0, 1.0);
  }

  String get formattedElapsed {
    final mins = _elapsedSeconds ~/ 60;
    final secs = _elapsedSeconds % 60;
    return '$mins:${secs.toString().padLeft(2, '0')}';
  }

  String get formattedTotalDuration {
    if (_currentTrack == null) return '0:00';
    final mins = _activeDurationSeconds ~/ 60;
    final secs = _activeDurationSeconds % 60;
    return '$mins:${secs.toString().padLeft(2, '0')}';
  }

  void playTrack(FolkTrack track, {List<FolkTrack>? queue}) {
    if (queue != null && queue.isNotEmpty) {
      _queue = List<FolkTrack>.from(queue);
    }
    _ticker?.cancel();
    _currentTrack = track;
    _elapsedSeconds = 0;
    _activeDurationSeconds = track.durationSeconds > 0 ? track.durationSeconds : 20;
    _audioMessage = null;
    _isPlaying = true;
    _playbackStatus = PlaybackStatus.playing;
    _isUsingLiveAudio = false;
    _totalPlays += 1;
    _storage?.saveTotalPlays(_totalPlays);

    _recentlyPlayed.remove(track.id);
    _recentlyPlayed.insert(0, track.id);
    if (_recentlyPlayed.length > AppConstants.maxRecentItems) {
      _recentlyPlayed = _recentlyPlayed.sublist(0, AppConstants.maxRecentItems);
    }
    _storage?.saveRecentlyPlayed(_recentlyPlayed);

    if (track.hasLiveAudio) {
      unawaited(_startLiveAudio(track));
    } else {
      _audioMessage = 'No bundled audio file for ${track.title} — using safe preview timer.';
      _playbackStatus = PlaybackStatus.unavailable;
      unawaited(_audioEngine.stop());
      _startTicker();
    }
    notifyListeners();
  }

  Future<void> _startLiveAudio(FolkTrack track) async {
    final started = await _audioEngine.playAsset(
      track.audioAsset!,
      loop: _repeatMode == RepeatMode.one,
    );
    // Ignore stale callbacks if user already switched tracks or disposed controller
    if (_isDisposed || _currentTrack?.id != track.id) return;
    if (started) {
      _isUsingLiveAudio = true;
      _audioMessage = null;
      _playbackStatus = _isPlaying ? PlaybackStatus.playing : PlaybackStatus.paused;
      _safeNotify();
    } else {
      _isUsingLiveAudio = false;
      _playbackStatus = PlaybackStatus.unavailable;
      _audioMessage ??= 'Audio sample missing or unavailable for ${track.title} (${track.state}).';
      if (_isPlaying) {
        _startTicker();
      }
      _safeNotify();
    }
  }

  void pausePlayback() {
    if (_currentTrack == null || !_isPlaying) return;
    _isPlaying = false;
    _playbackStatus = PlaybackStatus.paused;
    if (_isUsingLiveAudio) {
      unawaited(_audioEngine.pause());
    } else {
      _ticker?.cancel();
    }
    notifyListeners();
  }

  void resumePlayback() {
    final track = _currentTrack;
    if (track == null) {
      playTrack(FolkCatalog.tracks.first);
      return;
    }
    if (_playbackStatus == PlaybackStatus.stopped) {
      playTrack(track);
      return;
    }
    if (_isPlaying) return;
    _isPlaying = true;
    _playbackStatus = PlaybackStatus.playing;
    if (_isUsingLiveAudio) {
      unawaited(_audioEngine.resume());
    } else {
      _startTicker();
    }
    notifyListeners();
  }

  /// Stops audio cleanly and resets position to 0:00 while keeping the current
  /// song name & state visible so users can press Play/Resume again anytime.
  void stopPlayback() {
    _ticker?.cancel();
    unawaited(_audioEngine.stop());
    _isUsingLiveAudio = false;
    _isPlaying = false;
    _elapsedSeconds = 0;
    _playbackStatus = _currentTrack == null ? PlaybackStatus.idle : PlaybackStatus.stopped;
    notifyListeners();
  }

  void togglePlayPause() {
    if (_currentTrack == null) {
      playTrack(FolkCatalog.tracks.first);
      return;
    }
    if (_isPlaying) {
      pausePlayback();
    } else {
      resumePlayback();
    }
  }

  void seekToFraction(double fraction) {
    final track = _currentTrack;
    if (track == null) return;
    final targetSecs = (fraction.clamp(0.0, 1.0) * _activeDurationSeconds).round();
    _elapsedSeconds = targetSecs;
    if (_isUsingLiveAudio) {
      unawaited(_audioEngine.seek(Duration(seconds: targetSecs)));
    }
    notifyListeners();
  }

  void toggleShuffle() {
    _shuffle = !_shuffle;
    notifyListeners();
  }

  void cycleRepeatMode() {
    _repeatMode = switch (_repeatMode) {
      RepeatMode.off => RepeatMode.all,
      RepeatMode.all => RepeatMode.one,
      RepeatMode.one => RepeatMode.off,
    };
    if (_isUsingLiveAudio) {
      unawaited(_audioEngine.setLoop(_repeatMode == RepeatMode.one));
    }
    notifyListeners();
  }

  void nextTrack() {
    if (_queue.isEmpty) return;
    if (_currentTrack == null) {
      playTrack(_queue.first);
      return;
    }
    final currentIndex = _queue.indexWhere((t) => t.id == _currentTrack!.id);
    if (_shuffle && _queue.length > 1) {
      final nextIndex = (currentIndex + 3) % _queue.length;
      playTrack(_queue[nextIndex]);
      return;
    }
    if (currentIndex + 1 < _queue.length) {
      playTrack(_queue[currentIndex + 1]);
    } else if (_repeatMode == RepeatMode.all) {
      playTrack(_queue.first);
    } else {
      stopPlayback();
    }
  }

  void previousTrack() {
    if (_queue.isEmpty) return;
    if (_elapsedSeconds > 3) {
      _elapsedSeconds = 0;
      if (_isUsingLiveAudio) {
        unawaited(_audioEngine.seek(Duration.zero));
      }
      notifyListeners();
      return;
    }
    final currentIndex = _queue.indexWhere((t) => t.id == _currentTrack?.id);
    final prevIndex = currentIndex <= 0 ? _queue.length - 1 : currentIndex - 1;
    playTrack(_queue[prevIndex]);
  }

  void dismissPlayer() {
    _ticker?.cancel();
    unawaited(_audioEngine.stop());
    _isUsingLiveAudio = false;
    _isPlaying = false;
    _playbackStatus = PlaybackStatus.idle;
    _audioMessage = null;
    _currentTrack = null;
    _elapsedSeconds = 0;
    notifyListeners();
  }

  void _startTicker() {
    _ticker?.cancel();
    _ticker = Timer.periodic(const Duration(seconds: 1), (_) {
      final track = _currentTrack;
      if (!_isPlaying || track == null || _isUsingLiveAudio) return;
      if (_elapsedSeconds + 1 < _activeDurationSeconds) {
        _elapsedSeconds += 1;
        notifyListeners();
      } else if (_repeatMode == RepeatMode.one) {
        _elapsedSeconds = 0;
        notifyListeners();
      } else {
        nextTrack();
      }
    });
  }

  @override
  void dispose() {
    _isDisposed = true;
    _ticker?.cancel();
    _audioEngine.dispose();
    super.dispose();
  }
}

/// InheritedNotifier wrapper so any screen/widget can read [MeloraController].
class MeloraScope extends InheritedNotifier<MeloraController> {
  const MeloraScope({
    super.key,
    required MeloraController controller,
    required super.child,
  }) : super(notifier: controller);

  static MeloraController of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<MeloraScope>();
    assert(scope != null, 'MeloraScope not found in widget tree');
    return scope!.notifier!;
  }
}
