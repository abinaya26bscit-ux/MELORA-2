import 'package:material_ui/material_ui.dart';

import '../models/folk_models.dart';
import '../providers/melora_controller.dart';
import '../screens/instrument_detail_screen.dart';
import '../screens/tradition_detail_screen.dart';
import '../services/melora_search_service.dart';
import '../theme/app_colors.dart';
import 'artist_sheet.dart';
import 'folk_cards.dart';
import 'folk_photo.dart';
import 'now_playing_sheet.dart';

/// Shared widget rendering live grouped search results for songs, states,
/// traditional instruments, dances, music traditions, and featured artists.
class SearchResultsPanel extends StatefulWidget {
  const SearchResultsPanel({
    super.key,
    required this.results,
    required this.onSelectState,
    required this.onClearSearch,
    this.shrinkWrap = false,
  });

  final MeloraSearchResults results;
  final void Function(PopularState state) onSelectState;
  final VoidCallback onClearSearch;
  final bool shrinkWrap;

  @override
  State<SearchResultsPanel> createState() => _SearchResultsPanelState();
}

class _SearchResultsPanelState extends State<SearchResultsPanel> {
  String _activeFilter = 'All';

  @override
  void didUpdateWidget(covariant SearchResultsPanel oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.results.query != widget.results.query && _activeFilter != 'All') {
      // Keep filter if that category still has results; otherwise reset smoothly.
      if (_countFor(_activeFilter) == 0) {
        _activeFilter = 'All';
      }
    }
  }

  int _countFor(String filter) => switch (filter) {
        'Songs' => widget.results.songs.length,
        'States' => widget.results.states.length,
        'Instruments' => widget.results.instruments.length,
        'Dances' => widget.results.dances.length + widget.results.musicTraditions.length,
        'Artists' => widget.results.artists.length,
        _ => widget.results.totalCount,
      };

  @override
  Widget build(BuildContext context) {
    final controller = MeloraScope.of(context);
    final results = widget.results;

    if (results.isEmpty) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 34, horizontal: 20),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.search_off_rounded,
                size: 52,
                color: AppColors.gold.withValues(alpha: 0.75),
              ),
              const SizedBox(height: 12),
              Text(
                'No matches for "${results.query}"',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 6),
              Text(
                'Try searching songs (Kesariya, Moner), states (Rajasthan, Kerala), instruments (Ektara, Kamaicha), dances (Garba, Lavani), or artists.',
                style: Theme.of(context).textTheme.bodyMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              OutlinedButton.icon(
                onPressed: widget.onClearSearch,
                icon: const Icon(Icons.close_rounded, size: 18),
                label: const Text('Clear search'),
              ),
            ],
          ),
        ),
      );
    }

    final filterLabels = [
      'All',
      if (results.songs.isNotEmpty) 'Songs',
      if (results.states.isNotEmpty) 'States',
      if (results.instruments.isNotEmpty) 'Instruments',
      if (results.dances.isNotEmpty || results.musicTraditions.isNotEmpty) 'Dances',
      if (results.artists.isNotEmpty) 'Artists',
    ];

    final showSongs = (_activeFilter == 'All' || _activeFilter == 'Songs') && results.songs.isNotEmpty;
    final showStates = (_activeFilter == 'All' || _activeFilter == 'States') && results.states.isNotEmpty;
    final showInstruments =
        (_activeFilter == 'All' || _activeFilter == 'Instruments') && results.instruments.isNotEmpty;
    final showDances =
        (_activeFilter == 'All' || _activeFilter == 'Dances') && results.dances.isNotEmpty;
    final showMusicTraditions =
        (_activeFilter == 'All' || _activeFilter == 'Dances') && results.musicTraditions.isNotEmpty;
    final showArtists =
        (_activeFilter == 'All' || _activeFilter == 'Artists') && results.artists.isNotEmpty;

    final children = <Widget>[
      Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: Text(
          '${results.totalCount} matching ${results.totalCount == 1 ? 'result' : 'results'} for "${results.query}"',
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: AppColors.gold,
                fontWeight: FontWeight.w700,
              ),
        ),
      ),
      SizedBox(
        height: 40,
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          itemCount: filterLabels.length,
          separatorBuilder: (_, __) => const SizedBox(width: 8),
          itemBuilder: (context, index) {
            final label = filterLabels[index];
            final count = _countFor(label);
            return ChoiceChip(
              label: Text('$label ($count)'),
              selected: _activeFilter == label,
              showCheckmark: false,
              onSelected: (_) => setState(() => _activeFilter = label),
            );
          },
        ),
      ),
      const SizedBox(height: 16),

      // Matching Folk Songs
      if (showSongs) ...[
        _groupTitle(context, 'Folk Songs', Icons.music_note_rounded, results.songs.length),
        const SizedBox(height: 8),
        ...results.songs.map(
          (track) => Padding(
            padding: const EdgeInsets.only(bottom: 9),
            child: TrackTileCard(
              track: track,
              onTap: () {
                controller.playTrack(track, queue: results.songs);
                showNowPlayingSheet(context);
              },
            ),
          ),
        ),
        const SizedBox(height: 12),
      ],

      // Matching States
      if (showStates) ...[
        _groupTitle(context, 'States', Icons.map_outlined, results.states.length),
        const SizedBox(height: 8),
        ...results.states.map(
          (state) => Padding(
            padding: const EdgeInsets.only(bottom: 9),
            child: Card(
              child: InkWell(
                borderRadius: BorderRadius.circular(22),
                onTap: () => widget.onSelectState(state),
                child: Padding(
                  padding: const EdgeInsets.all(10),
                  child: Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(14),
                        child: SizedBox(
                          width: 64,
                          height: 54,
                          child: FolkPhoto(
                            assetPath: state.imagePath,
                            fallbackColor: state.accentColor,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              state.name,
                              style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              '${state.region} India • ${state.tagline}',
                              style: Theme.of(context).textTheme.bodySmall?.copyWith(color: AppColors.gold),
                            ),
                            Text(
                              state.signatureForms,
                              style: Theme.of(context).textTheme.bodySmall,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
                      const Icon(Icons.chevron_right_rounded, color: AppColors.gold),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 12),
      ],

      // Matching Dances
      if (showDances) ...[
        _groupTitle(context, 'Folk Dances', Icons.celebration_outlined, results.dances.length),
        const SizedBox(height: 8),
        ...results.dances.map(
          (dance) => Padding(
            padding: const EdgeInsets.only(bottom: 9),
            child: TraditionListCard(
              tradition: dance,
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => TraditionDetailScreen(tradition: dance),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 12),
      ],

      // Matching Traditional Instruments
      if (showInstruments) ...[
        _groupTitle(context, 'Traditional Instruments', Icons.graphic_eq_rounded, results.instruments.length),
        const SizedBox(height: 8),
        ...results.instruments.map(
          (inst) => Padding(
            padding: const EdgeInsets.only(bottom: 9),
            child: InstrumentListCard(
              instrument: inst,
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => InstrumentDetailScreen(instrument: inst),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 12),
      ],

      // Matching Featured Artists
      if (showArtists) ...[
        _groupTitle(context, 'Artists & Ensembles', Icons.person_outline_rounded, results.artists.length),
        const SizedBox(height: 8),
        ...results.artists.map(
          (artist) => Padding(
            padding: const EdgeInsets.only(bottom: 9),
            child: Card(
              child: InkWell(
                borderRadius: BorderRadius.circular(22),
                onTap: () => showFeaturedArtistSheet(context, controller, artist),
                child: Padding(
                  padding: const EdgeInsets.all(10),
                  child: Row(
                    children: [
                      Container(
                        width: 54,
                        height: 54,
                        padding: const EdgeInsets.all(2),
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
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              artist.name,
                              style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              '${artist.role} • ${artist.state}',
                              style: Theme.of(context).textTheme.bodySmall?.copyWith(color: AppColors.gold),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            Text(
                              artist.signatureInstrument,
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                          ],
                        ),
                      ),
                      const Icon(Icons.chevron_right_rounded, color: AppColors.gold),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 12),
      ],

      // Matching Music Traditions
      if (showMusicTraditions) ...[
        _groupTitle(context, 'Music Traditions', Icons.auto_awesome_outlined, results.musicTraditions.length),
        const SizedBox(height: 8),
        ...results.musicTraditions.map(
          (tradition) => Padding(
            padding: const EdgeInsets.only(bottom: 9),
            child: TraditionListCard(
              tradition: tradition,
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => TraditionDetailScreen(tradition: tradition),
                ),
              ),
            ),
          ),
        ),
      ],
    ];

    if (widget.shrinkWrap) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: children,
      );
    }

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 4, 20, 40),
      children: children,
    );
  }

  Widget _groupTitle(BuildContext context, String title, IconData icon, int count) {
    return Row(
      children: [
        Icon(icon, size: 17, color: AppColors.gold),
        const SizedBox(width: 7),
        Text(
          title,
          style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
        ),
        const SizedBox(width: 6),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 1),
          decoration: BoxDecoration(
            color: AppColors.gold.withValues(alpha: 0.16),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Text(
            '$count',
            style: const TextStyle(fontSize: 10.5, fontWeight: FontWeight.w700, color: AppColors.gold),
          ),
        ),
      ],
    );
  }
}
