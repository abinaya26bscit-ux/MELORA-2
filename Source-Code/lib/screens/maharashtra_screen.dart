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

/// Dedicated Maharashtra Folk Music & Instruments section featuring Lavani,
/// Powada, Dholki, Lezim & Tutari with realistic photos & live audio playback.
class MaharashtraScreen extends StatefulWidget {
  const MaharashtraScreen({super.key});

  @override
  State<MaharashtraScreen> createState() => _MaharashtraScreenState();
}

class _MaharashtraScreenState extends State<MaharashtraScreen> {
  static const List<String> _filters = [
    'All',
    'Lavani',
    'Powada',
    'Dholki',
    'Lezim',
    'Tutari',
  ];

  String _selectedCategory = 'All';

  @override
  Widget build(BuildContext context) {
    final controller = MeloraScope.of(context);
    final items = _selectedCategory == 'All'
        ? FolkCatalog.maharashtraItems
        : FolkCatalog.maharashtraItems.where((e) => e.category == _selectedCategory).toList();
    final liveTracks = FolkCatalog.maharashtraLiveTracks;

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 262,
            pinned: true,
            backgroundColor: AppColors.purpleDeep,
            foregroundColor: AppColors.cream,
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                fit: StackFit.expand,
                children: [
                  const FolkPhoto(
                    assetPath: 'assets/images/mh_lavani.jpg',
                    fallbackColor: AppColors.rosePlum,
                  ),
                  Container(
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Color(0x55240C38),
                          Color(0x8E240C38),
                          Color(0xF21B082B),
                        ],
                        stops: [0.0, 0.46, 1.0],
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
                              'महाराष्ट्र  •  LIVE INSTRUMENT AUDIO',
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
                            'Maharashtra Heritage',
                            style: TextStyle(
                              fontFamily: 'serif',
                              fontSize: 27,
                              fontWeight: FontWeight.w700,
                              color: AppColors.cream,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Lavani, Powada, Dholki, Lezim & heroic Tutari brass calls with smooth live offline audio.',
                            style: TextStyle(
                              color: AppColors.cream.withValues(alpha: 0.88),
                              fontSize: 13,
                              height: 1.38,
                            ),
                          ),
                          const SizedBox(height: 12),
                          ElevatedButton.icon(
                            onPressed: () {
                              if (liveTracks.isEmpty) return;
                              final lavani = FolkCatalog.trackById('tr_mh_lavani') ?? liveTracks.first;
                              controller.playTrack(lavani, queue: liveTracks);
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
                              'Play Live Lavani',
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

          // Filter Chips
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(0, 16, 0, 8),
            sliver: SliverToBoxAdapter(
              child: SizedBox(
                height: 42,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  itemCount: _filters.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 8),
                  itemBuilder: (context, index) {
                    final cat = _filters[index];
                    return ChoiceChip(
                      label: Text(cat),
                      selected: _selectedCategory == cat,
                      showCheckmark: false,
                      onSelected: (_) => setState(() => _selectedCategory = cat),
                    );
                  },
                ),
              ),
            ),
          ),

          // Showcase Cards
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
            sliver: SliverList.separated(
              itemCount: items.length,
              separatorBuilder: (_, __) => const SizedBox(height: 18),
              itemBuilder: (context, index) {
                final item = items[index];
                final track = FolkCatalog.trackById(item.trackId);
                return _MaharashtraShowcaseCard(
                  item: item,
                  track: track,
                  queue: liveTracks,
                );
              },
            ),
          ),

