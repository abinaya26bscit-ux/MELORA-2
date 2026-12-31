import 'package:material_ui/material_ui.dart';

import '../models/folk_models.dart';
import '../providers/melora_controller.dart';
import '../services/folk_catalog.dart';
import '../theme/app_colors.dart';
import 'folk_photo.dart';
import 'now_playing_sheet.dart';

/// Shared interactive Artist Profile modal bottom sheet.
Future<void> showFeaturedArtistSheet(
  BuildContext context,
  MeloraController controller,
  FeaturedArtist artist,
) async {
  final track = FolkCatalog.trackById(artist.featuredTrackId);
  await showModalBottomSheet<void>(
    context: context,
    showDragHandle: true,
    isScrollControlled: true,
    backgroundColor: Theme.of(context).colorScheme.surface,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
    ),
    builder: (ctx) => Padding(
      padding: const EdgeInsets.fromLTRB(20, 4, 20, 28),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(22),
            child: SizedBox(
              height: 190,
              width: double.infinity,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  FolkPhoto(
                    assetPath: artist.imagePath,
                    fallbackColor: artist.accentColor,
                    fallbackIcon: artist.icon,
                  ),
                  Container(
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [Colors.transparent, Color(0xCC200B33)],
                      ),
                    ),
                  ),
                  Positioned(
                    left: 16,
                    bottom: 14,
                    right: 16,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          artist.traditionName.toUpperCase(),
                          style: const TextStyle(
                            color: AppColors.goldBright,
                            fontSize: 10.5,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 1.2,
                          ),
                        ),
                        Text(
                          artist.name,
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
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              Chip(
                avatar: const Icon(Icons.location_on_outlined, size: 15, color: AppColors.gold),
                label: Text(artist.state),
              ),
              Chip(
                avatar: const Icon(Icons.music_note_outlined, size: 15, color: AppColors.gold),
                label: Text(artist.signatureInstrument),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(artist.bio, style: Theme.of(context).textTheme.bodyLarge),
          const SizedBox(height: 18),
          if (track != null)
            FilledButton.icon(
              onPressed: () {
                Navigator.pop(ctx);
                controller.playTrack(track, queue: FolkCatalog.tracks);
                showNowPlayingSheet(context);
              },
              icon: const Icon(Icons.play_arrow_rounded),
              label: Text('Play "${track.title}"'),
              style: FilledButton.styleFrom(minimumSize: const Size(double.infinity, 50)),
            ),
        ],
      ),
    ),
  );
}
