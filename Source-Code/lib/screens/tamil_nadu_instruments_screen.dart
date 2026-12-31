import 'package:material_ui/material_ui.dart';

import '../models/folk_models.dart';
import '../providers/melora_controller.dart';
import '../services/folk_catalog.dart';
import '../theme/app_colors.dart';
import '../widgets/folk_photo.dart';
import '../widgets/gold_divider.dart';
import '../widgets/now_playing_sheet.dart';
import '../widgets/waveform_bars.dart';
import 'instrument_detail_screen.dart';

/// Dedicated Tamil Nadu Instruments page featuring Parai, Thavil, Nadaswaram,
/// Urumi & Thappu — each with its own realistic photo and live playable instrument audio.
class TamilNaduInstrumentsScreen extends StatelessWidget {
  const TamilNaduInstrumentsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = MeloraScope.of(context);
    final instruments = FolkCatalog.tamilNaduInstruments;
    final allTracks = instruments
        .map((i) => FolkCatalog.trackById(i.trackId))
        .whereType<FolkTrack>()
        .toList();

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 248,
            pinned: true,
            backgroundColor: AppColors.purpleDeep,
            foregroundColor: AppColors.cream,
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                fit: StackFit.expand,
                children: [
                  const FolkPhoto(
                    assetPath: 'assets/images/tn_inst_thavil.jpg',
                    fallbackColor: AppColors.purpleRoyal,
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
                      padding: const EdgeInsets.fromLTRB(20, 46, 20, 20),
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
                            child: const Text(
                              'தமிழ்நாடு இசைக்கருவிகள் • LIVE AUDIO',
                              style: TextStyle(
                                color: AppColors.purpleDeep,
                                fontSize: 9.8,
                                fontWeight: FontWeight.w800,
                                letterSpacing: 1.0,
                              ),
                            ),
                          ),
                          const SizedBox(height: 10),
                          const Text(
                            'Tamil Nadu Instruments',
                            style: TextStyle(
                              fontFamily: 'serif',
                              fontSize: 27,
                              fontWeight: FontWeight.w700,
                              color: AppColors.cream,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Parai, Thavil, Nadaswaram, Urumi & Thappu — tap Play on any card to hear real solo instrument audio.',
                            style: TextStyle(
                              color: AppColors.cream.withValues(alpha: 0.88),
                              fontSize: 13,
                              height: 1.38,
                            ),
                          ),
                          const SizedBox(height: 12),
                          ElevatedButton.icon(
                            onPressed: () {
                              if (allTracks.isEmpty) return;
                              controller.playTrack(allTracks.first, queue: allTracks);
                              showNowPlayingSheet(context);
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.goldBright,
                              foregroundColor: AppColors.purpleDeep,
                              elevation: 0,
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                            ),
                            icon: const Icon(Icons.play_arrow_rounded, size: 20),
                            label: const Text(
                              'Play All 5 Instruments',
                              style: TextStyle(fontWeight: FontWeight.w700),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Quick horizontal jump strip
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(0, 16, 0, 8),
            sliver: SliverToBoxAdapter(
              child: SizedBox(
                height: 42,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  itemCount: instruments.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 8),
                  itemBuilder: (context, index) {
                    final inst = instruments[index];
                    final track = FolkCatalog.trackById(inst.trackId);
                    final isCurrent = controller.currentTrack?.id == inst.trackId;
                    return ActionChip(
                      avatar: Icon(
                        isCurrent && controller.isPlaying
                            ? Icons.graphic_eq_rounded
                            : Icons.volume_up_rounded,
                        size: 16,
                        color: AppColors.gold,
                      ),
                      label: Text(inst.name),
                      onPressed: track == null
                          ? null
                          : () {
                              if (isCurrent) {
                                controller.togglePlayPause();
                              } else {
                                controller.playTrack(track, queue: allTracks);
                              }
                            },
                    );
                  },
                ),
              ),
            ),
          ),

          // 5 Full Realistic Instrument Showcase Cards
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 96),
            sliver: SliverList.separated(
              itemCount: instruments.length,
              separatorBuilder: (_, __) => const SizedBox(height: 18),
              itemBuilder: (context, index) {
                final item = instruments[index];
                final track = FolkCatalog.trackById(item.trackId);
                return _InstrumentShowcaseCard(
                  item: item,
                  track: track,
                  queue: allTracks,
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _InstrumentShowcaseCard extends StatelessWidget {
  const _InstrumentShowcaseCard({
    required this.item,
    required this.track,
    required this.queue,
  });

  final TamilNaduInstrumentShowcase item;
  final FolkTrack? track;
  final List<FolkTrack> queue;

  void _openDetails(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => InstrumentDetailScreen(
          queue: queue,
          instrument: FolkInstrument(
            id: item.id,
            name: item.name,
            nativeName: item.tamilName,
            family: item.family,
            region: 'South',
            states: 'Tamil Nadu (${item.regions})',
            origin: item.regions,
            occasion: item.occasions,
            materials: item.materials,
            description: item.description,
            history:
                'Celebrated across ${item.regions} in Tamil Nadu, the ${item.name} anchors centuries-old Sangam-era and temple-courtyard musical lineages passed down by master artisans and performers.',
            playingTechnique: item.playingTechnique,
            culturalImportance:
                'Essential to ${item.occasions}. The ${item.name} unites communities across Tamil Nadu through unmistakable timbre, ritual significance, and living folk pride.',
            imagePath: item.imagePath,
            trackId: item.trackId,
            traditionIds: const ['karagattam'],
            pitchProfile: item.pitchProfile,
            resonanceProfile: item.resonanceProfile,
            tempoRole: item.tempoRole,
            portability: item.portability,
            accentColor: item.accentColor,
            icon: item.icon,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final controller = MeloraScope.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isCurrent = track != null && controller.currentTrack?.id == track!.id;
    final isPlaying = isCurrent && controller.isPlaying;

    return Card(
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24),
        side: BorderSide(
          color: isCurrent
              ? AppColors.goldBright
              : (isDark ? AppColors.goldHairlineDark : AppColors.creamOutline),
          width: isCurrent ? 2.0 : 1.0,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Realistic close-up instrument photograph
          GestureDetector(
            onTap: () => _openDetails(context),
            child: SizedBox(
            height: 222,
            width: double.infinity,
            child: Stack(
              fit: StackFit.expand,
              children: [
                FolkPhoto(
                  assetPath: item.imagePath,
                  fallbackColor: item.accentColor,
                  fallbackIcon: item.icon,
                ),
                Container(
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Color(0x18000000),
                        Color(0x401D092D),
                        Color(0xEE180627),
                      ],
                      stops: [0.0, 0.45, 1.0],
                    ),
                  ),
                ),
                Positioned(
                  left: 14,
                  top: 12,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppColors.purpleMidnight.withValues(alpha: 0.72),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: AppColors.goldBright.withValues(alpha: 0.75)),
                    ),
                    child: Text(
                      item.family.toUpperCase(),
                      style: const TextStyle(
                        color: AppColors.goldBright,
                        fontSize: 9.5,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 1.0,
                      ),
                    ),
                  ),
                ),
                Positioned(
                  right: 14,
                  top: 12,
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
                      GestureDetector(
                        onTap: () => _openDetails(context),
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: AppColors.purpleDeep.withValues(alpha: 0.78),
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(color: AppColors.goldBright.withValues(alpha: 0.8)),
                          ),
                          child: const Text(
                            'Details →',
                            style: TextStyle(
                              color: AppColors.goldBright,
                              fontSize: 10,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Positioned(
                  left: 16,
                  right: 16,
                  bottom: 14,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              item.tamilName,
                              style: const TextStyle(
                                color: AppColors.goldBright,
                                fontSize: 15,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            Text(
                              item.name,
                              style: const TextStyle(
                                fontFamily: 'serif',
                                fontSize: 25,
                                fontWeight: FontWeight.w700,
                                color: AppColors.cream,
                              ),
                            ),
                          ],
                        ),
                      ),
                      if (track != null)
                        GestureDetector(
                          onTap: () {
                            if (isCurrent) {
                              controller.togglePlayPause();
                            } else {
                              controller.playTrack(track!, queue: queue);
                            }
                          },
                          child: Container(
                            width: 54,
                            height: 54,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              gradient: AppColors.goldAccentGradient,
                              boxShadow: [
                                BoxShadow(
                                  color: AppColors.gold.withValues(alpha: 0.45),
                                  blurRadius: 14,
                                  offset: const Offset(0, 4),
                                ),
                              ],
                            ),
                            child: Icon(
                              isPlaying ? Icons.pause_rounded : Icons.play_arrow_rounded,
                              color: AppColors.purpleDeep,
                              size: 32,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          ),

          // Live inline audio waveform panel when active
          if (isCurrent && track != null)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 10),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF2D1147), Color(0xFF471C68)],
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.graphic_eq_rounded, color: AppColors.goldBright, size: 16),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          isPlaying ? 'Playing live ${item.name} audio' : 'Paused • ${item.name}',
                          style: const TextStyle(
                            color: AppColors.goldBright,
                            fontSize: 11.5,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      TextButton(
                        onPressed: () => showNowPlayingSheet(context),
                        style: TextButton.styleFrom(
                          foregroundColor: AppColors.cream,
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                          minimumSize: Size.zero,
                        ),
                        child: const Text(
                          'Full Player',
                          style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.w700),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  WaveformBars(
                    isPlaying: isPlaying,
                    progress: controller.playbackProgress,
                    height: 28,
                    barCount: 28,
                  ),
                  SliderTheme(
                    data: SliderTheme.of(context).copyWith(
                      activeTrackColor: AppColors.goldBright,
                      inactiveTrackColor: AppColors.cream.withValues(alpha: 0.22),
                      thumbColor: AppColors.goldBright,
                      trackHeight: 3,
                    ),
                    child: Slider(
                      value: controller.playbackProgress,
                      onChanged: controller.seekToFraction,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          controller.formattedElapsed,
                          style: const TextStyle(color: AppColors.cream, fontSize: 11),
                        ),
                        Text(
                          controller.formattedTotalDuration,
                          style: const TextStyle(color: AppColors.cream, fontSize: 11),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

          // Cultural Details & Acoustic Profile
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.regions,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: isDark ? AppColors.goldBright : AppColors.purpleRoyal,
                  ),
                ),
                const SizedBox(height: 8),
                Text(item.description, style: Theme.of(context).textTheme.bodyLarge),
                const GoldDivider(padding: EdgeInsets.symmetric(vertical: 14)),
                _kvRow(context, Icons.handyman_outlined, 'Materials', item.materials),
                const SizedBox(height: 10),
                _kvRow(context, Icons.touch_app_outlined, 'Technique', item.playingTechnique),
                const SizedBox(height: 10),
                _kvRow(context, Icons.calendar_today_outlined, 'Occasions', item.occasions),
                const SizedBox(height: 14),
                // Compact 2x2 Acoustic bars
                Row(
                  children: [
                    Expanded(child: _miniBar(context, 'Pitch Range', item.pitchProfile)),
                    const SizedBox(width: 14),
                    Expanded(child: _miniBar(context, 'Resonance', item.resonanceProfile)),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(child: _miniBar(context, 'Rhythmic Drive', item.tempoRole)),
                    const SizedBox(width: 14),
                    Expanded(child: _miniBar(context, 'Portability', item.portability)),
                  ],
                ),
                if (track != null) ...[
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: FilledButton.icon(
                          onPressed: () {
                            if (isCurrent) {
                              controller.togglePlayPause();
                            } else {
                              controller.playTrack(track!, queue: queue);
                            }
                          },
                          icon: Icon(
                            isPlaying ? Icons.pause_rounded : Icons.volume_up_rounded,
                            size: 19,
                          ),
                          label: Text(
                            isPlaying ? 'Pause ${item.name}' : 'Play Live ${item.name}',
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      OutlinedButton(
                        onPressed: () {
                          if (!isCurrent) {
                            controller.playTrack(track!, queue: queue);
                          }
                          showNowPlayingSheet(context);
                        },
                        child: const Text('Player'),
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _kvRow(BuildContext context, IconData icon, String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 16, color: AppColors.gold),
        const SizedBox(width: 8),
        Expanded(
          child: RichText(
            text: TextSpan(
              style: Theme.of(context).textTheme.bodyMedium,
              children: [
                TextSpan(
                  text: '$label: ',
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
                ),
                TextSpan(text: value),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _miniBar(BuildContext context, String label, double value) {
    final pct = (value * 100).round();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label, style: Theme.of(context).textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w600)),
            Text(
              '$pct%',
              style: const TextStyle(fontSize: 10.5, fontWeight: FontWeight.w700, color: AppColors.gold),
            ),
          ],
        ),
        const SizedBox(height: 4),
        ClipRRect(
          borderRadius: BorderRadius.circular(6),
          child: LinearProgressIndicator(
            value: value.clamp(0.0, 1.0),
            minHeight: 6,
            backgroundColor: Theme.of(context).colorScheme.surfaceContainerHighest,
            valueColor: const AlwaysStoppedAnimation<Color>(AppColors.gold),
          ),
        ),
      ],
    );
  }
}
