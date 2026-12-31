import 'dart:convert';

import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../core/app_constants.dart';
import '../models/folk_models.dart';

/// Offline-first persistence layer backed by SharedPreferences.
class StorageService {
  StorageService._(this._prefs);

  final SharedPreferences _prefs;

  static Future<StorageService> init() async {
    final prefs = await SharedPreferences.getInstance();
    return StorageService._(prefs);
  }

  ThemeMode loadThemeMode() {
    final raw = _prefs.getString(AppConstants.prefThemeMode);
    return switch (raw) {
      'light' => ThemeMode.light,
      'dark' => ThemeMode.dark,
      _ => ThemeMode.light, // Default to signature Cream, Purple & Gold theme
    };
  }

  Future<void> saveThemeMode(ThemeMode mode) async {
    final value = switch (mode) {
      ThemeMode.light => 'light',
      ThemeMode.dark => 'dark',
      ThemeMode.system => 'system',
    };
    await _prefs.setString(AppConstants.prefThemeMode, value);
  }

  String loadLanguage() {
    final raw = _prefs.getString(AppConstants.prefLanguage);
    return raw == 'ta' ? 'ta' : 'en';
  }

  Future<void> saveLanguage(String code) async {
    await _prefs.setString(AppConstants.prefLanguage, code == 'ta' ? 'ta' : 'en');
  }

  List<String> loadRecentlyViewed() {
    return _prefs.getStringList(AppConstants.prefRecentlyViewed) ?? const [];
  }

  Future<void> saveRecentlyViewed(List<String> items) async {
    await _prefs.setStringList(AppConstants.prefRecentlyViewed, items);
  }

  Set<String> loadFavorites() {
    final list = _prefs.getStringList(AppConstants.prefFavorites) ?? const [];
    return list.toSet();
  }

  Future<void> saveFavorites(Set<String> favorites) async {
    await _prefs.setStringList(AppConstants.prefFavorites, favorites.toList());
  }

  List<String> loadRecentlyPlayed() {
    return _prefs.getStringList(AppConstants.prefRecentlyPlayed) ?? const [];
  }

  Future<void> saveRecentlyPlayed(List<String> trackIds) async {
    await _prefs.setStringList(AppConstants.prefRecentlyPlayed, trackIds);
  }

  List<UserPlaylist> loadPlaylists() {
    final raw = _prefs.getString(AppConstants.prefPlaylists);
    if (raw == null || raw.isEmpty) {
      return const [
        UserPlaylist(
          id: 'pl_desert_evening',
          name: 'Royal Desert Evenings',
          description: 'Warm ballads and temple twilight moods.',
          trackIds: ['tr_kesariya', 'tr_thar_moon', 'tr_sopana_dawn'],
        ),
        UserPlaylist(
          id: 'pl_harvest_joy',
          name: 'Harvest & Celebration',
          description: 'High-energy dhol, garba & spring beats.',
          trackIds: ['tr_vaisakhi', 'tr_rangilo', 'tr_bihu_breeze'],
        ),
      ];
    }
    try {
      final decoded = jsonDecode(raw) as List<dynamic>;
      return decoded
          .whereType<Map<String, dynamic>>()
          .map(UserPlaylist.fromJson)
          .toList();
    } catch (_) {
      return const [];
    }
  }

  Future<void> savePlaylists(List<UserPlaylist> playlists) async {
    final encoded = jsonEncode(playlists.map((p) => p.toJson()).toList());
    await _prefs.setString(AppConstants.prefPlaylists, encoded);
  }

  List<HeritageNote> loadNotes() {
    final raw = _prefs.getString(AppConstants.prefNotes);
    if (raw == null || raw.isEmpty) {
      return const [
        HeritageNote(
          id: 'note_welcome',
          title: 'First listening reflection',
          body: 'Explore Baul Sangeet and Rajasthan’s Manganiyar ballads — notice how drone strings anchor every melody.',
          createdAtIso: 'Welcome note',
        ),
      ];
    }
    try {
      final decoded = jsonDecode(raw) as List<dynamic>;
      return decoded
          .whereType<Map<String, dynamic>>()
          .map(HeritageNote.fromJson)
          .toList();
    } catch (_) {
      return const [];
    }
  }

  Future<void> saveNotes(List<HeritageNote> notes) async {
    final encoded = jsonEncode(notes.map((n) => n.toJson()).toList());
    await _prefs.setString(AppConstants.prefNotes, encoded);
  }

  int loadBestQuizScore() => _prefs.getInt(AppConstants.prefBestQuizScore) ?? 0;

  Future<void> saveBestQuizScore(int score) async {
    await _prefs.setInt(AppConstants.prefBestQuizScore, score);
  }

  int loadQuizzesCompleted() => _prefs.getInt(AppConstants.prefQuizzesCompleted) ?? 0;

  Future<void> saveQuizzesCompleted(int count) async {
    await _prefs.setInt(AppConstants.prefQuizzesCompleted, count);
  }

  int loadTotalPlays() => _prefs.getInt(AppConstants.prefTotalPlays) ?? 0;

  Future<void> saveTotalPlays(int count) async {
    await _prefs.setInt(AppConstants.prefTotalPlays, count);
  }
}
