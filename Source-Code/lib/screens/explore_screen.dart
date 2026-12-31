import 'package:material_ui/material_ui.dart';

import '../core/app_constants.dart';
import '../models/folk_models.dart';
import '../providers/melora_controller.dart';
import '../screens/festival_detail_screen.dart';
import '../screens/instrument_detail_screen.dart';
import '../screens/state_culture_screen.dart';
import '../screens/tradition_detail_screen.dart';
import '../services/folk_catalog.dart';
import '../theme/app_colors.dart';
import '../widgets/folk_cards.dart';
import '../widgets/folk_photo.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({
    super.key,
    this.initialRegion = 'All',
    this.initialSegment = 0,
  });

  final String initialRegion;
  final int initialSegment;

  @override
  State<ExploreScreen> createState() => ExploreScreenState();
}

class ExploreScreenState extends State<ExploreScreen> {
  final TextEditingController _searchController = TextEditingController();
  late String _selectedRegion;
  late int _selectedSegment; // 0 = Traditions, 1 = Instruments, 2 = Festivals
  String _query = '';

  @override
  void initState() {
    super.initState();
    _selectedRegion = widget.initialRegion;
    _selectedSegment = widget.initialSegment;
  }

  /// Called by parent shell when navigating from Home region chips or "See all".
  void applyFilter({String? region, int? segmentIndex}) {
    setState(() {
      if (region != null) _selectedRegion = region;
      if (segmentIndex != null) _selectedSegment = segmentIndex;
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  bool _matchesQuery(String haystack) {
    if (_query.trim().isEmpty) return true;
    return haystack.toLowerCase().contains(_query.trim().toLowerCase());
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final states = FolkCatalog.popularStates.where((s) {
      final regionMatch = _selectedRegion == 'All' || s.region == _selectedRegion;
      final qMatch = _matchesQuery('${s.name} ${s.region} ${s.tagline} ${s.signatureForms}');
      return regionMatch && qMatch;
    }).toList();

    final traditions = FolkCatalog.traditions.where((t) {
      final regionMatch = _selectedRegion == 'All' || t.region == _selectedRegion;
      final qMatch = _matchesQuery('${t.name} ${t.state} ${t.category} ${t.mood} ${t.subtitle}');
      return regionMatch && qMatch;
    }).toList();

    final instruments = FolkCatalog.instruments.where((i) {
      final regionMatch = _selectedRegion == 'All' || i.region == _selectedRegion;
      final qMatch = _matchesQuery('${i.name} ${i.family} ${i.states} ${i.description}');
      return regionMatch && qMatch;
    }).toList();

    final festivals = FolkCatalog.festivals.where((f) {
      final regionMatch = _selectedRegion == 'All' || f.region == _selectedRegion;
      final qMatch = _matchesQuery('${f.name} ${f.state} ${f.month} ${f.theme}');
      return regionMatch && qMatch;
    }).toList();

    return SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 4),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  MeloraScope.of(context).strings.exploreTitle,
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                const SizedBox(height: 3),
                Text(
                  'Browse ${FolkCatalog.popularStates.length} states, ${FolkCatalog.traditions.length} traditions, ${FolkCatalog.instruments.length} instruments & ${FolkCatalog.festivals.length} festivals',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                const SizedBox(height: 14),
                TextField(
                  controller: _searchController,
                  onChanged: (value) => setState(() => _query = value),
                  decoration: InputDecoration(
                    hintText: 'Search Baul, Kamaicha, Rajasthan, Bihu...',
                    prefixIcon: const Icon(Icons.search_rounded, color: AppColors.gold),
                    suffixIcon: _query.isNotEmpty
                        ? IconButton(
                            onPressed: () {
                              _searchController.clear();
                              setState(() => _query = '');
                            },
                            icon: const Icon(Icons.close_rounded, size: 19),
                            tooltip: 'Clear search',
                          )
                        : null,
                  ),
                ),
                const SizedBox(height: 12),
                // Category segmented toggle
                Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.surfaceContainerHighest,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: Theme.of(context).colorScheme.outline),
                  ),
                  child: Row(
                    children: [
                      _segmentButton(0, 'Traditions', Icons.music_note, isDark),
                      _segmentButton(1, 'Instruments', Icons.graphic_eq, isDark),
                      _segmentButton(2, 'Festivals', Icons.celebration, isDark),
                      _segmentButton(3, 'States', Icons.map_outlined, isDark),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          // Region chips
          SizedBox(
            height: 40,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              itemCount: AppConstants.regions.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final region = AppConstants.regions[index];
                final selected = _selectedRegion == region;
                return ChoiceChip(
                  label: Text(region),
                  selected: selected,
                  showCheckmark: false,
                  onSelected: (_) => setState(() => _selectedRegion = region),
                );
              },
            ),
          ),
          const SizedBox(height: 10),
          // Separate State Cards Strip (always visible on Explore except when already inside States tab)
          if (_selectedSegment != 3 && states.isNotEmpty) ...[
            SizedBox(
              height: 118,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                itemCount: states.length,
                separatorBuilder: (_, __) => const SizedBox(width: 10),
                itemBuilder: (context, index) {
                  final st = states[index];
                  return GestureDetector(
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => StateCultureScreen(state: st),
                      ),
                    ),
                    child: Container(
                      width: 156,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(color: AppColors.goldBright.withValues(alpha: 0.7)),
                      ),
                      clipBehavior: Clip.antiAlias,
                      child: Stack(
                        fit: StackFit.expand,
                        children: [
                          FolkPhoto(assetPath: st.imagePath, fallbackColor: st.accentColor),
                          Container(
                            decoration: const BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                colors: [Color(0x18000000), Color(0xD81B082B)],
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(10),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                Text(
                                  st.region.toUpperCase(),
                                  style: const TextStyle(
                                    color: AppColors.goldBright,
                                    fontSize: 9,
                                    fontWeight: FontWeight.w800,
                                    letterSpacing: 0.8,
                                  ),
                                ),
                                Text(
                                  st.name,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    color: AppColors.cream,
                                    fontFamily: 'serif',
                                    fontSize: 15,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                Text(
                                  st.signatureForms,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    color: AppColors.cream.withValues(alpha: 0.82),
                                    fontSize: 9.8,
                                  ),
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
            const SizedBox(height: 10),
          ],
          // Results list
          Expanded(
            child: _buildListContent(
              context,
              states: states,
              traditions: traditions,
              instruments: instruments,
              festivals: festivals,
            ),
          ),
        ],
      ),
    );
  }

  Widget _segmentButton(int index, String label, IconData icon, bool isDark) {
    final selected = _selectedSegment == index;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _selectedSegment = index),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(vertical: 9),
          decoration: BoxDecoration(
            color: selected
                ? (isDark ? AppColors.goldBright : AppColors.purpleRoyal)
                : Colors.transparent,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 15,
                color: selected
                    ? (isDark ? AppColors.purpleDeep : AppColors.cream)
                    : Theme.of(context).colorScheme.onSurfaceVariant,
              ),
              const SizedBox(width: 5),
              Flexible(
                child: Text(
                  label,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: selected
                        ? (isDark ? AppColors.purpleDeep : AppColors.cream)
                        : Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildListContent(
    BuildContext context, {
    required List<PopularState> states,
    required List<FolkTradition> traditions,
    required List<FolkInstrument> instruments,
    required List<FolkFestival> festivals,
  }) {
    final count = _selectedSegment == 0
        ? traditions.length
        : _selectedSegment == 1
            ? instruments.length
            : _selectedSegment == 2
                ? festivals.length
                : states.length;

    if (count == 0) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.search_off_rounded,
                size: 52,
                color: AppColors.gold.withValues(alpha: 0.7),
              ),
              const SizedBox(height: 12),
              Text(
                'No cultural matches found',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 6),
              Text(
                'Try clearing your search or selecting "All" regions.',
                style: Theme.of(context).textTheme.bodyMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              OutlinedButton(
                onPressed: () {
                  _searchController.clear();
                  setState(() {
                    _query = '';
                    _selectedRegion = 'All';
                  });
                },
                child: const Text('Reset filters'),
              ),
            ],
          ),
        ),
      );
    }

    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(20, 4, 20, 100),
      itemCount: count,
      separatorBuilder: (_, __) => const SizedBox(height: 10),
      itemBuilder: (context, index) {
        if (_selectedSegment == 0) {
          final tradition = traditions[index];
          return TraditionListCard(
            tradition: tradition,
            onTap: () {
              MeloraScope.of(context).recordViewed(
                kind: 'tradition',
                id: tradition.id,
                title: tradition.name,
                subtitle: tradition.state,
              );
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => TraditionDetailScreen(tradition: tradition),
                ),
              );
            },
          );
        }
        if (_selectedSegment == 1) {
          final instrument = instruments[index];
          return InstrumentListCard(
            instrument: instrument,
            onTap: () {
              MeloraScope.of(context).recordViewed(
                kind: 'instrument',
                id: instrument.id,
                title: instrument.name,
                subtitle: instrument.states,
              );
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => InstrumentDetailScreen(instrument: instrument),
                ),
              );
            },
          );
        }
        if (_selectedSegment == 2) {
          final festival = festivals[index];
          return FestivalCard(
            festival: festival,
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => FestivalDetailScreen(festival: festival),
              ),
            ),
          );
        }
        final st = states[index];
        return _ExploreStateCard(
          state: st,
          onTap: () {
            MeloraScope.of(context).recordViewed(
              kind: 'state',
              id: st.name,
              title: st.name,
              subtitle: st.region,
            );
            Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => StateCultureScreen(state: st),
              ),
            );
          },
        );
      },
    );
  }
}

