import 'package:material_ui/material_ui.dart' hide RepeatMode;

import '../models/folk_models.dart';
import '../providers/melora_controller.dart';
import '../theme/app_colors.dart';
import 'folk_art_disc.dart';
import 'playlist_picker_sheet.dart';
import 'waveform_bars.dart';

Future<void> showNowPlayingSheet(BuildContext context) async {
  await showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (_) => const _NowPlayingSheet(),
  );
}

class _NowPlayingSheet extends StatefulWidget {
  const _NowPlayingSheet();

  @override
  State<_NowPlayingSheet> createState() => _NowPlayingSheetState();
}

class _NowPlayingSheetState extends State<_NowPlayingSheet> with SingleTickerProviderStateMixin {
  int _infoTab = 0; // 0 = Artwork, 1 = Lyrics, 2 = Story
  late final AnimationController _spinController;

  @override
  void initState() {
    super.initState();
    _spinController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 22),
    );
  }

  @override
  void dispose() {
    _spinController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final controller = MeloraScope.of(context);
    final track = controller.currentTrack;
    if (track == null) return const SizedBox.shrink();

    if (controller.isPlaying && !_spinController.isAnimating) {
      _spinController.repeat();
    } else if (!controller.isPlaying && _spinController.isAnimating) {
      _spinController.stop();
    }

    final isFav = controller.isFavorite(track.id);
    final maxHeight = MediaQuery.of(context).size.height * 0.90;

    return Container(
      constraints: BoxConstraints(maxHeight: maxHeight),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xFF3A1658),
            Color(0xFF210C35),
            Color(0xFF140720),
          ],
        ),
        borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
        border: Border(top: BorderSide(color: AppColors.goldBright, width: 1.2)),
      ),
      child: SafeArea(
        top: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(22, 12, 22, 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Drag handle
              Container(
                width: 44,
                height: 4,
                decoration: BoxDecoration(
                  color: AppColors.goldSoft.withValues(alpha: 0.45),
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
              const SizedBox(height: 14),
              // Header
              Row(
                children: [
                  IconButton(
                    onPressed: () => Navigator.of(context).pop(),
                    icon: const Icon(Icons.keyboard_arrow_down, color: AppColors.cream, size: 28),
                    tooltip: 'Close player',
                  ),
                  Expanded(
                    child: Column(
                      children: [
                        Text(
                          controller.playbackStatusLabel.toUpperCase(),
                          style: const TextStyle(
                            color: AppColors.goldBright,
                            fontSize: 10.5,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 1.4,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          '${track.traditionName} • ${track.state}',
                          style: TextStyle(
                            color: AppColors.cream.withValues(alpha: 0.8),
                            fontSize: 12,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    onPressed: () => showPlaylistPickerSheet(context, track),
                    icon: const Icon(Icons.playlist_add, color: AppColors.cream),
                    tooltip: 'Add to playlist',
                  ),
                ],
              ),
              const SizedBox(height: 12),
              // View mode tabs (Artwork / Lyrics / Story)
              Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: AppColors.goldBright.withValues(alpha: 0.25)),
                ),
                child: Row(
                  children: [
                    _modeTab(0, 'Medallion'),
                    _modeTab(1, 'Lyrics'),
                    _modeTab(2, 'Story'),
                  ],
                ),
              ),
              const SizedBox(height: 22),
              // Dynamic center area
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 260),
                child: _buildCenterContent(track),
              ),
              const SizedBox(height: 22),
              // Track title & favorite
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          track.title,
                          style: const TextStyle(
                            fontFamily: 'serif',
                            fontSize: 22,
                            fontWeight: FontWeight.w700,
                            color: AppColors.cream,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '${track.artist}  •  ${track.language}',
                          style: TextStyle(
                            color: AppColors.goldSoft.withValues(alpha: 0.85),
                            fontSize: 13.5,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    onPressed: () => controller.toggleFavorite(track.id),
                    icon: Icon(
                      isFav ? Icons.favorite : Icons.favorite_border,
                      color: isFav ? AppColors.goldBright : AppColors.cream,
                      size: 28,
                    ),
                    tooltip: isFav ? 'Remove favorite' : 'Save favorite',
                  ),
                ],
              ),
              const SizedBox(height: 16),
              // Interactive waveform & seek bar
              WaveformBars(
                isPlaying: controller.isPlaying,
                progress: controller.playbackProgress,
                height: 36,
                barCount: 28,
              ),
              const SizedBox(height: 6),
              SliderTheme(
                data: SliderTheme.of(context).copyWith(
                  activeTrackColor: AppColors.goldBright,
                  inactiveTrackColor: AppColors.cream.withValues(alpha: 0.22),
                  thumbColor: AppColors.goldBright,
                  overlayColor: AppColors.goldBright.withValues(alpha: 0.2),
                  trackHeight: 3.5,
                ),
                child: Slider(
                  value: controller.playbackProgress,
                  onChanged: controller.seekToFraction,
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 6),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      controller.formattedElapsed,
                      style: TextStyle(color: AppColors.cream.withValues(alpha: 0.8), fontSize: 12),
                    ),
                    Text(
                      '${track.bpm} BPM • ${track.ragaOrScale}',
                      style: TextStyle(color: AppColors.goldBright.withValues(alpha: 0.88), fontSize: 11.5),
                    ),
                    Text(
                      controller.formattedTotalDuration,
                      style: TextStyle(color: AppColors.cream.withValues(alpha: 0.8), fontSize: 12),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              // Playback controls (Play / Pause / Resume + Stop + Prev / Next)
              if (controller.audioMessage != null) ...[
                Container(
                  width: double.infinity,
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    color: AppColors.terracotta.withValues(alpha: 0.22),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: AppColors.terracotta.withValues(alpha: 0.65)),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.info_outline_rounded, color: Color(0xFFFFC5A8), size: 16),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          controller.audioMessage!,
                          style: const TextStyle(color: Color(0xFFFFE4D6), fontSize: 11.5),
                        ),
                      ),
                      IconButton(
                        onPressed: controller.clearAudioMessage,
                        icon: const Icon(Icons.close_rounded, color: AppColors.cream, size: 16),
                        visualDensity: VisualDensity.compact,
                        tooltip: 'Dismiss message',
                      ),
                    ],
                  ),
                ),
              ],
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    onPressed: controller.toggleShuffle,
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(minWidth: 36, minHeight: 36),
                    icon: Icon(
                      Icons.shuffle,
                      size: 22,
                      color: controller.shuffle ? AppColors.goldBright : AppColors.cream.withValues(alpha: 0.65),
                    ),
                    tooltip: 'Shuffle',
                  ),
                  IconButton(
                    onPressed: controller.previousTrack,
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(minWidth: 38, minHeight: 38),
                    icon: const Icon(Icons.skip_previous_rounded, color: AppColors.cream, size: 30),
                    tooltip: 'Previous track',
                  ),
                  GestureDetector(
                    onTap: controller.togglePlayPause,
                    child: Semantics(
                      button: true,
                      label: controller.isPlaying
                          ? 'Pause'
                          : controller.isPaused
                              ? 'Resume'
                              : 'Play',
                      child: Container(
                        width: 60,
                        height: 60,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: AppColors.goldAccentGradient,
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.gold.withValues(alpha: 0.45),
                              blurRadius: 18,
                              offset: const Offset(0, 6),
                            ),
                          ],
                        ),
                        child: Icon(
                          controller.isPlaying ? Icons.pause_rounded : Icons.play_arrow_rounded,
                          color: AppColors.purpleDeep,
                          size: 34,
                        ),
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: controller.isStopped ? null : controller.stopPlayback,
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(minWidth: 38, minHeight: 38),
                    icon: Icon(
                      Icons.stop_circle_outlined,
                      color: controller.isStopped
                          ? AppColors.cream.withValues(alpha: 0.35)
                          : AppColors.cream,
                      size: 28,
                    ),
                    tooltip: 'Stop',
                  ),
                  IconButton(
                    onPressed: controller.nextTrack,
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(minWidth: 38, minHeight: 38),
                    icon: const Icon(Icons.skip_next_rounded, color: AppColors.cream, size: 30),
                    tooltip: 'Next track',
                  ),
                  IconButton(
                    onPressed: controller.cycleRepeatMode,
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(minWidth: 36, minHeight: 36),
                    icon: Icon(
                      controller.repeatMode == RepeatMode.one ? Icons.repeat_one : Icons.repeat,
                      size: 22,
                      color: controller.repeatMode == RepeatMode.off
                          ? AppColors.cream.withValues(alpha: 0.65)
                          : AppColors.goldBright,
                    ),
                    tooltip: 'Repeat mode',
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Text(
                '${track.state} • ${controller.playbackStatusLabel}',
                style: TextStyle(
                  color: AppColors.cream.withValues(alpha: 0.72),
                  fontSize: 11.5,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _modeTab(int index, String label) {
    final selected = _infoTab == index;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _infoTab = index),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(vertical: 8),
          decoration: BoxDecoration(
            color: selected ? AppColors.goldBright : Colors.transparent,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 12.5,
              fontWeight: FontWeight.w700,
              color: selected ? AppColors.purpleDeep : AppColors.cream.withValues(alpha: 0.8),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCenterContent(FolkTrack track) {
    if (_infoTab == 1) {
      return Container(
        key: const ValueKey('lyrics'),
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.06),
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: AppColors.goldBright.withValues(alpha: 0.3)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'ORIGINAL VERSE',
              style: TextStyle(
                color: AppColors.goldBright,
                fontSize: 10.5,
                fontWeight: FontWeight.w700,
                letterSpacing: 1.4,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              track.lyricsOriginal,
              style: const TextStyle(
                fontFamily: 'serif',
                fontSize: 18,
                fontStyle: FontStyle.italic,
                color: AppColors.cream,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 18),
            const Text(
              'ENGLISH TRANSLATION',
              style: TextStyle(
                color: AppColors.goldBright,
                fontSize: 10.5,
                fontWeight: FontWeight.w700,
                letterSpacing: 1.4,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              track.lyricsTranslation,
              style: TextStyle(
                fontSize: 14.5,
                color: AppColors.cream.withValues(alpha: 0.86),
                height: 1.55,
              ),
            ),
          ],
        ),
      );
    }

    if (_infoTab == 2) {
      return Container(
        key: const ValueKey('story'),
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.06),
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: AppColors.goldBright.withValues(alpha: 0.3)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'CULTURAL NOTE',
              style: TextStyle(
                color: AppColors.goldBright,
                fontSize: 10.5,
                fontWeight: FontWeight.w700,
                letterSpacing: 1.4,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              track.storyNote,
              style: const TextStyle(
                fontSize: 15,
                color: AppColors.cream,
                height: 1.55,
              ),
            ),
            const SizedBox(height: 16),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                _tag(track.region),
                _tag(track.mood),
                _tag(track.state),
              ],
            ),
          ],
        ),
      );
    }

    return Padding(
      key: const ValueKey('disc'),
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: RotationTransition(
        turns: _spinController,
        child: FolkArtDisc(
          icon: track.icon,
          primaryColor: track.accentColor,
          secondaryColor: AppColors.goldBright,
          size: 196,
          petals: 16,
        ),
      ),
    );
  }

  Widget _tag(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.goldBright.withValues(alpha: 0.16),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.goldBright.withValues(alpha: 0.45)),
      ),
      child: Text(
        text,
        style: const TextStyle(color: AppColors.goldSoft, fontSize: 12, fontWeight: FontWeight.w600),
      ),
    );
  }
}
