import 'package:material_ui/material_ui.dart';

import '../core/app_constants.dart';
import '../models/folk_models.dart';
import '../screens/instrument_detail_screen.dart';
import '../services/folk_catalog.dart';
import '../theme/app_colors.dart';
import '../widgets/folk_art_disc.dart';
import '../widgets/folk_cards.dart';

/// Dedicated Instruments browser tab featuring search, family & region filters.
class InstrumentsScreen extends StatefulWidget {
  const InstrumentsScreen({super.key});

  @override
  State<InstrumentsScreen> createState() => _InstrumentsScreenState();
}

class _InstrumentsScreenState extends State<InstrumentsScreen> {
  static const List<String> _families = ['All', 'String', 'Percussion', 'Wind'];

  final TextEditingController _searchController = TextEditingController();
  String _selectedRegion = 'All';
  String _selectedFamily = 'All';
  String _query = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  bool _matchesFamily(FolkInstrument inst) {
    if (_selectedFamily == 'All') return true;
    final fam = inst.family.toLowerCase();
    return switch (_selectedFamily) {
      'String' => fam.contains('string'),
      'Wind' => fam.contains('wind') || fam.contains('aerophone'),
      'Percussion' =>
        fam.contains('drum') || fam.contains('percussion') || fam.contains('membranophone'),
      _ => true,
    };
  }

  bool _matchesQuery(FolkInstrument inst) {
    final trimmed = _query.trim().toLowerCase();
    if (trimmed.isEmpty) return true;
    final haystack =
        '${inst.name} ${inst.family} ${inst.region} ${inst.states} ${inst.materials} ${inst.description}'
            .toLowerCase();
    return haystack.contains(trimmed);
  }

  @override
  Widget build(BuildContext context) {
    final filtered = FolkCatalog.instruments.where((inst) {
      final regionOk = _selectedRegion == 'All' || inst.region == _selectedRegion;
      return regionOk && _matchesFamily(inst) && _matchesQuery(inst);
    }).toList();

    final spotlights = FolkCatalog.instruments.take(5).toList();

    return SafeArea(
      child: CustomScrollView(
        slivers: [
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 4),
            sliver: SliverToBoxAdapter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Folk Instruments', style: Theme.of(context).textTheme.headlineMedium),
                  const SizedBox(height: 3),
                  Text(
                    'Discover ${FolkCatalog.instruments.length} traditional string, wind & percussion icons',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                  const SizedBox(height: 14),
                  TextField(
                    controller: _searchController,
                    onChanged: (value) => setState(() => _query = value),
                    decoration: InputDecoration(
                      hintText: 'Search Ektara, Kamaicha, Chenda, Bamboo...',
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
                ],
              ),
            ),
          ),

          // Spotlight medallion strip
          SliverPadding(
            padding: const EdgeInsets.only(top: 16, bottom: 6),
            sliver: SliverToBoxAdapter(
              child: SizedBox(
                height: 118,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  itemCount: spotlights.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 14),
                  itemBuilder: (context, index) {
                    final inst = spotlights[index];
                    return GestureDetector(
                      onTap: () => Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => InstrumentDetailScreen(instrument: inst),
                        ),
                      ),
                      child: SizedBox(
                        width: 82,
                        child: Column(
                          children: [
                            FolkArtDisc(
                              icon: inst.icon,
                              primaryColor: inst.accentColor,
                              size: 66,
                              petals: 12,
                            ),
                            const SizedBox(height: 7),
                            Text(
                              inst.name,
                              style: Theme.of(context).textTheme.labelLarge?.copyWith(fontSize: 11.5),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              textAlign: TextAlign.center,
                            ),
                            Text(
                              inst.region,
                              style: Theme.of(context).textTheme.bodySmall?.copyWith(fontSize: 10.5),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ),

          // Family filter pills
          SliverToBoxAdapter(
            child: SizedBox(
              height: 42,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                itemCount: _families.length,
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  final fam = _families[index];
                  return ChoiceChip(
                    label: Text(fam),
                    selected: _selectedFamily == fam,
                    showCheckmark: false,
                    onSelected: (_) => setState(() => _selectedFamily = fam),
                  );
                },
              ),
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 8)),

          // Region filter pills
          SliverToBoxAdapter(
            child: SizedBox(
              height: 40,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                itemCount: AppConstants.regions.length,
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  final region = AppConstants.regions[index];
                  return FilterChip(
                    label: Text(region),
                    selected: _selectedRegion == region,
                    showCheckmark: false,
                    onSelected: (_) => setState(() => _selectedRegion = region),
                  );
                },
              ),
            ),
          ),

          const SliverToBoxAdapter(child: SizedBox(height: 12)),

          if (filtered.isEmpty)
            SliverFillRemaining(
              hasScrollBody: false,
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.all(32),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.music_off_rounded,
                        size: 50,
                        color: AppColors.gold.withValues(alpha: 0.7),
                      ),
                      const SizedBox(height: 12),
                      Text('No instruments match', style: Theme.of(context).textTheme.titleMedium),
                      const SizedBox(height: 6),
                      Text(
                        'Try switching to "All" families or regions.',
                        style: Theme.of(context).textTheme.bodyMedium,
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 14),
                      OutlinedButton(
                        onPressed: () {
                          _searchController.clear();
                          setState(() {
                            _query = '';
                            _selectedRegion = 'All';
                            _selectedFamily = 'All';
                          });
                        },
                        child: const Text('Reset filters'),
                      ),
                    ],
                  ),
                ),
              ),
            )
          else
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 100),
              sliver: SliverList.separated(
                itemCount: filtered.length,
                separatorBuilder: (_, __) => const SizedBox(height: 10),
                itemBuilder: (context, index) {
                  final instrument = filtered[index];
                  return InstrumentListCard(
                    instrument: instrument,
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => InstrumentDetailScreen(instrument: instrument),
                      ),
                    ),
                  );
                },
              ),
            ),
        ],
      ),
    );
  }
}