          // Heritage Timeline
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 96),
            sliver: SliverToBoxAdapter(
              child: Card(
                color: Theme.of(context).brightness == Brightness.dark
                    ? null
                    : AppColors.creamParchment,
                child: Padding(
                  padding: const EdgeInsets.all(18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Icon(Icons.history_edu_rounded, color: AppColors.gold, size: 22),
                          const SizedBox(width: 8),
                          Text(
                            'Maharashtra Folk Heritage Timeline',
                            style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),
                      _timelineRow(context, '17th Century', 'Powada & Tutari', 'Heroic ballads and brass horn calls echo across Sahyadri hill forts.'),
                      _timelineRow(context, '18th Century', 'Lavani & Dholki', 'Peshwa-era poets elevate Lavani & Tamasha into vibrant stage arts.'),
                      _timelineRow(context, '19th – 20th Century', 'Lezim & Ganeshotsav', 'Akhada rhythms transform into joyous public festival parades.'),
                      _timelineRow(context, 'Today', 'Deccan Revival', 'Lavani, Powada & Dholki command theatres and global festivals.'),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _timelineRow(BuildContext context, String era, String title, String detail) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: const EdgeInsets.only(top: 5),
            width: 10,
            height: 10,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              gradient: AppColors.goldAccentGradient,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  era.toUpperCase(),
                  style: const TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1.0,
                    color: AppColors.gold,
                  ),
                ),
                const SizedBox(height: 1),
                Text(
                  title,
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 2),
                Text(detail, style: Theme.of(context).textTheme.bodySmall),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _MaharashtraShowcaseCard extends StatelessWidget {
  const _MaharashtraShowcaseCard({
    required this.item,
    required this.track,
    required this.queue,
  });

  final MaharashtraShowcaseItem item;
  final FolkTrack? track;
  final List<FolkTrack> queue;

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
          SizedBox(
            height: 215,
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
                      '${item.isInstrument ? 'INSTRUMENT' : 'FOLK ART'} • ${item.era.toUpperCase()}',
                      style: const TextStyle(
                        color: AppColors.goldBright,
                        fontSize: 9.2,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.9,
                      ),
                    ),
                  ),
                ),
                if (item.isInstrument)
                  Positioned(
                    right: 14,
                    top: 12,
                    child: GestureDetector(
                      onTap: () => Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => InstrumentDetailScreen(
                            queue: queue,
                            instrument: FolkInstrument(
                              id: item.id,
                              name: item.name,
                              nativeName: item.marathiTitle,
                              family: item.category,
                              region: 'West',
                              states: 'Maharashtra (${item.origin})',
                              origin: item.origin,
                              occasion: item.occasion,
                              materials: item.materialsOrInstruments,
                              description: item.description,
                              history: item.history,
                              playingTechnique: item.details,
                              culturalImportance:
                                  '${item.occasion}. A proud symbol of Maharashtra’s Lavani, Powada, and festive procession heritage.',
                              imagePath: item.imagePath,
                              trackId: item.trackId,
                              traditionIds: const ['lavani'],
                              pitchProfile: item.pitchProfile ?? 0.6,
                              resonanceProfile: item.resonanceProfile ?? 0.7,
                              tempoRole: item.tempoRole ?? 0.7,
                              portability: item.portability ?? 0.7,
                              accentColor: item.accentColor,
                              icon: item.icon,
                            ),
                          ),
                        ),
                      ),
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
                              item.marathiTitle,
                              style: const TextStyle(
                                color: AppColors.goldBright,
                                fontSize: 14.5,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            Text(
                              item.name,
                              style: const TextStyle(
                                fontFamily: 'serif',
                                fontSize: 23,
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
                            width: 52,
                            height: 52,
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
                              size: 30,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),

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
                        Text(controller.formattedElapsed, style: const TextStyle(color: AppColors.cream, fontSize: 11)),
                        Text(controller.formattedTotalDuration, style: const TextStyle(color: AppColors.cream, fontSize: 11)),
                      ],
                    ),
                  ),
                ],
              ),
            ),

          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.origin,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: isDark ? AppColors.goldBright : AppColors.purpleRoyal,
                  ),
                ),
                const SizedBox(height: 8),
                Text(item.description, style: Theme.of(context).textTheme.bodyLarge),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.all(13),
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.surfaceContainerHighest.withValues(alpha: 0.65),
                    borderRadius: BorderRadius.circular(16),
                    border: const Border(left: BorderSide(color: AppColors.gold, width: 3)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'HISTORY & ROOTS',
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 1.2,
                          color: AppColors.gold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(item.history, style: Theme.of(context).textTheme.bodyMedium),
                    ],
                  ),
                ),
                const GoldDivider(padding: EdgeInsets.symmetric(vertical: 14)),
                _kvRow(
                  context,
                  item.isInstrument ? Icons.touch_app_outlined : Icons.music_note_outlined,
                  item.isInstrument ? 'Technique' : 'Style',
                  item.details,
                ),
                const SizedBox(height: 9),
                _kvRow(
                  context,
                  Icons.handyman_outlined,
                  item.isInstrument ? 'Materials' : 'Instruments',
                  item.materialsOrInstruments,
                ),
                const SizedBox(height: 9),
                _kvRow(context, Icons.celebration_outlined, 'Occasions', item.occasion),
                if (item.isInstrument && item.pitchProfile != null) ...[
                  const SizedBox(height: 14),
                  Row(
                    children: [
                      Expanded(child: _miniBar(context, 'Pitch Range', item.pitchProfile!)),
                      const SizedBox(width: 14),
                      Expanded(child: _miniBar(context, 'Resonance', item.resonanceProfile ?? 0.8)),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(child: _miniBar(context, 'Rhythmic Drive', item.tempoRole ?? 0.8)),
                      const SizedBox(width: 14),
                      Expanded(child: _miniBar(context, 'Portability', item.portability ?? 0.7)),
                    ],
                  ),
                ],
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
                          label: Text(isPlaying ? 'Pause ${item.name}' : 'Play Live ${item.name}'),
                        ),
                      ),
                      const SizedBox(width: 10),
                      OutlinedButton(
                        onPressed: () {
                          if (!isCurrent) controller.playTrack(track!, queue: queue);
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
