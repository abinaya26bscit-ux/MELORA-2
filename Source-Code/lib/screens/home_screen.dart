import 'package:material_ui/material_ui.dart';

import '../core/app_constants.dart';
import '../providers/melora_controller.dart';
import '../screens/festival_detail_screen.dart';
import '../screens/heritage_screen.dart';
import '../screens/library_screen.dart';
import '../screens/rhythm_lab_screen.dart';
import '../screens/tradition_detail_screen.dart';
import '../services/folk_catalog.dart';
import '../theme/app_colors.dart';
import '../widgets/folk_cards.dart';
import '../widgets/gold_divider.dart';
import '../widgets/mandala_painter.dart';
import '../widgets/now_playing_sheet.dart';
import '../widgets/section_header.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({
    super.key,
    required this.onNavigateToExplore,
    required this.onNavigateToInstruments,
    required this.onNavigateToQuiz,
  });

  final void Function({String? region, int? segmentIndex}) onNavigateToExplore;
  final VoidCallback onNavigateToInstruments;
  final VoidCallback onNavigateToQuiz;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _selectedMood = 'All';

  @override
  Widget build(BuildContext context) {
    final controller = MeloraScope.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final featured = FolkCatalog.traditions.where((t) => t.isFeatured).toList();
    final filteredTracks = _selectedMood == 'All'
        ? FolkCatalog.tracks.where((t) => t.isTrending).toList()
        : FolkCatalog.tracks.where((t) => t.mood == _selectedMood).toList();

    return SafeArea(
      child: CustomScrollView(
        slivers: [
          // Top brand header
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 14, 16, 6),
            sliver: SliverToBoxAdapter(
              child: Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      gradient: AppColors.royalHeroGradient,
                      shape: BoxShape.circle,
                      border: Border.all(color: AppColors.goldBright, width: 1.4),
                    ),
                    child: const Icon(Icons.music_note_rounded, color: AppColors.goldBright, size: 21),
                  ),
                  const SizedBox(width: 11),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          AppConstants.appName,
                          style: TextStyle(
                            fontFamily: 'serif',
                            fontSize: 22,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 2.2,
                            color: isDark ? AppColors.goldBright : AppColors.purpleDeep,
                          ),
                        ),
                        Text(
                          AppConstants.subtitle,
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    onPressed: () => Navigator.of(context).push(
                      MaterialPageRoute<void>(builder: (_) => const LibraryScreen()),
                    ),
                    icon: Icon(
                      Icons.favorite_outline_rounded,
                      color: isDark ? AppColors.cream : AppColors.purpleDeep,
                    ),
                    tooltip: 'My library & saved items',
                  ),
                  IconButton(
                    onPressed: controller.toggleLightDark,
                    icon: Icon(
                      isDark ? Icons.wb_sunny_outlined : Icons.dark_mode_outlined,
                      color: isDark ? AppColors.goldBright : AppColors.purpleRoyal,
                    ),
                    tooltip: isDark ? 'Switch to Cream theme' : 'Switch to Royal Night theme',
                  ),
                ],
              ),
            ),
          ),

          // Editorial Royal Hero Banner
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 4),
            sliver: SliverToBoxAdapter(
              child: _HeroSpotlightCard(
                onListenNow: () {
                  controller.playTrack(FolkCatalog.tracks.first, queue: FolkCatalog.tracks);
                  showNowPlayingSheet(context);
                },
                onExploreAtlas: () => widget.onNavigateToExplore(segmentIndex: 0),
              ),
            ),
          ),

          // Quick Cultural Actions
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 18, 20, 0),
            sliver: SliverToBoxAdapter(
              child: Row(
                children: [
                  Expanded(
                    child: _QuickActionTile(
                      icon: Icons.graphic_eq_rounded,
                      label: 'Rhythm Lab',
                      subtitle: 'Interactive Talas',
                      color: AppColors.purpleRoyal,
                      onTap: () => Navigator.of(context).push(
                        MaterialPageRoute<void>(builder: (_) => const RhythmLabScreen()),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _QuickActionTile(
                      icon: Icons.quiz_outlined,
                      label: 'Heritage Quiz',
                      subtitle: 'Best: ${controller.bestQuizScore}/10',
                      color: AppColors.goldDeep,
                      onTap: widget.onNavigateToQuiz,
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Regional Atlas Pills
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 24, 20, 10),
            sliver: SliverToBoxAdapter(
              child: SectionHeader(
                title: 'Explore by Region',
                subtitle: 'Six cultural horizons of India',
                actionLabel: 'Atlas',
                onAction: () => widget.onNavigateToExplore(segmentIndex: 0),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: SizedBox(
              height: 44,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                itemCount: AppConstants.regions.length - 1,
                separatorBuilder: (_, __) => const SizedBox(width: 9),
                itemBuilder: (context, index) {
                  final region = AppConstants.regions[index + 1];
                  return ActionChip(
                    avatar: const Icon(Icons.explore_outlined, size: 16, color: AppColors.gold),
                    label: Text(region),
                    onPressed: () => widget.onNavigateToExplore(region: region, segmentIndex: 0),
                  );
                },
              ),
            ),
          ),

          // Featured Traditions Carousel
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 26, 20, 12),
            sliver: SliverToBoxAdapter(
              child: SectionHeader(
                title: 'Living Traditions',
                subtitle: 'Curated songs, dances & oral epics',
                actionLabel: 'See all',
                onAction: () => widget.onNavigateToExplore(segmentIndex: 0),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: SizedBox(
              height: 205,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                itemCount: featured.length,
                separatorBuilder: (_, __) => const SizedBox(width: 14),
                itemBuilder: (context, index) {
                  final tradition = featured[index];
                  return TraditionFeatureCard(
                    tradition: tradition,
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => TraditionDetailScreen(tradition: tradition),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),

          const SliverPadding(
            padding: EdgeInsets.symmetric(horizontal: 20),
            sliver: SliverToBoxAdapter(child: GoldDivider(padding: EdgeInsets.symmetric(vertical: 20))),
          ),

          // Mood-filtered Listening
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 10),
            sliver: SliverToBoxAdapter(
              child: SectionHeader(
                title: 'Listen by Mood',
                subtitle: 'Tap any piece to launch the preview player',
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: SizedBox(
              height: 42,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                itemCount: AppConstants.moods.length,
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  final mood = AppConstants.moods[index];
                  final selected = _selectedMood == mood;
                  return ChoiceChip(
                    label: Text(mood),
                    selected: selected,
                    showCheckmark: false,
                    onSelected: (_) => setState(() => _selectedMood = mood),
                  );
                },
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
            sliver: SliverList.separated(
              itemCount: filteredTracks.length,
              separatorBuilder: (_, __) => const SizedBox(height: 10),
              itemBuilder: (context, index) {
                final track = filteredTracks[index];
                return TrackTileCard(
                  track: track,
                  onTap: () {
                    controller.playTrack(track, queue: filteredTracks);
                    showNowPlayingSheet(context);
                  },
                );
              },
            ),
          ),

          // Festival Calendar Strip
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 28, 20, 12),
            sliver: SliverToBoxAdapter(
              child: SectionHeader(
                title: 'Cultural Calendar',
                subtitle: 'Seasonal music & folk celebrations',
                actionLabel: 'Instruments',
                onAction: widget.onNavigateToInstruments,
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: SizedBox(
              height: 148,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                itemCount: 4,
                separatorBuilder: (_, __) => const SizedBox(width: 12),
                itemBuilder: (context, index) {
                  final festival = FolkCatalog.festivals[index];
                  return FestivalCard(
                    festival: festival,
                    compact: true,
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => FestivalDetailScreen(festival: festival),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),

          // Editorial Stories Teaser
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 24, 20, 24),
            sliver: SliverToBoxAdapter(
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: isDark ? AppColors.darkCardGradient : AppColors.creamBannerGradient,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: AppColors.gold.withValues(alpha: 0.5)),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 52,
                      height: 52,
                      decoration: BoxDecoration(
                        gradient: AppColors.goldAccentGradient,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: const Icon(Icons.auto_stories, color: AppColors.purpleDeep, size: 26),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'FOLK CHRONICLES',
                            style: TextStyle(
                              fontSize: 10.5,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 1.2,
                              color: isDark ? AppColors.goldBright : AppColors.goldDeep,
                            ),
                          ),
                          const SizedBox(height: 3),
                          Text(
                            'Stories behind the melodies',
                            style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                          ),
                          const SizedBox(height: 3),
                          Text(
                            'Essays, poetic verses & rhythm guides',
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                        ],
                      ),
                    ),
                    FilledButton(
                      onPressed: () => Navigator.of(context).push(
                        MaterialPageRoute<void>(builder: (_) => const HeritageScreen()),
                      ),
                      style: FilledButton.styleFrom(
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                      ),
                      child: const Text('Read'),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Bottom breathing room for mini-player
          const SliverToBoxAdapter(child: SizedBox(height: 86)),
        ],
      ),
    );
  }
}

class _HeroSpotlightCard extends StatelessWidget {
  const _HeroSpotlightCard({
    required this.onListenNow,
    required this.onExploreAtlas,
  });

  final VoidCallback onListenNow;
  final VoidCallback onExploreAtlas;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        gradient: AppColors.royalHeroGradient,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: AppColors.goldBright.withValues(alpha: 0.55), width: 1.2),
        boxShadow: [
          BoxShadow(
            color: AppColors.purpleRoyal.withValues(alpha: 0.30),
            blurRadius: 22,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Stack(
        children: [
          Positioned(
            right: -46,
            top: -38,
            child: SizedBox(
              width: 190,
              height: 190,
              child: CustomPaint(
                painter: MandalaPainter(
                  color: AppColors.goldBright,
                  secondaryColor: AppColors.cream,
                  petals: 14,
                  opacity: 0.25,
                ),
              ),
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 5),
                decoration: BoxDecoration(
                  color: AppColors.goldBright.withValues(alpha: 0.18),
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: AppColors.goldBright.withValues(alpha: 0.6)),
                ),
                child: const Text(
                  'FEATURED SPOTLIGHT',
                  style: TextStyle(
                    color: AppColors.goldBright,
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1.3,
                  ),
                ),
              ),
              const SizedBox(height: 14),
              const Text(
                'Voices of Living Heritage',
                style: TextStyle(
                  fontFamily: 'serif',
                  fontSize: 27,
                  fontWeight: FontWeight.w700,
                  color: AppColors.cream,
                  height: 1.15,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Journey from the desert songs of Rajasthan to the mystic rivers of Bengal — discover India’s folk music, instruments, rhythms, and stories.',
                style: TextStyle(
                  color: AppColors.cream.withValues(alpha: 0.84),
                  fontSize: 13.5,
                  height: 1.45,
                ),
              ),
              const SizedBox(height: 18),
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: [
                  ElevatedButton.icon(
                    onPressed: onListenNow,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.goldBright,
                      foregroundColor: AppColors.purpleDeep,
                      elevation: 0,
                      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                      textStyle: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13.5),
                    ),
                    icon: const Icon(Icons.play_arrow_rounded, size: 20),
                    label: const Text('Play Spotlight'),
                  ),
                  OutlinedButton.icon(
                    onPressed: onExploreAtlas,
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppColors.cream,
                      side: BorderSide(color: AppColors.cream.withValues(alpha: 0.55)),
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    ),
                    icon: const Icon(Icons.explore_outlined, size: 18),
                    label: const Text('Explore Atlas'),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _QuickActionTile extends StatelessWidget {
  const _QuickActionTile({
    required this.icon,
    required this.label,
    required this.subtitle,
    required this.color,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final String subtitle;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(22),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.16),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: AppColors.gold.withValues(alpha: 0.4)),
                ),
                child: Icon(icon, color: color, size: 22),
              ),
              const SizedBox(width: 11),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      label,
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      style: Theme.of(context).textTheme.bodySmall,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
