import 'package:material_ui/material_ui.dart';

import '../core/app_constants.dart';
import '../models/folk_models.dart';
import '../screens/festival_detail_screen.dart';
import '../screens/instrument_detail_screen.dart';
import '../screens/tradition_detail_screen.dart';
import '../services/folk_catalog.dart';
import '../theme/app_colors.dart';
import '../widgets/folk_cards.dart';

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
                  'Cultural Atlas',
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                const SizedBox(height: 3),
                Text(
                  'Browse ${FolkCatalog.traditions.length} traditions, ${FolkCatalog.instruments.length} instruments & ${FolkCatalog.festivals.length} festivals',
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
          // Results list
          Expanded(
            child: _buildListContent(
              context,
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
    required List<FolkTradition> traditions,
    required List<FolkInstrument> instruments,
    required List<FolkFestival> festivals,
  }) {
    final count = _selectedSegment == 0
        ? traditions.length
        : _selectedSegment == 1
            ? instruments.length
            : festivals.length;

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
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => TraditionDetailScreen(tradition: tradition),
              ),
            ),
          );
        }
        if (_selectedSegment == 1) {
          final instrument = instruments[index];
          return InstrumentListCard(
            instrument: instrument,
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => InstrumentDetailScreen(instrument: instrument),
              ),
            ),
          );
        }
        final festival = festivals[index];
        return FestivalCard(
          festival: festival,
          onTap: () => Navigator.of(context).push(
            MaterialPageRoute<void>(
              builder: (_) => FestivalDetailScreen(festival: festival),
            ),
          ),
        );
      },
    );
  }
}
