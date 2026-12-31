import 'package:material_ui/material_ui.dart';

import '../models/folk_models.dart';
import '../providers/melora_controller.dart';
import '../services/folk_catalog.dart';
import '../theme/app_colors.dart';
import '../widgets/folk_art_disc.dart';
import '../widgets/folk_cards.dart';
import '../widgets/folk_photo.dart';
import '../widgets/gold_divider.dart';
import '../widgets/now_playing_sheet.dart';
import '../widgets/section_header.dart';
import '../widgets/waveform_bars.dart';
import 'tradition_detail_screen.dart';

/// Rich Instrument Details screen displaying a large realistic hero photo
/// (tap to zoom fullscreen), name, state, live playable audio (when available),
/// history, materials, playing method, cultural importance, acoustic profile,
/// and related folk traditions.
class InstrumentDetailScreen extends StatelessWidget {
  const InstrumentDetailScreen({
    super.key,
    required this.instrument,
    this.queue = const [],
  });

  final FolkInstrument instrument;
  final List<FolkTrack> queue;

  void _openFullscreenPhoto(BuildContext context) {
    final path = instrument.imagePath;
    if (path == null || path.isEmpty) return;
    showDialog<void>(
      context: context,
      barrierColor: Colors.black.withValues(alpha: 0.92),
      builder: (dialogContext) => Dialog(
        backgroundColor: Colors.transparent,
        insetPadding: const EdgeInsets.all(12),
        child: Stack(
          children: [
            Center(
              child: InteractiveViewer(
                minScale: 0.8,
                maxScale: 3.5,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(18),
                  child: FolkPhoto(
                    assetPath: path,
                    fallbackColor: instrument.accentColor,
                    fit: BoxFit.contain,
                  ),
                ),
              ),
            ),
            Positioned(
              top: 8,
              right: 8,
              child: IconButton.filled(
                onPressed: () => Navigator.of(dialogContext).pop(),
                style: IconButton.styleFrom(
                  backgroundColor: Colors.black.withValues(alpha: 0.65),
                  foregroundColor: AppColors.cream,
                ),
                icon: const Icon(Icons.close_rounded),
                tooltip: 'Close photo',
              ),
            ),
            Positioned(
              bottom: 14,
              left: 16,
              right: 16,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.62),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      instrument.name,
                      style: const TextStyle(
                        color: AppColors.cream,
                        fontFamily: 'serif',
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      instrument.states,
                      style: const TextStyle(
                        color: AppColors.goldBright,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final controller = MeloraScope.of(context);
    final isFav = controller.isFavorite('inst_${instrument.id}');
    final traditions = FolkCatalog.traditionsForInstrument(instrument);
    final track = instrument.trackId != null ? FolkCatalog.trackById(instrument.trackId!) : null;
    final playQueue = queue.isNotEmpty
        ? queue
        : (track != null ? <FolkTrack>[track] : const <FolkTrack>[]);
    final isCurrent = track != null && controller.currentTrack?.id == track.id;
    final isPlaying = isCurrent && controller.isPlaying;
    final isPaused = isCurrent && controller.isPaused;
    final progress = isCurrent ? controller.playbackProgress : 0.0;

    final historyText = instrument.history ??
        'Rooted in the regional traditions of ${instrument.states}, the ${instrument.name} has been handcrafted and passed across generations of folk musicians as a cornerstone of seasonal gatherings and storytelling.';
    final culturalText = instrument.culturalImportance ??
        'Across ${instrument.states}, the ${instrument.name} preserves living oral history, unites communities during festivals and rituals, and represents the distinctive musical identity of ${instrument.region} India.';

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 306,
            pinned: true,
            backgroundColor: AppColors.purpleDeep,
            foregroundColor: AppColors.cream,
            actions: [
              if (instrument.imagePath != null)
                IconButton(
                  onPressed: () => _openFullscreenPhoto(context),
                  icon: const Icon(Icons.zoom_out_map_rounded),
                  tooltip: 'View full photo',
                ),
              IconButton(
                onPressed: () => controller.toggleFavorite('inst_${instrument.id}'),
                icon: Icon(
                  isFav ? Icons.favorite_rounded : Icons.favorite_border_rounded,
                  color: isFav ? const Color(0xFFFF6B86) : AppColors.cream,
                ),
                tooltip: isFav ? 'Remove from favorites' : 'Save to favorites',
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: GestureDetector(
                onTap: instrument.imagePath != null ? () => _openFullscreenPhoto(context) : null,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    if (instrument.imagePath != null)
                      FolkPhoto(
                        assetPath: instrument.imagePath!,
                        fallbackColor: instrument.accentColor,
                      )
                    else
                      Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [instrument.accentColor, AppColors.purpleDeep],
                          ),
                        ),
                        child: Center(
                          child: FolkArtDisc(
                            icon: instrument.icon,
                            primaryColor: instrument.accentColor,
                            size: 120,
                            petals: 14,
                          ),
                        ),
                      ),
                    Container(
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Color(0x441B082B),
                            Color(0x661B082B),
                            Color(0xF01B082B),
                          ],
                          stops: [0.0, 0.45, 1.0],
                        ),
                      ),
                    ),
                    SafeArea(
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(20, 54, 20, 20),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.end,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                              decoration: BoxDecoration(
                                color: AppColors.goldBright,
                                borderRadius: BorderRadius.circular(14),
                              ),
                              child: Text(
                                '${instrument.region.toUpperCase()} INDIA  •  ${instrument.family.toUpperCase()}',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  color: AppColors.purpleDeep,
                                  fontSize: 9.8,
                                  fontWeight: FontWeight.w800,
                                  letterSpacing: 0.9,
                                ),
                              ),
                            ),
                            if (instrument.nativeName != null &&
                                instrument.nativeName!.isNotEmpty) ...[
                              const SizedBox(height: 8),
                              Text(
                                instrument.nativeName!,
                                style: const TextStyle(
                                  color: AppColors.goldSoft,
                                  fontSize: 15,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ] else
                              const SizedBox(height: 8),
                            Text(
                              instrument.name,
                              style: const TextStyle(
                                fontFamily: 'serif',
                                fontSize: 30,
                                fontWeight: FontWeight.w700,
                                color: AppColors.cream,
                              ),
                            ),
                            const SizedBox(height: 5),
                            Row(
                              children: [
                                const Icon(
                                  Icons.location_on_outlined,
                                  size: 15,
                                  color: AppColors.goldBright,
                                ),
                                const SizedBox(width: 5),
                                Expanded(
                                  child: Text(
                                    instrument.states,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      color: AppColors.cream.withValues(alpha: 0.92),
                                      fontSize: 13.5,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 18, 20, 44),
            sliver: SliverList.list(
              children: [
                // Quick State / Origin / Occasion summary badges
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    _InfoPill(
                      icon: Icons.map_outlined,
                      label: instrument.states,
                      color: instrument.accentColor,
                    ),
                    _InfoPill(
                      icon: Icons.category_outlined,
                      label: instrument.family,
                      color: AppColors.purpleRoyal,
                    ),
                    if (instrument.occasion != null && instrument.occasion!.isNotEmpty)
                      _InfoPill(
                        icon: Icons.event_outlined,
                        label: instrument.occasion!,
                        color: AppColors.gold,
                      ),
                  ],
                ),
                const SizedBox(height: 16),

                // Live Audio Preview Card (when WAV track exists)
                if (track != null) ...[
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: instrument.accentColor.withValues(alpha: 0.09),
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(
                        color: isCurrent ? AppColors.goldBright : AppColors.gold.withValues(alpha: 0.45),
                        width: isCurrent ? 1.6 : 1.0,
                      ),
                    ),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            IconButton.filled(
                              onPressed: () {
                                if (isCurrent) {
                                  controller.togglePlayPause();
                                } else {
                                  controller.playTrack(track, queue: playQueue);
                                }
                              },
                              tooltip: isPlaying
                                  ? 'Pause'
                                  : isPaused
                                      ? 'Resume'
                                      : 'Play',
                              style: IconButton.styleFrom(
                                backgroundColor: AppColors.purpleRoyal,
                                foregroundColor: AppColors.goldBright,
                              ),
                              icon: Icon(
                                isPlaying ? Icons.pause_rounded : Icons.play_arrow_rounded,
                              ),
                            ),
                            if (isCurrent)
                              IconButton(
                                onPressed: controller.isStopped ? null : controller.stopPlayback,
                                tooltip: 'Stop',
                                icon: Icon(
                                  Icons.stop_circle_outlined,
                                  color: controller.isStopped
                                      ? AppColors.purpleRoyal.withValues(alpha: 0.35)
                                      : AppColors.purpleRoyal,
                                ),
                                visualDensity: VisualDensity.compact,
                              ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    track.title,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                                          fontWeight: FontWeight.w700,
                                        ),
                                  ),
                                  Text(
                                    '${track.state} • ${isCurrent ? controller.playbackStatusLabel : '${track.formattedDuration} • Live WAV'}',
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: Theme.of(context).textTheme.bodySmall,
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 6),
                            SizedBox(
                              width: 28,
                              child: WaveformBars(
                                isPlaying: isPlaying,
                                progress: progress,
                                activeColor: instrument.accentColor,
                                inactiveColor: instrument.accentColor.withValues(alpha: 0.28),
                                barCount: 5,
                                height: 22,
                              ),
                            ),
                            IconButton(
                              onPressed: () {
                                if (!isCurrent) {
                                  controller.playTrack(track, queue: playQueue);
                                }
                                showNowPlayingSheet(context);
                              },
                              icon: const Icon(Icons.open_in_full_rounded, size: 18),
                              tooltip: 'Open full player',
                            ),
                          ],
                        ),
                        if (isCurrent) ...[
                          Slider(
                            value: progress,
                            onChanged: controller.seekToFraction,
                            activeColor: AppColors.purpleRoyal,
                            inactiveColor: AppColors.gold.withValues(alpha: 0.35),
                          ),
                          if (controller.audioMessage != null)
                            Padding(
                              padding: const EdgeInsets.only(bottom: 4),
                              child: Text(
                                controller.audioMessage!,
                                style: const TextStyle(
                                  color: AppColors.terracotta,
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                        ],
                      ],
                    ),
                  ),
                  const SizedBox(height: 18),
                ],

                // Description
                Text(
                  instrument.description,
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(height: 1.52),
                ),
                const GoldDivider(),

                // History
                _detailCard(
                  context,
                  'HISTORY & ORIGIN',
                  instrument.origin != null && instrument.origin!.isNotEmpty
                      ? 'Origin: ${instrument.origin}\n\n$historyText'
                      : historyText,
                  Icons.history_edu_outlined,
                ),
                const SizedBox(height: 12),

                // Materials
                _detailCard(
                  context,
                  'MATERIALS & CRAFT',
                  instrument.materials,
                  Icons.handyman_outlined,
                ),
                const SizedBox(height: 12),

                // Playing Method
                _detailCard(
                  context,
                  'PLAYING METHOD',
                  instrument.playingTechnique,
                  Icons.touch_app_outlined,
                ),
                const SizedBox(height: 12),

                // Cultural Importance
                _detailCard(
                  context,
                  'CULTURAL IMPORTANCE',
                  culturalText,
                  Icons.auto_awesome_outlined,
                ),
                const SizedBox(height: 22),

                // Acoustic Profile Bars
                Text(
                  'Acoustic Profile',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 10),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: [
                        _profileBar(context, 'Pitch Range', instrument.pitchProfile),
                        const SizedBox(height: 12),
                        _profileBar(context, 'Resonance', instrument.resonanceProfile),
                        const SizedBox(height: 12),
                        _profileBar(context, 'Rhythmic Drive', instrument.tempoRole),
                        const SizedBox(height: 12),
                        _profileBar(context, 'Portability', instrument.portability),
                      ],
                    ),
                  ),
                ),

