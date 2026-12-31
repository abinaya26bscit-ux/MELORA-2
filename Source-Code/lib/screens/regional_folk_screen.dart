import 'package:material_ui/material_ui.dart';

import '../models/folk_models.dart';
import '../providers/melora_controller.dart';
import '../services/folk_catalog.dart';
import '../theme/app_colors.dart';
import '../widgets/folk_photo.dart';
import '../widgets/gold_divider.dart';
import '../widgets/now_playing_sheet.dart';
import '../widgets/waveform_bars.dart';
import 'regional_instruments_screen.dart';

/// Dedicated Folk Music & Heritage screen for a regional Indian state,
/// featuring cultural context, category filters, timeline, inline waveform
/// audio playback, and direct navigation to the state's Instruments screen.
class RegionalFolkScreen extends StatefulWidget {
  const RegionalFolkScreen({
    super.key,
    required this.state,
  });

  final RegionalStateConfig state;

  @override
  State<RegionalFolkScreen> createState() => _RegionalFolkScreenState();
}

class _RegionalFolkScreenState extends State<RegionalFolkScreen> {
  String _selectedCategory = 'All';

  @override
  Widget build(BuildContext context) {
    final state = widget.state;
    final controller = MeloraScope.of(context);
    final categories = <String>{
      'All',
      ...state.folkForms.map((e) => e.category),
    }.toList();
    final items = _selectedCategory == 'All'
        ? state.folkForms
        : state.folkForms.where((e) => e.category == _selectedCategory).toList();
    final queue = <FolkTrack>[
      for (final f in state.folkForms)
        if (FolkCatalog.trackById(f.trackId) != null) FolkCatalog.trackById(f.trackId)!,
      for (final i in state.instruments)
        if (FolkCatalog.trackById(i.trackId) != null) FolkCatalog.trackById(i.trackId)!,
    ];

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
                  FolkPhoto(
                    assetPath: state.folkHeroImage,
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
                              '${state.nativeBadge}  •  FOLK MUSIC',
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
                            '${state.name} Folk Music',
                            style: const TextStyle(
                              fontFamily: 'serif',
                              fontSize: 27,
                              fontWeight: FontWeight.w700,
                              color: AppColors.cream,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            state.folkSubtitle,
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
                                  final first =
                                      FolkCatalog.trackById(state.primaryEnsembleTrackId) ??
                                          queue.first;
                                  controller.playTrack(first, queue: queue);
                                  showNowPlayingSheet(context);
                                },
                                icon: const Icon(Icons.play_arrow_rounded, size: 19),
                                label: const Text('Play Folk Audio'),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: AppColors.goldBright,
                                  foregroundColor: AppColors.purpleDeep,
                                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
                                ),
                              ),
                              OutlinedButton.icon(
                                onPressed: () => Navigator.of(context).push(
                                  MaterialPageRoute<void>(
                                    builder: (_) => RegionalInstrumentsScreen(state: state),
                                  ),
                                ),
                                icon: const Icon(Icons.music_note_rounded, size: 17),
                                label: const Text('Instruments'),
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

          // Cultural Heritage Overview Card
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 18, 20, 0),
            sliver: SliverToBoxAdapter(
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.surface,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: state.accentColor.withValues(alpha: 0.35)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.auto_awesome_rounded, color: state.accentColor, size: 18),
                        const SizedBox(width: 8),
                        Text(
                          '${state.name} Culture & Heritage',
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      state.culturalSummary,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(height: 1.48),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'Region: ${state.region} India  •  Signature: ${state.signatureForms}',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: state.accentColor,
                            fontWeight: FontWeight.w600,
                          ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Filter Chips
          SliverToBoxAdapter(
            child: SizedBox(
              height: 52,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
                itemCount: categories.length,
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemBuilder: (context, idx) {
                  final cat = categories[idx];
                  final selected = cat == _selectedCategory;
                  return ChoiceChip(
                    label: Text(cat),
                    selected: selected,
                    onSelected: (_) => setState(() => _selectedCategory = cat),
                  );
                },
              ),
            ),
          ),

