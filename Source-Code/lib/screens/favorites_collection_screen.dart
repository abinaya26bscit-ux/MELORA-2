import 'package:material_ui/material_ui.dart';

import '../providers/melora_controller.dart';
import '../theme/app_colors.dart';
import '../widgets/folk_cards.dart';
import '../widgets/now_playing_sheet.dart';
import 'instrument_detail_screen.dart';

/// Separate persistent Favorites Collection page showing all hearted folk songs
/// and instruments across every Indian state, backed by SharedPreferences.
class FavoritesCollectionScreen extends StatelessWidget {
  const FavoritesCollectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = MeloraScope.of(context);
    final favTracks = controller.favoriteTracks;
    final favInstruments = controller.favoriteInstruments;
    final total = favTracks.length + favInstruments.length;

    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: Text(controller.strings.myFavorites),
          actions: [
            if (favTracks.isNotEmpty)
              TextButton.icon(
                onPressed: () {
                  controller.playTrack(favTracks.first, queue: favTracks);
                  showNowPlayingSheet(context);
                },
                icon: const Icon(Icons.play_arrow_rounded, color: AppColors.gold),
                label: const Text(
                  'Play All',
                  style: TextStyle(color: AppColors.gold, fontWeight: FontWeight.w700),
                ),
              ),
          ],
          bottom: TabBar(
            indicatorColor: AppColors.gold,
            indicatorWeight: 3,
            labelColor: AppColors.gold,
            tabs: [
              Tab(text: 'All ($total)'),
              Tab(text: 'Songs (${favTracks.length})'),
              Tab(text: 'Instruments (${favInstruments.length})'),
            ],
          ),
        ),
        body: total == 0
            ? Center(
                child: Padding(
                  padding: const EdgeInsets.all(32),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.favorite_border_rounded,
                        size: 64,
                        color: AppColors.gold.withValues(alpha: 0.72),
                      ),
                      const SizedBox(height: 14),
                      Text(
                        'Your Favorites Collection is Empty',
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Tap the heart icon on any folk song or instrument to save it here — even after you close the app.',
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(height: 1.45),
                      ),
                    ],
                  ),
                ),
              )
            : TabBarView(
                children: [
                  // ALL TAB
                  ListView(
                    padding: const EdgeInsets.fromLTRB(20, 16, 20, 100),
                    children: [
                      if (favTracks.isNotEmpty) ...[
                        _sectionTitle(context, 'FAVORITE SONGS (${favTracks.length})'),
                        const SizedBox(height: 8),
                        for (final t in favTracks) ...[
                          TrackTileCard(
                            track: t,
                            onTap: () {
                              controller.playTrack(t, queue: favTracks);
                              showNowPlayingSheet(context);
                            },
                          ),
                          const SizedBox(height: 10),
                        ],
                        const SizedBox(height: 10),
                      ],
                      if (favInstruments.isNotEmpty) ...[
                        _sectionTitle(context, 'FAVORITE INSTRUMENTS (${favInstruments.length})'),
                        const SizedBox(height: 8),
                        for (final inst in favInstruments) ...[
                          InstrumentListCard(
                            instrument: inst,
                            onTap: () => Navigator.of(context).push(
                              MaterialPageRoute<void>(
                                builder: (_) => InstrumentDetailScreen(instrument: inst),
                              ),
                            ),
                          ),
                          const SizedBox(height: 10),
                        ],
                      ],
                    ],
                  ),
                  // SONGS TAB
                  favTracks.isEmpty
                      ? const _EmptyTabNotice(
                          icon: Icons.music_note_outlined,
                          message: 'No favorite songs yet. Tap the heart on any folk song to save it.',
                        )
                      : ListView.separated(
                          padding: const EdgeInsets.fromLTRB(20, 16, 20, 100),
                          itemCount: favTracks.length,
                          separatorBuilder: (_, __) => const SizedBox(height: 10),
                          itemBuilder: (context, index) {
                            final t = favTracks[index];
                            return TrackTileCard(
                              track: t,
                              onTap: () {
                                controller.playTrack(t, queue: favTracks);
                                showNowPlayingSheet(context);
                              },
                            );
                          },
                        ),
                  // INSTRUMENTS TAB
                  favInstruments.isEmpty
                      ? const _EmptyTabNotice(
                          icon: Icons.queue_music_outlined,
                          message:
                              'No favorite instruments yet. Tap the heart on any instrument card or detail page.',
                        )
                      : ListView.separated(
                          padding: const EdgeInsets.fromLTRB(20, 16, 20, 100),
                          itemCount: favInstruments.length,
                          separatorBuilder: (_, __) => const SizedBox(height: 10),
                          itemBuilder: (context, index) {
                            final inst = favInstruments[index];
                            return InstrumentListCard(
                              instrument: inst,
                              onTap: () => Navigator.of(context).push(
                                MaterialPageRoute<void>(
                                  builder: (_) => InstrumentDetailScreen(instrument: inst),
                                ),
                              ),
                            );
                          },
                        ),
                ],
              ),
      ),
    );
  }

  Widget _sectionTitle(BuildContext context, String label) {
    return Text(
      label,
      style: Theme.of(context).textTheme.labelSmall?.copyWith(
            color: AppColors.gold,
            fontWeight: FontWeight.w800,
            letterSpacing: 1.0,
          ),
    );
  }
}

class _EmptyTabNotice extends StatelessWidget {
  const _EmptyTabNotice({required this.icon, required this.message});

  final IconData icon;
  final String message;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 48, color: AppColors.gold.withValues(alpha: 0.7)),
            const SizedBox(height: 10),
            Text(
              message,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ],
        ),
      ),
    );
  }
}
