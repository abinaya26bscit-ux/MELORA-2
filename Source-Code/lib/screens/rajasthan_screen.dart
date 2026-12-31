import 'package:material_ui/material_ui.dart';

import '../models/folk_models.dart';
import '../providers/melora_controller.dart';
import '../services/folk_catalog.dart';
import '../theme/app_colors.dart';
import '../widgets/folk_cards.dart';
import '../widgets/folk_photo.dart';
import '../widgets/gold_divider.dart';
import '../widgets/now_playing_sheet.dart';
import '../widgets/section_header.dart';
import 'rajasthan_instruments_screen.dart';

/// Dedicated Rajasthan Folk Music & Culture section featuring Ghoomar, Kalbelia,
/// and Manganiyar music with traditional details, attire, history & live audio.
class RajasthanScreen extends StatefulWidget {
  const RajasthanScreen({super.key});

  @override
  State<RajasthanScreen> createState() => _RajasthanScreenState();
}

class _RajasthanScreenState extends State<RajasthanScreen> {
  static const List<String> _filters = ['All', 'Ghoomar', 'Kalbelia', 'Manganiyar'];
  String _selectedCategory = 'All';

  @override
  Widget build(BuildContext context) {
    final controller = MeloraScope.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final liveTracks = FolkCatalog.rajasthanLiveTracks;

    final visibleForms = _selectedCategory == 'All'
        ? FolkCatalog.rajasthanForms
        : FolkCatalog.rajasthanForms
            .where((f) => f.category == _selectedCategory)
            .toList();

    final visibleTracks = visibleForms
        .expand((f) => f.trackIds)
        .toSet()
        .map(FolkCatalog.trackById)
        .whereType<FolkTrack>()
        .toList();

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 268,
            pinned: true,
            backgroundColor: AppColors.purpleDeep,
            foregroundColor: AppColors.cream,
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                fit: StackFit.expand,
                children: [
                  const FolkPhoto(
                    assetPath: 'assets/images/rj_manganiyar.jpg',
                    fallbackColor: AppColors.rosePlum,
                  ),
                  Container(
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Color(0x55240C38),
                          Color(0x88240C38),
                          Color(0xF21D082D),
                        ],
                        stops: [0.0, 0.45, 1.0],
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
                              color: AppColors.purpleMidnight.withValues(alpha: 0.72),
                              borderRadius: BorderRadius.circular(14),
                              border: Border.all(color: AppColors.goldBright),
                            ),
                            child: const Text(
                              'राजस्थान  •  LIVE INSTRUMENT AUDIO',
                              style: TextStyle(
                                color: AppColors.goldBright,
                                fontSize: 10,
                                fontWeight: FontWeight.w700,
                                letterSpacing: 1.2,
                              ),
                            ),
                          ),
                          const SizedBox(height: 10),
                          const Text(
                            'Rajasthan Folk Music',
                            style: TextStyle(
                              fontFamily: 'serif',
                              fontSize: 28,
                              fontWeight: FontWeight.w700,
                              color: AppColors.cream,
                              height: 1.12,
                            ),
                          ),
                          const SizedBox(height: 5),
                          Text(
                            'Ghoomar’s royal swirls, Kalbelia’s desert pungi & Manganiyar twilight Maand ballads from the Thar dunes.',
                            style: TextStyle(
                              color: AppColors.cream.withValues(alpha: 0.88),
                              fontSize: 13,
                              height: 1.4,
                            ),
                          ),
                          const SizedBox(height: 12),
                          ElevatedButton.icon(
                            onPressed: () {
                              if (liveTracks.isEmpty) return;
                              controller.playTrack(liveTracks.first, queue: liveTracks);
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
                              'Play Live Desert Music',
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

          // Category Filter Pills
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

          // Link to dedicated Rajasthan Instruments page
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 10, 20, 4),
            sliver: SliverToBoxAdapter(
              child: OutlinedButton.icon(
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => const RajasthanInstrumentsScreen(),
                  ),
                ),
                icon: const Icon(Icons.volume_up_rounded, size: 19),
                label: const Text('Explore 4 Rajasthan Instruments (Live Audio)'),
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 48),
                ),
              ),
            ),
          ),

          // Playable Live Audio Songs
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 10),
            sliver: SliverToBoxAdapter(
              child: SectionHeader(
                title: 'Play Live Audio',
                subtitle: 'Kamaicha, pungi/been, khartal, manjira & dholak',
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            sliver: SliverList.separated(
              itemCount: visibleTracks.length,
              separatorBuilder: (_, __) => const SizedBox(height: 10),
              itemBuilder: (context, index) {
                final track = visibleTracks[index];
                return TrackTileCard(
                  track: track,
                  onTap: () {
                    controller.playTrack(track, queue: visibleTracks);
                    showNowPlayingSheet(context);
                  },
                );
              },
            ),
          ),

          const SliverPadding(
            padding: EdgeInsets.symmetric(horizontal: 20),
            sliver: SliverToBoxAdapter(child: GoldDivider(padding: EdgeInsets.symmetric(vertical: 22))),
          ),

          // Traditional Details Cards
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
            sliver: SliverToBoxAdapter(
              child: SectionHeader(
                title: 'Traditional Details & Heritage',
                subtitle: 'History, attire, desert craft & instruments',
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            sliver: SliverList.separated(
              itemCount: visibleForms.length,
              separatorBuilder: (_, __) => const SizedBox(height: 16),
              itemBuilder: (context, index) {
                final form = visibleForms[index];
                final firstTrack = form.trackIds.isNotEmpty
                    ? FolkCatalog.trackById(form.trackIds.first)
                    : null;
                return _RajasthanFormCard(
                  form: form,
                  isDark: isDark,
                  onPlay: firstTrack == null
                      ? null
                      : () {
                          controller.playTrack(firstTrack, queue: liveTracks);
                          showNowPlayingSheet(context);
                        },
                );
              },
            ),
          ),

          // Timeline Card
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 24, 20, 44),
            sliver: SliverToBoxAdapter(
              child: Card(
                color: isDark ? null : AppColors.creamParchment,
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
                            'Rajasthan Folk Heritage Timeline',
                            style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),
                      _timelineRow(context, '14th Century', 'Manganiyar & Langa Lineage', 'Hereditary desert musicians preserve ballads, Sufi verse & oral genealogies.'),
                      _timelineRow(context, '18th Century', 'Ghoomar in Mewar Courts', 'Bhil devotional circle dance becomes the signature royal welcome art.'),
                      _timelineRow(context, '2010', 'UNESCO Kalbelia Recognition', 'Kalbelia folk songs & dances inscribed as Intangible Cultural Heritage.'),
                      _timelineRow(context, 'Today', 'Global Desert Stages', 'Pushkar & Jaisalmer festivals welcome listeners from across the world.'),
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

class _RajasthanFormCard extends StatelessWidget {
  const _RajasthanFormCard({
    required this.form,
    required this.isDark,
    this.onPlay,
  });

  final RajasthanFolkForm form;
  final bool isDark;
  final VoidCallback? onPlay;

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 205,
            width: double.infinity,
            child: Stack(
              fit: StackFit.expand,
              children: [
                FolkPhoto(
                  assetPath: form.imagePath,
                  fallbackColor: form.accentColor,
                  fallbackIcon: form.icon,
                ),
                Container(
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Color(0x18000000),
                        Color(0x441B082A),
                        Color(0xE81A0729),
                      ],
                      stops: [0.0, 0.5, 1.0],
                    ),
                  ),
                ),
                Positioned(
                  left: 14,
                  top: 12,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppColors.purpleMidnight.withValues(alpha: 0.7),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: AppColors.goldBright.withValues(alpha: 0.75)),
                    ),
                    child: Text(
                      form.era.toUpperCase(),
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
                              form.hindiTitle,
                              style: const TextStyle(
                                color: AppColors.goldBright,
                                fontSize: 14,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            Text(
                              form.name,
                              style: const TextStyle(
                                fontFamily: 'serif',
                                fontSize: 22,
                                fontWeight: FontWeight.w700,
                                color: AppColors.cream,
                              ),
                            ),
                          ],
                        ),
                      ),
                      if (onPlay != null)
                        GestureDetector(
                          onTap: onPlay,
                          child: Container(
                            width: 48,
                            height: 48,
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              gradient: AppColors.goldAccentGradient,
                            ),
                            child: const Icon(
                              Icons.play_arrow_rounded,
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
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  form.originRegions,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: isDark ? AppColors.goldBright : AppColors.purpleRoyal,
                  ),
                ),
                const SizedBox(height: 8),
                Text(form.description, style: Theme.of(context).textTheme.bodyLarge),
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
                        'HISTORY & TRADITION',
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 1.2,
                          color: AppColors.gold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(form.history, style: Theme.of(context).textTheme.bodyMedium),
                    ],
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(Icons.checkroom_outlined, size: 16, color: AppColors.gold),
                    const SizedBox(width: 8),
                    Expanded(
                      child: RichText(
                        text: TextSpan(
                          style: Theme.of(context).textTheme.bodyMedium,
                          children: [
                            TextSpan(
                              text: 'Traditional Attire: ',
                              style: TextStyle(
                                fontWeight: FontWeight.w700,
                                color: Theme.of(context).colorScheme.onSurface,
                              ),
                            ),
                            TextSpan(text: form.attireAndCraft),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  'INSTRUMENTS',
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(color: AppColors.gold),
                ),
                const SizedBox(height: 6),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: form.instruments
                      .map(
                        (inst) => Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                          decoration: BoxDecoration(
                            color: form.accentColor.withValues(alpha: 0.14),
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(color: AppColors.gold.withValues(alpha: 0.35)),
                          ),
                          child: Text(
                            inst,
                            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                  fontWeight: FontWeight.w600,
                                  color: Theme.of(context).colorScheme.onSurface,
                                ),
                          ),
                        ),
                      )
                      .toList(),
                ),
                const SizedBox(height: 10),
                Text(
                  'Occasions: ${form.occasion}',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                if (onPlay != null) ...[
                  const SizedBox(height: 14),
                  FilledButton.icon(
                    onPressed: onPlay,
                    icon: const Icon(Icons.volume_up_rounded, size: 19),
                    label: Text('Listen to ${form.category} (Live Audio)'),
                    style: FilledButton.styleFrom(minimumSize: const Size(double.infinity, 46)),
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