          // Folk Music Cards
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
            sliver: SliverList.separated(
              itemCount: items.length,
              separatorBuilder: (_, __) => const SizedBox(height: 16),
              itemBuilder: (context, index) {
                final item = items[index];
                final track = FolkCatalog.trackById(item.trackId);
                return _RegionalFolkCard(
                  item: item,
                  track: track,
                  queue: queue,
                  controller: controller,
                );
              },
            ),
          ),

          // Link to separate Instruments Section
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
            sliver: SliverToBoxAdapter(
              child: InkWell(
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => RegionalInstrumentsScreen(state: state),
                  ),
                ),
                borderRadius: BorderRadius.circular(20),
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        AppColors.purpleRoyal,
                        state.accentColor,
                      ],
                    ),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: AppColors.goldBright, width: 1.2),
                  ),
                  child: Row(
                    children: [
                      const CircleAvatar(
                        backgroundColor: AppColors.goldBright,
                        foregroundColor: AppColors.purpleDeep,
                        child: Icon(Icons.queue_music_rounded),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Explore ${state.name} Instruments',
                              style: const TextStyle(
                                color: AppColors.cream,
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              state.instruments.map((e) => e.name).join(' • '),
                              style: TextStyle(
                                color: AppColors.cream.withValues(alpha: 0.86),
                                fontSize: 12.5,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Icon(Icons.arrow_forward_rounded, color: AppColors.goldBright),
                    ],
                  ),
                ),
              ),
            ),
          ),

          // Heritage Timeline
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 100),
            sliver: SliverToBoxAdapter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const GoldDivider(),
                  const SizedBox(height: 16),
                  Text(
                    'Heritage Timeline',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 12),
                  for (final m in state.timeline)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            width: 10,
                            height: 10,
                            margin: const EdgeInsets.only(top: 5),
                            decoration: BoxDecoration(
                              color: AppColors.goldBright,
                              shape: BoxShape.circle,
                              border: Border.all(color: AppColors.purpleRoyal, width: 1.5),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  '${m.era} — ${m.title}',
                                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                                        fontWeight: FontWeight.w700,
                                      ),
                                ),
                                const SizedBox(height: 3),
                                Text(
                                  m.detail,
                                  style: Theme.of(context).textTheme.bodySmall?.copyWith(height: 1.4),
                                ),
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
        ],
      ),
    );
  }
}

class _RegionalFolkCard extends StatelessWidget {
  const _RegionalFolkCard({
    required this.item,
    required this.track,
    required this.queue,
    required this.controller,
  });

  final RegionalHeritageItem item;
  final FolkTrack? track;
  final List<FolkTrack> queue;
  final MeloraController controller;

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
          color: isCurrent ? AppColors.goldBright : item.accentColor.withValues(alpha: 0.25),
          width: isCurrent ? 1.6 : 1.0,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 192,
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
                      colors: [Color(0x18000000), Color(0xBB1E0A2E)],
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
                      item.category,
                      style: const TextStyle(
                        color: AppColors.cream,
                        fontSize: 11,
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
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        item.name,
                        style: const TextStyle(
                          color: AppColors.cream,
                          fontFamily: 'serif',
                          fontSize: 22,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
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
                  item.description,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(height: 1.44),
                ),
                const SizedBox(height: 10),
                _MetaRow(label: 'Origin', value: item.origin),
                _MetaRow(label: 'Era', value: item.era),
                _MetaRow(label: 'Instruments', value: item.materialsOrInstruments),
                _MetaRow(label: 'Occasion', value: item.occasion),
                const SizedBox(height: 8),
                Text(
                  item.history,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(height: 1.42),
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
                                    '${track!.state} • ${isCurrent ? controller.playbackStatusLabel : '${track!.formattedDuration} • Offline WAV'}',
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
                            IconButton(
                              onPressed: () => controller.toggleFavorite(track!.id),
                              icon: Icon(
                                controller.isFavorite(track!.id)
                                    ? Icons.favorite_rounded
                                    : Icons.favorite_border_rounded,
                                color: controller.isFavorite(track!.id)
                                    ? const Color(0xFFD93855)
                                    : AppColors.purpleRoyal.withValues(alpha: 0.72),
                                size: 21,
                              ),
                              tooltip: controller.isFavorite(track!.id)
                                  ? 'Remove song from favorites'
                                  : 'Save song to favorites',
                              visualDensity: VisualDensity.compact,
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

class _MetaRow extends StatelessWidget {
  const _MetaRow({required this.label, required this.value});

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
