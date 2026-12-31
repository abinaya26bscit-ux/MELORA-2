import 'package:material_ui/material_ui.dart';

import '../models/folk_models.dart';
import '../providers/melora_controller.dart';
import '../services/folk_catalog.dart';
import '../theme/app_colors.dart';
import '../widgets/folk_photo.dart';
import '../widgets/now_playing_sheet.dart';
import '../widgets/waveform_bars.dart';
import 'instrument_detail_screen.dart';
import 'regional_folk_screen.dart';

/// Dedicated Instruments page for a regional Indian state, featuring individual
/// photos, origin, materials, history, 2×2 acoustic profile bars, and live
/// playable solo instrument WAV audio.
class RegionalInstrumentsScreen extends StatelessWidget {
  const RegionalInstrumentsScreen({
    super.key,
    required this.state,
  });

  final RegionalStateConfig state;

  @override
  Widget build(BuildContext context) {
    final controller = MeloraScope.of(context);
    final queue = <FolkTrack>[
      for (final inst in state.instruments)
        if (FolkCatalog.trackById(inst.trackId) != null) FolkCatalog.trackById(inst.trackId)!,
    ];

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 252,
            pinned: true,
            backgroundColor: AppColors.purpleDeep,
            foregroundColor: AppColors.cream,
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                fit: StackFit.expand,
                children: [
                  FolkPhoto(
                    assetPath: state.instrumentsHeroImage,
                    fallbackColor: state.accentColor,
                  ),
                  Container(
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Color(0x55240C38),
                          Color(0x90240C38),
                          Color(0xF21B082B),
                        ],
                        stops: [0.0, 0.48, 1.0],
                      ),
                    ),
                  ),
                  SafeArea(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(20, 44, 20, 20),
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
                              '${state.nativeBadge}  •  INSTRUMENTS',
                              style: const TextStyle(
                                color: AppColors.purpleDeep,
                                fontSize: 10,
                                fontWeight: FontWeight.w800,
                                letterSpacing: 1.0,
                              ),
                            ),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            '${state.name} Instruments',
                            style: const TextStyle(
                              fontFamily: 'serif',
                              fontSize: 27,
                              fontWeight: FontWeight.w700,
                              color: AppColors.cream,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            state.instrumentsSubtitle,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              color: AppColors.cream.withValues(alpha: 0.88),
                              fontSize: 13,
                              height: 1.36,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Wrap(
                            spacing: 10,
                            runSpacing: 8,
                            children: [
                              ElevatedButton.icon(
                                onPressed: () {
                                  if (queue.isEmpty) return;
                                  controller.playTrack(queue.first, queue: queue);
                                  showNowPlayingSheet(context);
                                },
                                icon: const Icon(Icons.play_arrow_rounded, size: 19),
                                label: const Text('Play All Solo Audio'),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: AppColors.goldBright,
                                  foregroundColor: AppColors.purpleDeep,
                                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
                                ),
                              ),
                              OutlinedButton.icon(
                                onPressed: () => Navigator.of(context).push(
                                  MaterialPageRoute<void>(
                                    builder: (_) => RegionalFolkScreen(state: state),
                                  ),
                                ),
                                icon: const Icon(Icons.library_music_outlined, size: 17),
                                label: const Text('Folk Music'),
                                style: OutlinedButton.styleFrom(
                                  foregroundColor: AppColors.cream,
                                  side: BorderSide(color: AppColors.cream.withValues(alpha: 0.65)),
                                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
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

          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 18, 20, 100),
            sliver: SliverList.separated(
              itemCount: state.instruments.length,
              separatorBuilder: (_, __) => const SizedBox(height: 16),
              itemBuilder: (context, index) {
                final inst = state.instruments[index];
                final track = FolkCatalog.trackById(inst.trackId);
                return _RegionalInstrumentCard(
                  state: state,
                  item: inst,
                  track: track,
                  queue: queue,
                  controller: controller,
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _RegionalInstrumentCard extends StatelessWidget {
  const _RegionalInstrumentCard({
    required this.state,
    required this.item,
    required this.track,
    required this.queue,
    required this.controller,
  });

  final RegionalStateConfig state;
  final RegionalHeritageItem item;
  final FolkTrack? track;
  final List<FolkTrack> queue;
  final MeloraController controller;

  void _openDetails(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => InstrumentDetailScreen(
          queue: queue,
          instrument: FolkInstrument(
            id: item.id,
            name: item.name,
            nativeName: item.nativeTitle,
            family: item.category,
            region: state.region,
            states: '${state.name} (${item.origin})',
            origin: item.origin,
            occasion: item.occasion,
            materials: item.materialsOrInstruments,
            description: item.description,
            history: item.history,
            playingTechnique: item.details,
            culturalImportance:
                '${item.occasion}. Anchored in the living heritage of ${state.name}, the ${item.name} connects communities with generations of ${state.region} Indian folk performance.',
            imagePath: item.imagePath,
            trackId: item.trackId,
            traditionIds: const [],
            pitchProfile: item.pitchProfile ?? 0.6,
            resonanceProfile: item.resonanceProfile ?? 0.7,
            tempoRole: item.tempoRole ?? 0.7,
            portability: item.portability ?? 0.7,
            accentColor: item.accentColor,
            icon: item.icon,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isCurrent = track != null && controller.currentTrack?.id == track!.id;
    final isPlaying = isCurrent && controller.isPlaying;
    final isPaused = isCurrent && controller.isPaused;
    final progress = isCurrent ? controller.playbackProgress : 0.0;

    return Card(
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(22),
        side: BorderSide(
          color: isCurrent ? AppColors.goldBright : item.accentColor.withValues(alpha: 0.28),
          width: isCurrent ? 1.6 : 1.0,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GestureDetector(
            onTap: () => _openDetails(context),
            child: SizedBox(
            height: 196,
            width: double.infinity,
            child: Stack(
              fit: StackFit.expand,
              children: [
                FolkPhoto(
                  assetPath: item.imagePath,
                  fallbackColor: item.accentColor,
                ),
                Container(
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [Color(0x18000000), Color(0xC21B082B)],
                    ),
                  ),
                ),
                Positioned(
                  top: 12,
                  left: 12,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: item.accentColor.withValues(alpha: 0.92),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      '${item.category} • ${item.era}',
                      style: const TextStyle(
                        color: AppColors.cream,
                        fontSize: 10.5,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
                Positioned(
                  bottom: 12,
                  left: 14,
                  right: 14,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.nativeTitle,
                        style: const TextStyle(
                          color: AppColors.goldBright,
                          fontSize: 13.5,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        item.name,
                        style: const TextStyle(
                          color: AppColors.cream,
                          fontFamily: 'serif',
                          fontSize: 23,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
                Positioned(
                  top: 12,
                  right: 12,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Material(
                        color: AppColors.purpleDeep.withValues(alpha: 0.78),
                        shape: const CircleBorder(),
                        child: InkWell(
                          customBorder: const CircleBorder(),
                          onTap: () => controller.toggleFavorite('inst_${item.id}'),
                          child: Padding(
                            padding: const EdgeInsets.all(6),
                            child: Icon(
                              controller.isFavorite('inst_${item.id}')
                                  ? Icons.favorite_rounded
                                  : Icons.favorite_border_rounded,
                              size: 16,
                              color: controller.isFavorite('inst_${item.id}')
                                  ? const Color(0xFFFF6B86)
                                  : AppColors.cream,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 6),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                        decoration: BoxDecoration(
                          color: AppColors.purpleDeep.withValues(alpha: 0.76),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: AppColors.goldBright.withValues(alpha: 0.85)),
                        ),
                        child: const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              'Details',
                              style: TextStyle(
                                color: AppColors.goldBright,
                                fontSize: 10.5,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            SizedBox(width: 3),
                            Icon(Icons.arrow_forward_rounded, size: 12, color: AppColors.goldBright),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.description,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(height: 1.44),
                ),
                const SizedBox(height: 10),
                _DetailLine(label: 'Origin', value: item.origin),
                _DetailLine(label: 'Materials', value: item.materialsOrInstruments),
                _DetailLine(label: 'Playing Style', value: item.details),
                _DetailLine(label: 'Occasion', value: item.occasion),
                const SizedBox(height: 6),
                Text(
                  item.history,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(height: 1.42),
                ),
                const SizedBox(height: 12),
                // 2x2 Acoustic Profile Bars
                Row(
                  children: [
                    Expanded(
                      child: _ProfileBar(
                        label: 'Pitch',
                        value: item.pitchProfile ?? 0.6,
                        color: item.accentColor,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _ProfileBar(
                        label: 'Resonance',
                        value: item.resonanceProfile ?? 0.7,
                        color: AppColors.gold,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                      child: _ProfileBar(
                        label: 'Tempo Role',
                        value: item.tempoRole ?? 0.7,
                        color: AppColors.purpleRoyal,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _ProfileBar(
                        label: 'Portability',
                        value: item.portability ?? 0.7,
                        color: AppColors.peacockTeal,
                      ),
                    ),
                  ],
                ),
                if (track != null) ...[
                  const SizedBox(height: 14),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppColors.purpleDeep.withValues(alpha: 0.06),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: AppColors.gold.withValues(alpha: 0.35)),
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
                                  controller.playTrack(track!, queue: queue);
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
                                    track!.title,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                                          fontWeight: FontWeight.w700,
                                        ),
                                  ),
                                  Text(
                                    '${track!.state} • ${isCurrent ? controller.playbackStatusLabel : '${track!.formattedDuration} • Live solo WAV'}',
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
                                activeColor: item.accentColor,
                                inactiveColor: item.accentColor.withValues(alpha: 0.28),
                                barCount: 5,
                                height: 20,
                              ),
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
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _DetailLine extends StatelessWidget {
  const _DetailLine({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 3),
      child: RichText(
        text: TextSpan(
          style: Theme.of(context).textTheme.bodySmall,
          children: [
            TextSpan(
              text: '$label: ',
              style: const TextStyle(fontWeight: FontWeight.w700),
            ),
            TextSpan(text: value),
          ],
        ),
      ),
    );
  }
}

class _ProfileBar extends StatelessWidget {
  const _ProfileBar({
    required this.label,
    required this.value,
    required this.color,
  });

  final String label;
  final double value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label, style: Theme.of(context).textTheme.labelSmall),
            Text(
              '${(value * 100).round()}%',
              style: Theme.of(context).textTheme.labelSmall?.copyWith(fontWeight: FontWeight.w700),
            ),
          ],
        ),
        const SizedBox(height: 3),
        ClipRRect(
          borderRadius: BorderRadius.circular(6),
          child: LinearProgressIndicator(
            value: value.clamp(0.0, 1.0),
            minHeight: 6,
            backgroundColor: color.withValues(alpha: 0.16),
            valueColor: AlwaysStoppedAnimation<Color>(color),
          ),
        ),
      ],
    );
  }
}
