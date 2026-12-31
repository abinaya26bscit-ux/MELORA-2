import 'package:material_ui/material_ui.dart';

import '../providers/melora_controller.dart';
import '../theme/app_colors.dart';
import 'folk_art_disc.dart';
import 'now_playing_sheet.dart';

/// Persistent floating mini-player anchored above the bottom navigation bar.
/// Displays song name, state, live status, and working Play/Pause/Resume, Stop,
/// and Next buttons with graceful missing-audio feedback.
class MiniPlayerBar extends StatelessWidget {
  const MiniPlayerBar({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = MeloraScope.of(context);
    final track = controller.currentTrack;
    if (track == null) return const SizedBox.shrink();

    final isUnavailable = controller.playbackStatus == PlaybackStatus.unavailable;
    final playTooltip = controller.isPlaying
        ? 'Pause'
        : controller.isPaused
            ? 'Resume'
            : 'Play';

    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 0, 12, 8),
      child: GestureDetector(
        onTap: () => showNowPlayingSheet(context),
        child: Container(
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF33144E), Color(0xFF4F2073)],
            ),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: isUnavailable
                  ? AppColors.terracotta.withValues(alpha: 0.85)
                  : AppColors.goldBright.withValues(alpha: 0.55),
              width: 1.1,
            ),
            boxShadow: [
              BoxShadow(
                color: AppColors.purpleMidnight.withValues(alpha: 0.35),
                blurRadius: 14,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          clipBehavior: Clip.antiAlias,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(10, 8, 4, 8),
                child: Row(
                  children: [
                    FolkArtDisc(
                      icon: track.icon,
                      primaryColor: track.accentColor,
                      size: 42,
                      petals: 8,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            track.title,
                            style: const TextStyle(
                              color: AppColors.cream,
                              fontWeight: FontWeight.w700,
                              fontSize: 13.5,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 2),
                          Text(
                            '${track.state} • ${controller.playbackStatusLabel}',
                            style: TextStyle(
                              color: isUnavailable
                                  ? const Color(0xFFFFC5A8)
                                  : AppColors.goldSoft.withValues(alpha: 0.88),
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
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
                        controller.isFavorite(track.id)
                            ? Icons.favorite_rounded
                            : Icons.favorite_border_rounded,
                        color: controller.isFavorite(track.id)
                            ? const Color(0xFFFF6B86)
                            : AppColors.cream.withValues(alpha: 0.82),
                        size: 20,
                      ),
                      tooltip: controller.isFavorite(track.id)
                          ? 'Remove from favorites'
                          : 'Save to favorites',
                      visualDensity: VisualDensity.compact,
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
                    ),
                    IconButton(
                      onPressed: controller.togglePlayPause,
                      icon: Icon(
                        controller.isPlaying
                            ? Icons.pause_circle_filled
                            : Icons.play_circle_filled,
                        color: AppColors.goldBright,
                        size: 32,
                      ),
                      tooltip: playTooltip,
                      visualDensity: VisualDensity.compact,
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(minWidth: 34, minHeight: 34),
                    ),
                    IconButton(
                      onPressed: controller.isStopped ? null : controller.stopPlayback,
                      icon: Icon(
                        Icons.stop_circle_outlined,
                        color: controller.isStopped
                            ? AppColors.cream.withValues(alpha: 0.35)
                            : AppColors.cream,
                        size: 23,
                      ),
                      tooltip: 'Stop',
                      visualDensity: VisualDensity.compact,
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
                    ),
                    IconButton(
                      onPressed: controller.nextTrack,
                      icon: const Icon(Icons.skip_next_rounded, color: AppColors.cream, size: 22),
                      tooltip: 'Next track',
                      visualDensity: VisualDensity.compact,
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(minWidth: 30, minHeight: 32),
                    ),
                  ],
                ),
              ),
              LinearProgressIndicator(
                value: controller.playbackProgress,
                minHeight: 2.5,
                backgroundColor: Colors.white.withValues(alpha: 0.12),
                valueColor: AlwaysStoppedAnimation<Color>(
                  isUnavailable ? AppColors.terracotta : AppColors.goldBright,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
