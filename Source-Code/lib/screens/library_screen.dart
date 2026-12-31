import 'package:material_ui/material_ui.dart';

import '../providers/melora_controller.dart';
import '../screens/favorites_collection_screen.dart';
import '../screens/festival_detail_screen.dart';
import '../screens/instrument_detail_screen.dart';
import '../screens/playlist_detail_screen.dart';
import '../screens/state_culture_screen.dart';
import '../screens/tradition_detail_screen.dart';
import '../services/favorites_lookup.dart';
import '../services/folk_catalog.dart';
import '../services/melora_strings.dart';
import '../theme/app_colors.dart';
import '../widgets/folk_cards.dart';
import '../widgets/now_playing_sheet.dart';
import '../widgets/section_header.dart';

class LibraryScreen extends StatelessWidget {
  const LibraryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = MeloraScope.of(context);
    final colors = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final favTracks = controller.favoriteTracks;
    final favTraditions = controller.favoriteTraditions;
    final favInstruments = controller.favoriteInstruments;
    final favFestivals = controller.favoriteFestivals;
    final totalSaved =
        favTracks.length + favTraditions.length + favInstruments.length + favFestivals.length;

    return Scaffold(
      appBar: AppBar(
        title: Text(controller.strings.myLibrary),
        actions: [
          IconButton(
            onPressed: () => _showSettingsSheet(context, controller),
            icon: const Icon(Icons.tune_rounded),
            tooltip: 'Appearance & settings',
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 10, 20, 40),
        children: [

          // Stats overview banner
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              gradient: AppColors.royalHeroGradient,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: AppColors.goldBright.withValues(alpha: 0.45)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _statItem('$totalSaved', 'Saved'),
                _vDivider(),
                _statItem('${controller.playlists.length}', 'Playlists'),
                _vDivider(),
                _statItem('${controller.totalPlays}', 'Plays'),
                _vDivider(),
                _statItem('${controller.bestQuizScore}/10', 'Quiz Best'),
              ],
            ),
          ),
          const SizedBox(height: 18),

          // Language Selector Card (English / தமிழ் — persisted across restarts)
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.translate_rounded, color: AppColors.gold, size: 20),
                      const SizedBox(width: 8),
                      Text(
                        controller.strings.languageTitle,
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    controller.strings.languageSubtitle,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 10,
                    children: [
                      ChoiceChip(
                        label: Text(controller.strings.englishLabel),
                        selected: !controller.isTamil,
                        onSelected: (_) => controller.setLanguage('en'),
                      ),
                      ChoiceChip(
                        label: Text(controller.strings.tamilLabel),
                        selected: controller.isTamil,
                        onSelected: (_) => controller.setLanguage('ta'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          if (controller.recentlyViewedItems.isNotEmpty) ...[
            const SizedBox(height: 20),
            SectionHeader(
              title: controller.strings.recentlyViewed,
              subtitle: controller.strings.recentlyViewedSubtitle,
              actionLabel: controller.strings.clear,
              onAction: controller.clearRecentlyViewed,
            ),
            const SizedBox(height: 10),
            ...controller.recentlyViewedItems.take(6).map(
              (item) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Card(
                  child: ListTile(
                    leading: Icon(
                      switch (item.kind) {
                        'state' => Icons.map_outlined,
                        'instrument' => Icons.music_note_rounded,
                        'tradition' => Icons.auto_awesome_outlined,
                        _ => Icons.history_rounded,
                      },
                      color: AppColors.gold,
                    ),
                    title: Text(item.title, maxLines: 1, overflow: TextOverflow.ellipsis),
                    subtitle: item.subtitle.isNotEmpty
                        ? Text(item.subtitle, maxLines: 1, overflow: TextOverflow.ellipsis)
                        : null,
                    trailing: const Icon(Icons.chevron_right_rounded, color: AppColors.gold),
                    onTap: () => _openRecent(context, item),
                  ),
                ),
              ),
            ),
          ],
          const SizedBox(height: 24),

          // Custom Playlists
          SectionHeader(
            title: 'Playlists',
            subtitle: 'Organize folk sounds for every mood',
            actionLabel: 'New',
            onAction: () => _showCreatePlaylistDialog(context, controller),
          ),
          const SizedBox(height: 12),
          if (controller.playlists.isEmpty)
            _EmptyHintCard(
              icon: Icons.queue_music,
              message: 'No playlists yet. Tap "New" to curate your own folk mix.',
            )
          else
            ...controller.playlists.map(
              (playlist) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Card(
                  child: ListTile(
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
                    contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                    leading: Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        gradient: AppColors.goldAccentGradient,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: const Icon(Icons.library_music_rounded, color: AppColors.purpleDeep),
                    ),
                    title: Text(
                      playlist.name,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                    ),
                    subtitle: Text(
                      '${playlist.trackIds.length} tracks${playlist.description.isNotEmpty ? ' • ${playlist.description}' : ''}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    trailing: const Icon(Icons.chevron_right_rounded, color: AppColors.gold),
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => PlaylistDetailScreen(playlistId: playlist.id),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          const SizedBox(height: 22),

          // Saved Favorites
          SectionHeader(
            title: 'Saved Favorites',
            subtitle: '$totalSaved items saved offline',
            actionLabel: 'Open Collection',
            onAction: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => const FavoritesCollectionScreen(),
              ),
            ),
          ),
          const SizedBox(height: 12),
          if (totalSaved == 0)
            const _EmptyHintCard(
              icon: Icons.favorite_border,
              message: 'Tap the heart or bookmark icons anywhere in MELORA to build your heritage collection.',
            )
          else ...[
            if (favTracks.isNotEmpty) ...[
              _subLabel(context, 'TRACKS (${favTracks.length})'),
              const SizedBox(height: 8),
              ...favTracks.map(
                (t) => Padding(
                  padding: const EdgeInsets.only(bottom: 9),
                  child: TrackTileCard(
                    track: t,
                    onTap: () {
                      controller.playTrack(t, queue: favTracks);
                      showNowPlayingSheet(context);
                    },
                  ),
                ),
              ),
              const SizedBox(height: 10),
            ],
            if (favTraditions.isNotEmpty) ...[
              _subLabel(context, 'TRADITIONS (${favTraditions.length})'),
              const SizedBox(height: 8),
              ...favTraditions.map(
                (tr) => Padding(
                  padding: const EdgeInsets.only(bottom: 9),
                  child: TraditionListCard(
                    tradition: tr,
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => TraditionDetailScreen(tradition: tr),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 10),
            ],
            if (favInstruments.isNotEmpty) ...[
              _subLabel(context, 'INSTRUMENTS (${favInstruments.length})'),
              const SizedBox(height: 8),
              ...favInstruments.map(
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
              const SizedBox(height: 10),
            ],
            if (favFestivals.isNotEmpty) ...[
              _subLabel(context, 'FESTIVALS (${favFestivals.length})'),
              const SizedBox(height: 8),
              ...favFestivals.map(
                (f) => Padding(
                  padding: const EdgeInsets.only(bottom: 9),
                  child: FestivalCard(
                    festival: f,
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => FestivalDetailScreen(festival: f),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ],
          const SizedBox(height: 22),

          // Recently Played
          if (controller.recentlyPlayedTracks.isNotEmpty) ...[
            SectionHeader(
              title: 'Recently Played',
              subtitle: 'Jump back into your last listening session',
              actionLabel: 'Clear',
              onAction: () {
                controller.clearRecentlyPlayed();
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Listening history cleared')),
                );
              },
            ),
            const SizedBox(height: 10),
            ...controller.recentlyPlayedTracks.take(4).map(
                  (track) => Padding(
                    padding: const EdgeInsets.only(bottom: 9),
                    child: TrackTileCard(
                      track: track,
                      onTap: () {
                        controller.playTrack(track, queue: controller.recentlyPlayedTracks);
                        showNowPlayingSheet(context);
                      },
                    ),
                  ),
                ),
            const SizedBox(height: 20),
          ],

          // Personal Heritage Journal Notes
          SectionHeader(
            title: 'Cultural Journal',
            subtitle: 'Capture reflections, lyrics & festival notes',
            actionLabel: 'Add',
            onAction: () => _showAddNoteDialog(context, controller),
          ),
          const SizedBox(height: 12),
          if (controller.notes.isEmpty)
            const _EmptyHintCard(
              icon: Icons.edit_note_rounded,
              message: 'No notes yet. Jot down favorite ragas, proverbs, or concert memories.',
            )
          else
            ...controller.notes.map(
              (note) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Card(
                  color: isDark ? null : AppColors.creamParchment.withValues(alpha: 0.7),
                  child: Padding(
                    padding: const EdgeInsets.all(15),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                note.title,
                                style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
                              ),
                              const SizedBox(height: 4),
                              Text(note.body, style: Theme.of(context).textTheme.bodyMedium),
                              const SizedBox(height: 6),
                              Text(
                                note.createdAtIso,
                                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                      color: colors.primary,
                                      fontWeight: FontWeight.w600,
                                    ),
                              ),
                            ],
                          ),
                        ),
                        IconButton(
                          onPressed: () => controller.deleteNote(note.id),
                          icon: const Icon(Icons.delete_outline, size: 19),
                          tooltip: 'Delete note',
                        ),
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

  void _openRecent(BuildContext context, RecentlyViewedEntry item) {
    if (item.kind == 'state') {
      final st = FolkCatalog.popularStates.where((s) => s.name == item.id).firstOrNull;
      if (st != null) {
        Navigator.of(context).push(
          MaterialPageRoute<void>(builder: (_) => StateCultureScreen(state: st)),
        );
      }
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

  Widget _statItem(String value, String label) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            fontFamily: 'serif',
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: AppColors.goldBright,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: TextStyle(fontSize: 11, color: AppColors.cream.withValues(alpha: 0.8)),
        ),
      ],
    );
  }

  Widget _vDivider() => Container(
        width: 1,
        height: 28,
        color: AppColors.goldBright.withValues(alpha: 0.25),
      );

  Widget _subLabel(BuildContext context, String label) {
    return Text(
      label,
      style: Theme.of(context).textTheme.labelSmall?.copyWith(
            color: Theme.of(context).brightness == Brightness.dark
                ? AppColors.goldBright
                : AppColors.goldDeep,
          ),
    );
  }

  Future<void> _showCreatePlaylistDialog(BuildContext context, MeloraController controller) async {
    final nameController = TextEditingController();
    final descController = TextEditingController();
    await showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('New Playlist'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameController,
              autofocus: true,
              decoration: const InputDecoration(
                labelText: 'Playlist name',
                hintText: 'e.g., Monsoon Ballads',
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: descController,
              decoration: const InputDecoration(
                labelText: 'Short note (optional)',
                hintText: 'Mood or region theme',
              ),
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
          FilledButton(
            onPressed: () {
              final name = nameController.text.trim();
              if (name.isEmpty) return;
              controller.createPlaylist(name, description: descController.text);
              Navigator.pop(ctx);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Created playlist "$name"')),
              );
            },
            child: const Text('Create'),
          ),
        ],
      ),
    );
    nameController.dispose();
    descController.dispose();
  }

  Future<void> _showAddNoteDialog(BuildContext context, MeloraController controller) async {
    final titleController = TextEditingController();
    final bodyController = TextEditingController();
    await showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('New Journal Note'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: titleController,
              autofocus: true,
              decoration: const InputDecoration(
                labelText: 'Title',
                hintText: 'e.g., Notes on Rupak Tala',
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: bodyController,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: 'Reflection',
                hintText: 'Write lyrics, feelings, or cultural facts...',
              ),
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
          FilledButton(
            onPressed: () {
              if (titleController.text.trim().isEmpty && bodyController.text.trim().isEmpty) return;
              controller.addNote(titleController.text, bodyController.text);
              Navigator.pop(ctx);
            },
            child: const Text('Save Note'),
          ),
        ],
      ),
    );
    titleController.dispose();
    bodyController.dispose();
  }

  Future<void> _showSettingsSheet(BuildContext context, MeloraController controller) async {
    await showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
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
            Text('Appearance & Preferences', style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 6),
            Text('Choose your preferred MELORA palette.', style: Theme.of(context).textTheme.bodyMedium),
            const SizedBox(height: 16),
            SegmentedButton<ThemeMode>(
              segments: const [
                ButtonSegment(value: ThemeMode.light, icon: Icon(Icons.wb_sunny_outlined), label: Text('Cream')),
                ButtonSegment(value: ThemeMode.dark, icon: Icon(Icons.dark_mode_outlined), label: Text('Royal Night')),
                ButtonSegment(value: ThemeMode.system, icon: Icon(Icons.smartphone), label: Text('System')),
              ],
              selected: {controller.themeMode},
              onSelectionChanged: (modes) {
                controller.setThemeMode(modes.first);
                Navigator.pop(ctx);
              },
            ),
            const SizedBox(height: 20),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.info_outline, color: AppColors.gold),
              title: const Text('MELORA v1.0.0'),
              subtitle: const Text('Offline-first Indian folk music & culture companion'),
            ),
          ],
        ),
      ),
    );
  }
}

class _EmptyHintCard extends StatelessWidget {
  const _EmptyHintCard({required this.icon, required this.message});

  final IconData icon;
  final String message;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Row(
          children: [
            Icon(icon, color: AppColors.gold, size: 28),
            const SizedBox(width: 14),
            Expanded(
              child: Text(message, style: Theme.of(context).textTheme.bodyMedium),
            ),
          ],
        ),
      ),
    );
  }
}
