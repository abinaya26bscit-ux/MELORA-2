import 'package:material_ui/material_ui.dart';

import '../core/app_constants.dart';
import '../models/folk_models.dart';
import '../providers/melora_controller.dart';
import '../screens/favorites_collection_screen.dart';
import '../screens/festival_detail_screen.dart';
import '../screens/global_search_screen.dart';
import '../screens/gujarat_screen.dart';
import '../screens/heritage_screen.dart';
import '../screens/instrument_detail_screen.dart';
import '../screens/kerala_screen.dart';
import '../screens/library_screen.dart';
import '../screens/maharashtra_screen.dart';
import '../screens/punjab_screen.dart';
import '../screens/rajasthan_screen.dart';
import '../screens/regional_folk_screen.dart';
import '../screens/regional_instruments_screen.dart';
import '../screens/rhythm_lab_screen.dart';
import '../screens/tamil_nadu_screen.dart';
import '../screens/tradition_detail_screen.dart';
import '../services/favorites_lookup.dart';
import '../services/folk_catalog.dart';
import '../services/melora_search_service.dart';
import '../services/melora_strings.dart';
import '../services/regional_heritage_data.dart';
import '../theme/app_colors.dart';
import '../widgets/artist_sheet.dart';
import '../widgets/folk_cards.dart';
import '../widgets/folk_photo.dart';
import '../widgets/gold_divider.dart';
import '../widgets/now_playing_sheet.dart';
import '../widgets/search_results_panel.dart';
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
  final TextEditingController _searchController = TextEditingController();
  String _selectedMood = 'All';
  String _searchQuery = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _clearSearch() {
    _searchController.clear();
    setState(() => _searchQuery = '');
  }

  void _openRecentlyViewed(RecentlyViewedEntry item) {
    if (item.kind == 'state') {
      final st = FolkCatalog.popularStates.where((s) => s.name == item.id).firstOrNull;
      if (st != null) _openPopularState(st);
    } else if (item.kind == 'instrument') {
      final inst = FavoritesLookup.allInstruments.where((i) => i.id == item.id).firstOrNull;
      if (inst != null) {
        Navigator.of(context).push(
          MaterialPageRoute<void>(builder: (_) => InstrumentDetailScreen(instrument: inst)),
        );
      }
    } else if (item.kind == 'tradition') {
      final tr = FolkCatalog.traditions.where((t) => t.id == item.id).firstOrNull;
      if (tr != null) {
        Navigator.of(context).push(
          MaterialPageRoute<void>(builder: (_) => TraditionDetailScreen(tradition: tr)),
        );
      }
    }
  }

  void _openPopularState(PopularState state) {
    MeloraScope.of(context).recordViewed(
      kind: 'state',
      id: state.name,
      title: state.name,
      subtitle: '${state.region} • ${state.signatureForms}',
    );
    if (state.name == 'Tamil Nadu') {
      Navigator.of(context).push(
        MaterialPageRoute<void>(builder: (_) => const TamilNaduScreen()),
      );
    } else if (state.name == 'Punjab') {
      Navigator.of(context).push(
        MaterialPageRoute<void>(builder: (_) => const PunjabScreen()),
      );
    } else if (state.name == 'Rajasthan') {
      Navigator.of(context).push(
        MaterialPageRoute<void>(builder: (_) => const RajasthanScreen()),
      );
    } else if (state.name == 'Kerala') {
      Navigator.of(context).push(
        MaterialPageRoute<void>(builder: (_) => const KeralaScreen()),
      );
    } else if (state.name == 'Gujarat') {
      Navigator.of(context).push(
        MaterialPageRoute<void>(builder: (_) => const GujaratScreen()),
      );
    } else if (state.name == 'Maharashtra') {
      Navigator.of(context).push(
        MaterialPageRoute<void>(builder: (_) => const MaharashtraScreen()),
      );
    } else {
      final regional = RegionalHeritageData.byName(state.name);
      if (regional != null) {
        Navigator.of(context).push(
          MaterialPageRoute<void>(builder: (_) => RegionalFolkScreen(state: regional)),
        );
      } else {
        widget.onNavigateToExplore(
          region: state.region,
          segmentIndex: 0,
        );
      }
    }
  }

  void _openFullSearch() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => GlobalSearchScreen(
          onSelectState: _openPopularState,
        ),
      ),
    );
  }

  String _timeGreeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Good Morning';
    if (hour < 17) return 'Good Afternoon';
    return 'Good Evening';
  }

  @override
  Widget build(BuildContext context) {
    final controller = MeloraScope.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isSearching = _searchQuery.trim().isNotEmpty;
    final searchResults = isSearching ? MeloraSearchService.search(_searchQuery) : null;
    final featured = FolkCatalog.traditions.where((t) => t.isFeatured).toList();
    final filteredTracks = _selectedMood == 'All'
        ? FolkCatalog.tracks.where((t) => t.isTrending).toList()
        : FolkCatalog.tracks.where((t) => t.mood == _selectedMood).toList();

    return SafeArea(
      child: CustomScrollView(
        slivers: [
          // Top Brand Header (compact responsive constraints for 360px phones)
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 12, 8, 4),
            sliver: SliverToBoxAdapter(
              child: Row(
                children: [
                  Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      gradient: AppColors.royalHeroGradient,
                      shape: BoxShape.circle,
                      border: Border.all(color: AppColors.goldBright, width: 1.4),
                    ),
                    child: const Icon(Icons.music_note_rounded, color: AppColors.goldBright, size: 19),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          AppConstants.appName,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontFamily: 'serif',
                            fontSize: 19,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 1.8,
                            color: isDark ? AppColors.goldBright : AppColors.purpleDeep,
                          ),
                        ),
                        Text(
                          controller.strings.tagline,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(fontSize: 10.5),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    onPressed: _openFullSearch,
                    visualDensity: VisualDensity.compact,
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(minWidth: 34, minHeight: 34),
                    icon: Icon(
                      Icons.search_rounded,
                      size: 21,
                      color: isDark ? AppColors.cream : AppColors.purpleDeep,
                    ),
                    tooltip: 'Search MELORA',
                  ),
                  IconButton(
                    onPressed: () => Navigator.of(context).push(
                      MaterialPageRoute<void>(builder: (_) => const FavoritesCollectionScreen()),
                    ),
                    visualDensity: VisualDensity.compact,
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(minWidth: 34, minHeight: 34),
                    icon: Icon(
                      Icons.favorite_outline_rounded,
                      size: 20,
                      color: isDark ? AppColors.cream : AppColors.purpleDeep,
                    ),
                    tooltip: 'My Favorites collection',
                  ),
                  IconButton(
                    onPressed: () => Navigator.of(context).push(
                      MaterialPageRoute<void>(builder: (_) => const LibraryScreen()),
                    ),
                    visualDensity: VisualDensity.compact,
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(minWidth: 34, minHeight: 34),
                    icon: Icon(
                      Icons.library_music_outlined,
                      size: 20,
                      color: isDark ? AppColors.cream : AppColors.purpleDeep,
                    ),
                    tooltip: 'My library & playlists',
                  ),
                  InkWell(
                    onTap: controller.toggleLanguage,
                    borderRadius: BorderRadius.circular(12),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 4),
                      margin: const EdgeInsets.symmetric(horizontal: 2),
                      decoration: BoxDecoration(
                        color: AppColors.gold.withValues(alpha: 0.16),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: AppColors.gold.withValues(alpha: 0.55)),
                      ),
                      child: Text(
                        controller.strings.shortToggleLabel,
                        style: TextStyle(
                          fontSize: 10.5,
                          fontWeight: FontWeight.w800,
                          color: isDark ? AppColors.goldBright : AppColors.purpleDeep,
                        ),
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: controller.toggleLightDark,
                    visualDensity: VisualDensity.compact,
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(minWidth: 34, minHeight: 34),
                    icon: Icon(
                      isDark ? Icons.wb_sunny_outlined : Icons.dark_mode_outlined,
                      size: 20,
                      color: isDark ? AppColors.goldBright : AppColors.purpleRoyal,
                    ),
                    tooltip: isDark ? 'Switch to Cream theme' : 'Switch to Royal Night theme',
                  ),
                ],
              ),
            ),
          ),

          // Personalized Welcome Message
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 10, 20, 6),
            sliver: SliverToBoxAdapter(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                decoration: BoxDecoration(
                  gradient: isDark ? AppColors.darkCardGradient : AppColors.creamBannerGradient,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: isDark
                        ? AppColors.goldBright.withValues(alpha: 0.35)
                        : AppColors.gold.withValues(alpha: 0.45),
                  ),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        gradient: AppColors.goldAccentGradient,
                        borderRadius: BorderRadius.circular(13),
                      ),
                      child: const Icon(Icons.auto_awesome, color: AppColors.purpleDeep, size: 21),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            controller.isTamil
                                ? 'வணக்கம் • ${DateTime.now().hour < 12 ? controller.strings.goodMorning : DateTime.now().hour < 17 ? controller.strings.goodAfternoon : controller.strings.goodEvening}'
                                : 'NAMASTE • ${_timeGreeting().toUpperCase()}',
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 1.2,
                              color: isDark ? AppColors.goldBright : AppColors.goldDeep,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            controller.strings.welcomeTitle,
                            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                  fontFamily: 'serif',
                                  fontWeight: FontWeight.w700,
                                  fontSize: 18,
                                ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            'Explore India’s living folk music, regional heritage & live performances.',
                            style: Theme.of(context).textTheme.bodySmall,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Working Universal Search Bar
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 10, 20, 6),
            sliver: SliverToBoxAdapter(
              child: TextField(
                controller: _searchController,
                textInputAction: TextInputAction.search,
                onChanged: (value) => setState(() => _searchQuery = value),
                decoration: InputDecoration(
                  hintText: 'Search songs, states, instruments, dances, artists...',
                  prefixIcon: const Icon(Icons.search_rounded, color: AppColors.gold),
                  suffixIcon: isSearching
                      ? IconButton(
                          onPressed: _clearSearch,
                          icon: const Icon(Icons.close_rounded, size: 19),
                          tooltip: 'Clear search',
                        )
                      : IconButton(
                          onPressed: _openFullSearch,
                          icon: const Icon(Icons.tune_rounded, size: 19, color: AppColors.gold),
                          tooltip: 'Open full search',
                        ),
                ),
              ),
            ),
          ),

          if (isSearching && searchResults != null) ...[
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 100),
              sliver: SliverToBoxAdapter(
                child: SearchResultsPanel(
                  results: searchResults,
                  shrinkWrap: true,
                  onSelectState: _openPopularState,
                  onClearSearch: _clearSearch,
                ),
              ),
            ),
          ] else ...[

          // Cinematic Hero Performance Banner
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 4),
            sliver: SliverToBoxAdapter(
              child: _HeroPhotoCard(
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
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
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

          // Dedicated Tamil Nadu Folk Music Spotlight
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 18, 20, 0),
            sliver: SliverToBoxAdapter(
              child: GestureDetector(
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(builder: (_) => const TamilNaduScreen()),
                ),
                child: Container(
                  height: 126,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(color: AppColors.goldBright, width: 1.3),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.purpleRoyal.withValues(alpha: 0.25),
                        blurRadius: 14,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      const FolkPhoto(
                        assetPath: 'assets/images/parai_isai.jpg',
                        fallbackColor: AppColors.purpleRoyal,
                      ),
                      Container(
                        decoration: const BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.centerLeft,
                            end: Alignment.centerRight,
                            colors: [
                              Color(0xF0240C38),
                              Color(0xCC3B165A),
                              Color(0x55240C38),
                            ],
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
                        child: Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
                                    decoration: BoxDecoration(
                                      color: AppColors.goldBright,
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: const Text(
                                      'தமிழ்நாடு • LIVE AUDIO',
                                      style: TextStyle(
                                        color: AppColors.purpleDeep,
                                        fontSize: 9.2,
                                        fontWeight: FontWeight.w800,
                                        letterSpacing: 1.0,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  const Text(
                                    'Tamil Nadu Folk Music',
                                    style: TextStyle(
                                      fontFamily: 'serif',
                                      fontSize: 19,
                                      fontWeight: FontWeight.w700,
                                      color: AppColors.cream,
                                    ),
                                  ),
                                  const SizedBox(height: 3),
                                  Text(
                                    'Parai Isai • Villupattu • Gaana • Village Songs',
                                    style: TextStyle(
                                      color: AppColors.goldSoft.withValues(alpha: 0.92),
                                      fontSize: 11.2,
                                      fontWeight: FontWeight.w600,
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              width: 40,
                              height: 40,
                              decoration: BoxDecoration(
                                color: AppColors.goldBright.withValues(alpha: 0.22),
                                shape: BoxShape.circle,
                                border: Border.all(color: AppColors.goldBright),
                              ),
                              child: const Icon(
                                Icons.arrow_forward_rounded,
                                color: AppColors.goldBright,
                                size: 20,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),

          // Dedicated Punjab Folk Music Spotlight
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
            sliver: SliverToBoxAdapter(
              child: GestureDetector(
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(builder: (_) => const PunjabScreen()),
                ),
                child: Container(
                  height: 118,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(color: AppColors.goldBright.withValues(alpha: 0.85), width: 1.2),
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      const FolkPhoto(
                        assetPath: 'assets/images/bhangra_punjab.jpg',
                        fallbackColor: AppColors.marigold,
                      ),
                      Container(
                        decoration: const BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.centerLeft,
                            end: Alignment.centerRight,
                            colors: [
                              Color(0xF0240C38),
                              Color(0xC84D2315),
                              Color(0x44240C38),
                            ],
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
                        child: Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
                                    decoration: BoxDecoration(
                                      color: AppColors.goldBright,
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: const Text(
                                      'ਪੰਜਾਬ • LIVE AUDIO',
                                      style: TextStyle(
                                        color: AppColors.purpleDeep,
                                        fontSize: 9.2,
                                        fontWeight: FontWeight.w800,
                                        letterSpacing: 1.0,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 7),
                                  const Text(
                                    'Punjab Folk Music',
                                    style: TextStyle(
                                      fontFamily: 'serif',
                                      fontSize: 19,
                                      fontWeight: FontWeight.w700,
                                      color: AppColors.cream,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    'Bhangra • Giddha • Boliyan • Lok Geet',
                                    style: TextStyle(
                                      color: AppColors.goldSoft.withValues(alpha: 0.92),
                                      fontSize: 11.2,
                                      fontWeight: FontWeight.w600,
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              width: 40,
                              height: 40,
                              decoration: BoxDecoration(
                                color: AppColors.goldBright.withValues(alpha: 0.22),
                                shape: BoxShape.circle,
                                border: Border.all(color: AppColors.goldBright),
                              ),
                              child: const Icon(
                                Icons.arrow_forward_rounded,
                                color: AppColors.goldBright,
                                size: 20,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),

          // Dedicated Rajasthan Folk Music Spotlight
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
            sliver: SliverToBoxAdapter(
              child: GestureDetector(
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(builder: (_) => const RajasthanScreen()),
                ),
                child: Container(
                  height: 118,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(color: AppColors.goldBright.withValues(alpha: 0.85), width: 1.2),
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      const FolkPhoto(
                        assetPath: 'assets/images/rj_manganiyar.jpg',
                        fallbackColor: AppColors.rosePlum,
                      ),
                      Container(
                        decoration: const BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.centerLeft,
                            end: Alignment.centerRight,
                            colors: [
                              Color(0xF0240C38),
                              Color(0xC8511E39),
                              Color(0x44240C38),
                            ],
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
                        child: Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
                                    decoration: BoxDecoration(
                                      color: AppColors.goldBright,
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: const Text(
                                      'राजस्थान • LIVE AUDIO',
                                      style: TextStyle(
                                        color: AppColors.purpleDeep,
                                        fontSize: 9.2,
                                        fontWeight: FontWeight.w800,
                                        letterSpacing: 1.0,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 7),
                                  const Text(
                                    'Rajasthan Folk Music',
                                    style: TextStyle(
                                      fontFamily: 'serif',
                                      fontSize: 19,
                                      fontWeight: FontWeight.w700,
                                      color: AppColors.cream,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    'Ghoomar • Kalbelia • Manganiyar',
                                    style: TextStyle(
                                      color: AppColors.goldSoft.withValues(alpha: 0.92),
                                      fontSize: 11.2,
                                      fontWeight: FontWeight.w600,
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              width: 40,
                              height: 40,
                              decoration: BoxDecoration(
                                color: AppColors.goldBright.withValues(alpha: 0.22),
                                shape: BoxShape.circle,
                                border: Border.all(color: AppColors.goldBright),
                              ),
                              child: const Icon(
                                Icons.arrow_forward_rounded,
                                color: AppColors.goldBright,
                                size: 20,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),

          // Dedicated Kerala Folk Music & Instruments Spotlight
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
            sliver: SliverToBoxAdapter(
              child: GestureDetector(
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(builder: (_) => const KeralaScreen()),
                ),
                child: Container(
                  height: 118,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(color: AppColors.goldBright.withValues(alpha: 0.85), width: 1.2),
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      const FolkPhoto(
                        assetPath: 'assets/images/sopana_kerala.jpg',
                        fallbackColor: AppColors.purpleRoyal,
                      ),
                      Container(
                        decoration: const BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.centerLeft,
                            end: Alignment.centerRight,
                            colors: [
                              Color(0xF0240C38),
                              Color(0xC82E2252),
                              Color(0x44240C38),
                            ],
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
                        child: Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
                                    decoration: BoxDecoration(
                                      color: AppColors.goldBright,
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: const Text(
                                      'കേരളം • LIVE AUDIO',
                                      style: TextStyle(
                                        color: AppColors.purpleDeep,
                                        fontSize: 9.2,
                                        fontWeight: FontWeight.w800,
                                        letterSpacing: 1.0,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 7),
                                  const Text(
                                    'Kerala Music & Drums',
                                    style: TextStyle(
                                      fontFamily: 'serif',
                                      fontSize: 19,
                                      fontWeight: FontWeight.w700,
                                      color: AppColors.cream,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    'Mappila Pattu • Chenda • Maddalam • Idakka',
                                    style: TextStyle(
                                      color: AppColors.goldSoft.withValues(alpha: 0.92),
                                      fontSize: 11.0,
                                      fontWeight: FontWeight.w600,
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              width: 40,
                              height: 40,
                              decoration: BoxDecoration(
                                color: AppColors.goldBright.withValues(alpha: 0.22),
                                shape: BoxShape.circle,
                                border: Border.all(color: AppColors.goldBright),
                              ),
                              child: const Icon(
                                Icons.arrow_forward_rounded,
                                color: AppColors.goldBright,
                                size: 20,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),

          // Dedicated Gujarat Folk & Raas Spotlight
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
            sliver: SliverToBoxAdapter(
              child: GestureDetector(
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(builder: (_) => const GujaratScreen()),
                ),
                child: Container(
                  height: 118,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(color: AppColors.goldBright.withValues(alpha: 0.85), width: 1.2),
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      const FolkPhoto(
                        assetPath: 'assets/images/gj_garba.jpg',
                        fallbackColor: AppColors.purpleRoyal,
                      ),
                      Container(
                        decoration: const BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.centerLeft,
                            end: Alignment.centerRight,
                            colors: [
                              Color(0xF0240C38),
                              Color(0xC84D1B5E),
                              Color(0x44240C38),
                            ],
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
                        child: Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
                                    decoration: BoxDecoration(
                                      color: AppColors.goldBright,
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: const Text(
                                      'ગુજરાત • LIVE AUDIO',
                                      style: TextStyle(
                                        color: AppColors.purpleDeep,
                                        fontSize: 9.2,
                                        fontWeight: FontWeight.w800,
                                        letterSpacing: 1.0,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 7),
                                  const Text(
                                    'Gujarat Folk & Raas',
                                    style: TextStyle(
                                      fontFamily: 'serif',
                                      fontSize: 19,
                                      fontWeight: FontWeight.w700,
                                      color: AppColors.cream,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    'Garba • Dandiya • Dhol • Pava • Manjira',
                                    style: TextStyle(
                                      color: AppColors.goldSoft.withValues(alpha: 0.92),
                                      fontSize: 11.0,
                                      fontWeight: FontWeight.w600,
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              width: 40,
                              height: 40,
                              decoration: BoxDecoration(
                                color: AppColors.goldBright.withValues(alpha: 0.22),
                                shape: BoxShape.circle,
                                border: Border.all(color: AppColors.goldBright),
                              ),
                              child: const Icon(
                                Icons.arrow_forward_rounded,
                                color: AppColors.goldBright,
                                size: 20,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),

          // Dedicated Maharashtra Folk & Heritage Spotlight
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
            sliver: SliverToBoxAdapter(
              child: GestureDetector(
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(builder: (_) => const MaharashtraScreen()),
                ),
                child: Container(
                  height: 118,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(color: AppColors.goldBright.withValues(alpha: 0.85), width: 1.2),
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      const FolkPhoto(
                        assetPath: 'assets/images/mh_lavani.jpg',
                        fallbackColor: AppColors.rosePlum,
                      ),
                      Container(
                        decoration: const BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.centerLeft,
                            end: Alignment.centerRight,
                            colors: [
                              Color(0xF0240C38),
                              Color(0xC8541D35),
                              Color(0x44240C38),
                            ],
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
                        child: Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
                                    decoration: BoxDecoration(
                                      color: AppColors.goldBright,
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: const Text(
                                      'महाराष्ट्र • LIVE AUDIO',
                                      style: TextStyle(
                                        color: AppColors.purpleDeep,
                                        fontSize: 9.2,
                                        fontWeight: FontWeight.w800,
                                        letterSpacing: 1.0,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 7),
                                  const Text(
                                    'Maharashtra Heritage',
                                    style: TextStyle(
                                      fontFamily: 'serif',
                                      fontSize: 19,
                                      fontWeight: FontWeight.w700,
                                      color: AppColors.cream,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    'Lavani • Powada • Dholki • Lezim • Tutari',
                                    style: TextStyle(
                                      color: AppColors.goldSoft.withValues(alpha: 0.92),
                                      fontSize: 11.0,
                                      fontWeight: FontWeight.w600,
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              width: 40,
                              height: 40,
                              decoration: BoxDecoration(
                                color: AppColors.goldBright.withValues(alpha: 0.22),
                                shape: BoxShape.circle,
                                border: Border.all(color: AppColors.goldBright),
                              ),
                              child: const Icon(
                                Icons.arrow_forward_rounded,
                                color: AppColors.goldBright,
                                size: 20,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),

          // Seven States — Dedicated Folk Music & Instruments Showcase
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 24, 20, 10),
            sliver: SliverToBoxAdapter(
              child: SectionHeader(
                title: 'Folk & Instruments by State',
                subtitle: 'Assam, Bengal, Karnataka, Andhra, Odisha, Kashmir & Himachal',
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: SizedBox(
              height: 224,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                itemCount: RegionalHeritageData.allStates.length,
                separatorBuilder: (_, __) => const SizedBox(width: 14),
                itemBuilder: (context, index) {
                  final reg = RegionalHeritageData.allStates[index];
                  return Container(
                    width: 228,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: reg.accentColor.withValues(alpha: 0.45)),
                      color: Theme.of(context).colorScheme.surface,
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          height: 112,
                          width: double.infinity,
                          child: Stack(
                            fit: StackFit.expand,
                            children: [
                              FolkPhoto(
                                assetPath: reg.folkHeroImage,
                                fallbackColor: reg.accentColor,
                              ),
                              Container(
                                decoration: const BoxDecoration(
                                  gradient: LinearGradient(
                                    begin: Alignment.topCenter,
                                    end: Alignment.bottomCenter,
                                    colors: [Color(0x18000000), Color(0xCC1E0A2E)],
                                  ),
                                ),
                              ),
                              Positioned(
                                top: 8,
                                left: 10,
                                child: Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                                  decoration: BoxDecoration(
                                    color: AppColors.goldBright,
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: Text(
                                    reg.nativeBadge,
                                    style: const TextStyle(
                                      color: AppColors.purpleDeep,
                                      fontSize: 9.5,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                ),
                              ),
                              Positioned(
                                bottom: 8,
                                left: 10,
                                right: 10,
                                child: Text(
                                  reg.name,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    color: AppColors.cream,
                                    fontFamily: 'serif',
                                    fontSize: 17,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.fromLTRB(10, 8, 10, 10),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                reg.signatureForms,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                      fontWeight: FontWeight.w600,
                                      color: reg.accentColor,
                                    ),
                              ),
                              const SizedBox(height: 10),
                              Row(
                                children: [
                                  Expanded(
                                    child: FilledButton(
                                      onPressed: () => Navigator.of(context).push(
                                        MaterialPageRoute<void>(
                                          builder: (_) => RegionalFolkScreen(state: reg),
                                        ),
                                      ),
                                      style: FilledButton.styleFrom(
                                        backgroundColor: AppColors.purpleRoyal,
                                        foregroundColor: AppColors.cream,
                                        padding: const EdgeInsets.symmetric(vertical: 8),
                                        textStyle: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.w700),
                                      ),
                                      child: const Text('Folk Music'),
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: OutlinedButton(
                                      onPressed: () => Navigator.of(context).push(
                                        MaterialPageRoute<void>(
                                          builder: (_) => RegionalInstrumentsScreen(state: reg),
                                        ),
                                      ),
                                      style: OutlinedButton.styleFrom(
                                        foregroundColor: reg.accentColor,
                                        side: BorderSide(color: reg.accentColor),
                                        padding: const EdgeInsets.symmetric(vertical: 8),
                                        textStyle: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.w700),
                                      ),
                                      child: const Text('Instruments'),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ),

          // Recently Viewed strip (persisted across restarts)
          if (controller.recentlyViewedItems.isNotEmpty) ...[
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(20, 22, 20, 8),
              sliver: SliverToBoxAdapter(
                child: SectionHeader(
                  title: controller.strings.recentlyViewed,
                  subtitle: controller.strings.recentlyViewedSubtitle,
                  actionLabel: controller.strings.clear,
                  onAction: controller.clearRecentlyViewed,
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: SizedBox(
                height: 76,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  itemCount: controller.recentlyViewedItems.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 10),
                  itemBuilder: (context, idx) {
                    final item = controller.recentlyViewedItems[idx];
                    final icon = switch (item.kind) {
                      'state' => Icons.map_outlined,
                      'instrument' => Icons.music_note_rounded,
                      'tradition' => Icons.auto_awesome_outlined,
                      _ => Icons.history_rounded,
                    };
                    return InkWell(
                      borderRadius: BorderRadius.circular(16),
                      onTap: () => _openRecentlyViewed(item),
                      child: Container(
                      width: 190,
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                      decoration: BoxDecoration(
                        color: Theme.of(context).colorScheme.surface,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: AppColors.gold.withValues(alpha: 0.35)),
                      ),
                      child: Row(
                        children: [
                          Icon(icon, color: AppColors.gold, size: 22),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item.title,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                                        fontWeight: FontWeight.w700,
                                      ),
                                ),
                                if (item.subtitle.isNotEmpty)
                                  Text(
                                    item.subtitle,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: Theme.of(context).textTheme.bodySmall,
                                  ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    );
                  },
                ),
              ),
            ),
          ],

          // Indian Folk Music Categories (2-column visual grid)
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 26, 20, 12),
            sliver: SliverToBoxAdapter(
              child: SectionHeader(
                title: controller.strings.folkCategories,
                subtitle: 'Tap a style to filter songs below',
                actionLabel: _selectedMood == 'All' ? 'All' : 'Reset',
                onAction: () => setState(() => _selectedMood = 'All'),
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            sliver: SliverGrid(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 1.48,
              ),
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  final cat = FolkCatalog.categories[index];
                  final selected = _selectedMood == cat.moodKey;
                  return _CategoryPhotoCard(
                    category: cat,
                    selected: selected,
                    onTap: () {
                      setState(() {
                        _selectedMood = selected ? 'All' : cat.moodKey;
                      });
                    },
                  );
                },
                childCount: FolkCatalog.categories.length,
              ),
            ),
          ),

          // Popular Folk States Carousel
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 28, 20, 12),
            sliver: SliverToBoxAdapter(
              child: SectionHeader(
                title: 'Popular States',
                subtitle: 'Musical heartlands across India',
                actionLabel: 'Atlas',
                onAction: () => widget.onNavigateToExplore(segmentIndex: 0),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: SizedBox(
              height: 196,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                itemCount: FolkCatalog.popularStates.length,
                separatorBuilder: (_, __) => const SizedBox(width: 14),
                itemBuilder: (context, index) {
                  final item = FolkCatalog.popularStates[index];
                  return _PopularStateCard(
                    state: item,
                    onTap: () => _openPopularState(item),
                  );
                },
              ),
            ),
          ),

          // Featured Folk Artists Carousel
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 28, 20, 12),
            sliver: SliverToBoxAdapter(
              child: SectionHeader(
                title: 'Featured Artists',
                subtitle: 'Masters & ensembles keeping heritage alive',
                actionLabel: 'Instruments',
                onAction: widget.onNavigateToInstruments,
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: SizedBox(
              height: 162,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                itemCount: FolkCatalog.featuredArtists.length,
                separatorBuilder: (_, __) => const SizedBox(width: 14),
                itemBuilder: (context, index) {
                  final artist = FolkCatalog.featuredArtists[index];
                  return _FeaturedArtistCard(
                    artist: artist,
                    onTap: () => showFeaturedArtistSheet(context, controller, artist),
                  );
                },
              ),
            ),
          ),

          const SliverPadding(
            padding: EdgeInsets.symmetric(horizontal: 20),
            sliver: SliverToBoxAdapter(child: GoldDivider(padding: EdgeInsets.symmetric(vertical: 20))),
          ),

          // Live Performance Photos Gallery
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
            sliver: SliverToBoxAdapter(
              child: SectionHeader(
                title: 'Live Performances',
                subtitle: 'Tap any photo for cultural story & stage notes',
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: SizedBox(
              height: 222,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                itemCount: FolkCatalog.performanceMoments.length,
                separatorBuilder: (_, __) => const SizedBox(width: 14),
                itemBuilder: (context, index) {
                  final moment = FolkCatalog.performanceMoments[index];
                  return _PerformanceMomentCard(
                    moment: moment,
                    onTap: () => _showPhotoDialog(context, moment),
                  );
                },
              ),
            ),
          ),

          // Filtered Track Listening List
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 28, 20, 10),
            sliver: SliverToBoxAdapter(
              child: SectionHeader(
                title: _selectedMood == 'All' ? 'Trending Folk Songs' : '$_selectedMood Songs',
                subtitle: 'Tap any piece to launch the preview player',
                actionLabel: _selectedMood == 'All' ? null : 'Show all',
                onAction: _selectedMood == 'All'
                    ? null
                    : () => setState(() => _selectedMood = 'All'),
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 0),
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

          // Living Traditions Carousel
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 28, 20, 12),
            sliver: SliverToBoxAdapter(
              child: SectionHeader(
                title: 'Living Traditions',
                subtitle: 'Oral histories, rituals & signature rhythms',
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

          // Cultural Calendar Strip
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 28, 20, 12),
            sliver: SliverToBoxAdapter(
              child: SectionHeader(
                title: 'Cultural Calendar',
                subtitle: 'Seasonal music & folk celebrations',
                actionLabel: 'All dates',
                onAction: () => widget.onNavigateToExplore(segmentIndex: 2),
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

          // Folk Chronicles Teaser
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

          const SliverToBoxAdapter(child: SizedBox(height: 86)),
          ],
        ],
      ),
    );
  }

  Future<void> _showPhotoDialog(BuildContext context, PerformanceMoment moment) async {
    await showDialog<void>(
      context: context,
      builder: (ctx) => Dialog(
        backgroundColor: AppColors.purpleDeep,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(26),
          side: const BorderSide(color: AppColors.goldBright, width: 1.2),
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AspectRatio(
              aspectRatio: 4 / 3,
              child: FolkPhoto(
                assetPath: moment.imagePath,
                fallbackColor: moment.accentColor,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    moment.tag,
                    style: const TextStyle(
                      color: AppColors.goldBright,
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 1.3,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    moment.title,
                    style: const TextStyle(
                      fontFamily: 'serif',
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: AppColors.cream,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    moment.location,
                    style: TextStyle(color: AppColors.goldSoft.withValues(alpha: 0.9), fontSize: 12.5),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    moment.caption,
                    style: TextStyle(color: AppColors.cream.withValues(alpha: 0.88), fontSize: 13.5, height: 1.45),
                  ),
                  const SizedBox(height: 14),
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: () => Navigator.pop(ctx),
                      child: const Text(
                        'Close',
                        style: TextStyle(color: AppColors.goldBright, fontWeight: FontWeight.w700),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _HeroPhotoCard extends StatelessWidget {
  const _HeroPhotoCard({
    required this.onListenNow,
    required this.onExploreAtlas,
  });

  final VoidCallback onListenNow;
  final VoidCallback onExploreAtlas;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 238,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: AppColors.goldBright.withValues(alpha: 0.65), width: 1.3),
        boxShadow: [
          BoxShadow(
            color: AppColors.purpleRoyal.withValues(alpha: 0.30),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        fit: StackFit.expand,
        children: [
          const FolkPhoto(
            assetPath: 'assets/images/rajasthani_folk.jpg',
            fallbackColor: AppColors.purpleRoyal,
          ),
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color(0x38240C38),
                  Color(0x88240C38),
                  Color(0xEE1F0931),
                ],
                stops: [0.0, 0.45, 1.0],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColors.purpleMidnight.withValues(alpha: 0.65),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: AppColors.goldBright.withValues(alpha: 0.75)),
                  ),
                  child: const Text(
                    'FEATURED PERFORMANCE • RAJASTHAN',
                    style: TextStyle(
                      color: AppColors.goldBright,
                      fontSize: 9.5,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 1.2,
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  'Voices of Living Heritage',
                  style: TextStyle(
                    fontFamily: 'serif',
                    fontSize: 25,
                    fontWeight: FontWeight.w700,
                    color: AppColors.cream,
                    height: 1.15,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  'Lantern-lit desert ballads, harvest dhols & dawn temple songs.',
                  style: TextStyle(color: AppColors.cream.withValues(alpha: 0.88), fontSize: 12.8),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 14),
                Wrap(
                  spacing: 10,
                  runSpacing: 8,
                  children: [
                    ElevatedButton.icon(
                      onPressed: onListenNow,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.goldBright,
                        foregroundColor: AppColors.purpleDeep,
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                        textStyle: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13),
                      ),
                      icon: const Icon(Icons.play_arrow_rounded, size: 19),
                      label: const Text('Play Spotlight'),
                    ),
                    OutlinedButton.icon(
                      onPressed: onExploreAtlas,
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppColors.cream,
                        side: BorderSide(color: AppColors.cream.withValues(alpha: 0.65)),
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                      ),
                      icon: const Icon(Icons.explore_outlined, size: 17),
                      label: const Text('Explore'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _CategoryPhotoCard extends StatelessWidget {
  const _CategoryPhotoCard({
    required this.category,
    required this.selected,
    required this.onTap,
  });

  final FolkCategory category;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: selected ? AppColors.goldBright : AppColors.gold.withValues(alpha: 0.35),
            width: selected ? 2.4 : 1.0,
          ),
          boxShadow: selected
              ? [
                  BoxShadow(
                    color: AppColors.gold.withValues(alpha: 0.38),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ]
              : null,
        ),
        clipBehavior: Clip.antiAlias,
        child: Stack(
          fit: StackFit.expand,
          children: [
            FolkPhoto(
              assetPath: category.imagePath,
              fallbackColor: category.accentColor,
              fallbackIcon: category.icon,
            ),
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    category.accentColor.withValues(alpha: 0.25),
                    AppColors.purpleMidnight.withValues(alpha: selected ? 0.78 : 0.85),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Row(
                    children: [
                      Icon(category.icon, color: AppColors.goldBright, size: 17),
                      const Spacer(),
                      if (selected)
                        const Icon(Icons.check_circle, color: AppColors.goldBright, size: 17),
                    ],
                  ),
                  const Spacer(),
                  Text(
                    category.label,
                    style: const TextStyle(
                      fontFamily: 'serif',
                      fontSize: 15.5,
                      fontWeight: FontWeight.w700,
                      color: AppColors.cream,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 1),
                  Text(
                    category.subtitle,
                    style: TextStyle(
                      fontSize: 10.8,
                      color: AppColors.goldSoft.withValues(alpha: 0.9),
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PopularStateCard extends StatelessWidget {
  const _PopularStateCard({
    required this.state,
    required this.onTap,
  });

  final PopularState state;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 162,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(22),
          border: Border.all(color: AppColors.gold.withValues(alpha: 0.5)),
        ),
        clipBehavior: Clip.antiAlias,
        child: Stack(
          fit: StackFit.expand,
          children: [
            FolkPhoto(
              assetPath: state.imagePath,
              fallbackColor: state.accentColor,
            ),
            Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Color(0x18000000),
                    Color(0x661E0A2E),
                    Color(0xEA1B082A),
                  ],
                  stops: [0.0, 0.5, 1.0],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(13),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: AppColors.purpleMidnight.withValues(alpha: 0.62),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: AppColors.goldBright.withValues(alpha: 0.5)),
                    ),
                    child: Text(
                      state.region.toUpperCase(),
                      style: const TextStyle(
                        color: AppColors.goldBright,
                        fontSize: 9,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 1.0,
                      ),
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        state.name,
                        style: const TextStyle(
                          fontFamily: 'serif',
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          color: AppColors.cream,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 2),
                      Text(
                        state.tagline,
                        style: TextStyle(
                          fontSize: 11,
                          color: AppColors.goldSoft.withValues(alpha: 0.92),
                          fontWeight: FontWeight.w600,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 2),
                      Text(
                        state.signatureForms,
                        style: TextStyle(
                          fontSize: 9.8,
                          color: AppColors.cream.withValues(alpha: 0.78),
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FeaturedArtistCard extends StatelessWidget {
  const _FeaturedArtistCard({
    required this.artist,
    required this.onTap,
  });

  final FeaturedArtist artist;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        width: 116,
        child: Column(
          children: [
            Container(
              width: 92,
              height: 92,
              padding: const EdgeInsets.all(3),
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                gradient: AppColors.goldAccentGradient,
              ),
              child: ClipOval(
                child: FolkPhoto(
                  assetPath: artist.imagePath,
                  fallbackColor: artist.accentColor,
                  fallbackIcon: artist.icon,
                ),
              ),
            ),
            const SizedBox(height: 9),
            Text(
              artist.name,
              style: Theme.of(context).textTheme.labelLarge?.copyWith(fontSize: 12),
              maxLines: 2,
              textAlign: TextAlign.center,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 2),
            Text(
              artist.state,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    fontSize: 10.5,
                    color: AppColors.gold,
                    fontWeight: FontWeight.w600,
                  ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}

class _PerformanceMomentCard extends StatelessWidget {
  const _PerformanceMomentCard({
    required this.moment,
    required this.onTap,
  });

  final PerformanceMoment moment;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 264,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: AppColors.gold.withValues(alpha: 0.48)),
        ),
        clipBehavior: Clip.antiAlias,
        child: Stack(
          fit: StackFit.expand,
          children: [
            FolkPhoto(
              assetPath: moment.imagePath,
              fallbackColor: moment.accentColor,
            ),
            Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Color(0x18000000),
                    Color(0x441B082B),
                    Color(0xEA180626),
                  ],
                  stops: [0.0, 0.48, 1.0],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(15),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
                        decoration: BoxDecoration(
                          color: AppColors.purpleMidnight.withValues(alpha: 0.65),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: AppColors.goldBright.withValues(alpha: 0.6)),
                        ),
                        child: Text(
                          moment.tag,
                          style: const TextStyle(
                            color: AppColors.goldBright,
                            fontSize: 9.2,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 1.0,
                          ),
                        ),
                      ),
                      const Spacer(),
                      Container(
                        width: 30,
                        height: 30,
                        decoration: BoxDecoration(
                          color: AppColors.purpleMidnight.withValues(alpha: 0.55),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.fullscreen_rounded, color: AppColors.cream, size: 17),
                      ),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        moment.title,
                        style: const TextStyle(
                          fontFamily: 'serif',
                          fontSize: 17.5,
                          fontWeight: FontWeight.w700,
                          color: AppColors.cream,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 3),
                      Row(
                        children: [
                          const Icon(Icons.location_on_outlined, color: AppColors.goldBright, size: 13),
                          const SizedBox(width: 4),
                          Expanded(
                            child: Text(
                              moment.location,
                              style: TextStyle(
                                color: AppColors.goldSoft.withValues(alpha: 0.92),
                                fontSize: 11.5,
                                fontWeight: FontWeight.w600,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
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
