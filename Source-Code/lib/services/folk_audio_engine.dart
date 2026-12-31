import 'dart:async';

import 'package:audioplayers/audioplayers.dart';

/// Wraps [AudioPlayer] to play bundled live-instrument WAV/MP3 folk audio files
/// offline on Android, iOS, and Web, with safe error handling in headless tests.
class FolkAudioEngine {
  FolkAudioEngine({
    required this.onPositionChanged,
    required this.onDurationChanged,
    required this.onCompleted,
  });

  final void Function(Duration position) onPositionChanged;
  final void Function(Duration duration) onDurationChanged;
  final void Function() onCompleted;

  AudioPlayer? _player;
  StreamSubscription<Duration>? _posSub;
  StreamSubscription<Duration>? _durSub;
  StreamSubscription<void>? _doneSub;
  bool _hasActiveSource = false;

  bool get hasActiveSource => _hasActiveSource;

  void _ensurePlayer() {
    if (_player != null) return;
    final player = AudioPlayer();
    _player = player;
    _posSub = player.onPositionChanged.listen(onPositionChanged);
    _durSub = player.onDurationChanged.listen(onDurationChanged);
    _doneSub = player.onPlayerComplete.listen((_) => onCompleted());
  }

  /// Plays a bundled asset relative to `assets/` (e.g., `audio/tn_parai_isai.wav`).
  /// Returns true if native audio started successfully; false if unavailable.
  Future<bool> playAsset(String assetPath, {bool loop = false}) async {
    try {
      _ensurePlayer();
      final player = _player!;
      await player.stop();
      await player.setReleaseMode(loop ? ReleaseMode.loop : ReleaseMode.stop);
      await player.setVolume(1.0);
      await player.play(AssetSource(assetPath));
      _hasActiveSource = true;
      return true;
    } catch (_) {
      _hasActiveSource = false;
      return false;
    }
  }

  Future<void> pause() async {
    if (!_hasActiveSource || _player == null) return;
    try {
      await _player!.pause();
    } catch (_) {}
  }

  Future<void> resume() async {
    if (!_hasActiveSource || _player == null) return;
    try {
      await _player!.resume();
    } catch (_) {}
  }

  Future<void> seek(Duration position) async {
    if (!_hasActiveSource || _player == null) return;
    try {
      await _player!.seek(position);
    } catch (_) {}
  }

  Future<void> setLoop(bool loop) async {
    if (_player == null) return;
    try {
      await _player!.setReleaseMode(loop ? ReleaseMode.loop : ReleaseMode.stop);
    } catch (_) {}
  }

  Future<void> stop() async {
    _hasActiveSource = false;
    if (_player == null) return;
    try {
      await _player!.stop();
    } catch (_) {}
  }

  void dispose() {
    _posSub?.cancel();
    _durSub?.cancel();
    _doneSub?.cancel();
    _player?.dispose();
    _player = null;
  }
}
