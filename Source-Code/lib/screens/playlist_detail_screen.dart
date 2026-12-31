import 'package:material_ui/material_ui.dart';

import '../models/folk_models.dart';
import '../providers/melora_controller.dart';
import '../services/folk_catalog.dart';
import '../theme/app_colors.dart';
import '../widgets/folk_cards.dart';
import '../widgets/now_playing_sheet.dart';

class PlaylistDetailScreen extends StatelessWidget {
  const PlaylistDetailScreen({super.key, required this.playlistId});

  final String playlistId;

  @override
  Widget build(BuildContext context) {
    final controller = MeloraScope.of(context);
    UserPlaylist? playlist;
    for (final p in controller.playlists) {
      if (p.id == playlistId) {
        playlist = p;
        break;
      }
    }

    if (playlist == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Playlist')),
        body: const Center(child: Text('Playlist not found')),
      );
    }

    final currentPlaylist = playlist;
    final tracks = currentPlaylist.trackIds
        .map(FolkCatalog.trackById)
        .whereType<FolkTrack>()
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(currentPlaylist.name),
        actions: [
          IconButton(
            onPressed: () {
              controller.deletePlaylist(currentPlaylist.id);
              Navigator.of(context).pop();
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Deleted "${currentPlaylist.name}"')),
              );
            },
            icon: const Icon(Icons.delete_outline),
            tooltip: 'Delete playlist',
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 40),
        children: [
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              gradient: AppColors.royalHeroGradient,
              borderRadius: BorderRadius.circular(26),
              border: Border.all(color: AppColors.goldBright.withValues(alpha: 0.5)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  currentPlaylist.name,
                  style: const TextStyle(
                    fontFamily: 'serif',
                    fontSize: 25,
                    fontWeight: FontWeight.w700,
                    color: AppColors.cream,
                  ),
                ),
                if (currentPlaylist.description.isNotEmpty) ...[
                  const SizedBox(height: 6),
                  Text(
                    currentPlaylist.description,
                    style: TextStyle(color: AppColors.cream.withValues(alpha: 0.85)),
                  ),
                ],
                const SizedBox(height: 14),
                Row(
                  children: [
                    Text(
                      '${tracks.length} tracks',
                      style: const TextStyle(
                        color: AppColors.goldBright,
                        fontWeight: FontWeight.w700,
                        fontSize: 13,
                      ),
                    ),
                    const Spacer(),
                    if (tracks.isNotEmpty)
                      ElevatedButton.icon(
                        onPressed: () {
                          controller.playTrack(tracks.first, queue: tracks);
                          showNowPlayingSheet(context);
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.goldBright,
                          foregroundColor: AppColors.purpleDeep,
                        ),
                        icon: const Icon(Icons.play_arrow_rounded),
                        label: const Text('Play All'),
                      ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          if (tracks.isEmpty)
            Card(
              child: Padding(
                padding: const EdgeInsets.all(22),
                child: Column(
                  children: [
                    const Icon(Icons.library_music_outlined, size: 42, color: AppColors.gold),
                    const SizedBox(height: 10),
                    Text(
                      'This collection is empty',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Open any song’s player sheet and tap the playlist icon to add folk tracks here.',
                      style: Theme.of(context).textTheme.bodyMedium,
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            )
          else
            ...tracks.map(
              (track) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: TrackTileCard(
                  track: track,
                  onTap: () {
                    controller.playTrack(track, queue: tracks);
                    showNowPlayingSheet(context);
                  },
                  trailing: IconButton(
                    onPressed: () =>
                        controller.removeTrackFromPlaylist(currentPlaylist.id, track.id),
                    icon: const Icon(Icons.remove_circle_outline, color: AppColors.gold),
                    tooltip: 'Remove from playlist',
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
