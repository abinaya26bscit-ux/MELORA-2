import 'dart:async';

import 'package:audioplayers/audioplayers.dart';

/// Wraps [AudioPlayer] to play bundled live-instrument WAV/MP3 folk audio files
/// offline on Android, iOS, and Web, with race-safety, Stop/Pause/Resume support,
/// and crash-proof handling of missing or unsupported audio assets.
class FolkAudioEngine {
  FolkAudioEngine({
    required this.onPositionChanged,
    required this.onDurationChanged,
    required this.onCompleted,
    this.onError,
  });

  final void Function(Duration position) onPositionChanged;
  final void Function(Duration duration) onDurationChanged;
  final void Function() onCompleted;
  final void Function(String message)? onError;

  AudioPlayer? _player;
  StreamSubscription<Duration>? _posSub;
  StreamSubscription<Duration>? _durSub;
  StreamSubscription<void>? _doneSub;
  bool _hasActiveSource = false;
  bool _disposed = false;
  int _requestId = 0;

  bool get hasActiveSource => _hasActiveSource;

  void _ensurePlayer() {
    if (_disposed || _player != null) return;
    final player = AudioPlayer();
    _player = player;
    _posSub = player.onPositionChanged.listen(
      (pos) {
        if (!_disposed && _hasActiveSource) onPositionChanged(pos);
      },
      onError: (_) {
        if (!_disposed) onError?.call('Audio playback interrupted.');
      },
    );
    _durSub = player.onDurationChanged.listen(
      (dur) {
        if (!_disposed && _hasActiveSource && dur.inMilliseconds > 0) {
          onDurationChanged(dur);
        }
      },
      onError: (_) {},
    );
    _doneSub = player.onPlayerComplete.listen(
      (_) {
        if (!_disposed && _hasActiveSource) onCompleted();
      },
      onError: (_) {},
    );
  }

  /// Plays a bundled asset relative to `assets/` (e.g., `audio/tn_inst_thavil.wav`).
  /// Uses a request token so rapid track switching never lets stale callbacks win,
  /// and returns `false` without throwing when an asset is missing or unavailable.
  Future<bool> playAsset(String assetPath, {bool loop = false}) async {
    final normalized = assetPath.trim().replaceFirst(RegExp(r'^assets/'), '');
    if (normalized.isEmpty) {
      _hasActiveSource = false;
      onError?.call('Audio file path is missing for this folk sample.');
      return false;
    }

    if (_disposed) return false;
    final currentRequest = ++_requestId;
    try {
      _ensurePlayer();
      final player = _player!;
      await player.stop();
      if (_disposed || currentRequest != _requestId) return false;
      await player.setReleaseMode(loop ? ReleaseMode.loop : ReleaseMode.stop);
      await player.setVolume(1.0);
      await player.play(AssetSource(normalized));
      if (_disposed || currentRequest != _requestId) {
        await player.stop();
        return false;
      }
      _hasActiveSource = true;
      return true;
    } catch (e) {
      if (!_disposed && currentRequest == _requestId) {
        _hasActiveSource = false;
        onError?.call('Sample file could not be loaded ($normalized).');
      }
      return false;
    }
  }

  Future<void> pause() async {
    if (!_hasActiveSource || _player == null) return;
    try {
      await _player!.pause();
    } catch (_) {
      onError?.call('Could not pause audio playback.');
    }
  }

  Future<void> resume() async {
    if (!_hasActiveSource || _player == null) return;
    try {
      await _player!.resume();
    } catch (_) {
      onError?.call('Could not resume audio playback.');
    }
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
    _requestId++;
    _hasActiveSource = false;
    if (_player == null) return;
    try {
      await _player!.stop();
    } catch (_) {}
  }

  void dispose() {
    _disposed = true;
    _requestId++;
    _hasActiveSource = false;
    final posSub = _posSub;
    final durSub = _durSub;
    final doneSub = _doneSub;
    final player = _player;
    _posSub = null;
    _durSub = null;
    _doneSub = null;
    _player = null;
    unawaited(_safeCancel(posSub));
    unawaited(_safeCancel(durSub));
    unawaited(_safeCancel(doneSub));
    if (player != null) {
      unawaited(_safeDisposePlayer(player));
    }
  }

  Future<void> _safeCancel(StreamSubscription<dynamic>? sub) async {
    try {
      await sub?.cancel();
    } catch (_) {}
  }

  Future<void> _safeDisposePlayer(AudioPlayer player) async {
    try {
      await player.dispose();
    } catch (_) {}
  }
}