class _ExploreStateCard extends StatelessWidget {
  const _ExploreStateCard({required this.state, required this.onTap});

  final PopularState state;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(22),
        side: BorderSide(color: AppColors.goldBright.withValues(alpha: 0.45)),
      ),
      child: InkWell(
        onTap: onTap,
        child: SizedBox(
          height: 158,
          width: double.infinity,
          child: Stack(
            fit: StackFit.expand,
            children: [
              FolkPhoto(assetPath: state.imagePath, fallbackColor: state.accentColor),
              Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                    colors: [Color(0xE61B082B), Color(0x881B082B), Color(0x281B082B)],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
                      decoration: BoxDecoration(
                        color: AppColors.goldBright,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        '${state.region.toUpperCase()} INDIA',
                        style: const TextStyle(
                          color: AppColors.purpleDeep,
                          fontSize: 9.5,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 0.8,
                        ),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      state.name,
                      style: const TextStyle(
                        color: AppColors.cream,
                        fontFamily: 'serif',
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      state.signatureForms,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: AppColors.goldSoft.withValues(alpha: 0.94),
                        fontSize: 12.5,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Folk Music • Dances • Instruments • Photos • Culture →',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: AppColors.cream.withValues(alpha: 0.86),
                        fontSize: 10.8,
                      ),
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