                if (traditions.isNotEmpty) ...[
                  const SizedBox(height: 24),
                  const SectionHeader(title: 'Heard In'),
                  const SizedBox(height: 12),
                  ...traditions.map(
                    (t) => Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: TraditionListCard(
                        tradition: t,
                        onTap: () => Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (_) => TraditionDetailScreen(tradition: t),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _profileBar(BuildContext context, String label, double value) {
    final percent = (value * 100).round();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label, style: Theme.of(context).textTheme.titleSmall),
            Text(
              '$percent%',
              style: const TextStyle(color: AppColors.gold, fontWeight: FontWeight.w700, fontSize: 12.5),
            ),
          ],
        ),
        const SizedBox(height: 6),
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: LinearProgressIndicator(
            value: value.clamp(0.0, 1.0),
            minHeight: 8,
            backgroundColor: Theme.of(context).colorScheme.surfaceContainerHighest,
            valueColor: const AlwaysStoppedAnimation<Color>(AppColors.gold),
          ),
        ),
      ],
    );
  }

  Widget _detailCard(BuildContext context, String label, String body, IconData icon) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, size: 17, color: AppColors.gold),
                const SizedBox(width: 7),
                Text(
                  label,
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        fontWeight: FontWeight.w800,
                        letterSpacing: 0.9,
                      ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              body,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(height: 1.48),
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoPill extends StatelessWidget {
  const _InfoPill({
    required this.icon,
    required this.label,
    required this.color,
  });

  final IconData icon;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: color.withValues(alpha: 0.35)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: color),
          const SizedBox(width: 5),
          Flexible(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
            ),
          ),
        ],
      ),
    );
  }
}
