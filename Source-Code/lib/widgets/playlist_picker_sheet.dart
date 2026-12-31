import 'package:material_ui/material_ui.dart';

import '../models/folk_models.dart';
import '../providers/melora_controller.dart';
import '../theme/app_colors.dart';

/// Opens a bottom sheet letting the user add a track to an existing or new playlist.
Future<void> showPlaylistPickerSheet(BuildContext context, FolkTrack track) async {
  await showModalBottomSheet<void>(
    context: context,
    showDragHandle: true,
    isScrollControlled: true,
    backgroundColor: Theme.of(context).colorScheme.surface,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
    ),
    builder: (sheetContext) => _PlaylistPickerContent(track: track),
  );
}

class _PlaylistPickerContent extends StatefulWidget {
  const _PlaylistPickerContent({required this.track});

  final FolkTrack track;

  @override
  State<_PlaylistPickerContent> createState() => _PlaylistPickerContentState();
}

class _PlaylistPickerContentState extends State<_PlaylistPickerContent> {
  final TextEditingController _nameController = TextEditingController();
  bool _creating = false;

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final controller = MeloraScope.of(context);
    final colors = Theme.of(context).colorScheme;
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;

    return Padding(
      padding: EdgeInsets.fromLTRB(20, 4, 20, 24 + bottomInset),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Save to Collection', style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: 4),
          Text(
            widget.track.title,
            style: Theme.of(context).textTheme.bodyMedium,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 16),
          if (_creating) ...[
            TextField(
              controller: _nameController,
              autofocus: true,
              decoration: const InputDecoration(
                labelText: 'New playlist name',
                hintText: 'e.g., Monsoon Folk Journeys',
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                TextButton(
                  onPressed: () => setState(() => _creating = false),
                  child: const Text('Cancel'),
                ),
                const Spacer(),
                FilledButton(
                  onPressed: () {
                    final name = _nameController.text.trim();
                    if (name.isEmpty) return;
                    controller.createPlaylist(name, description: 'Curated in MELORA');
                    final created = controller.playlists.first;
                    controller.addTrackToPlaylist(created.id, widget.track.id);
                    Navigator.of(context).pop();
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Added to "$name"')),
                    );
                  },
                  child: const Text('Create & Add'),
                ),
              ],
            ),
          ] else ...[
            OutlinedButton.icon(
              onPressed: () => setState(() => _creating = true),
              icon: const Icon(Icons.add),
              label: const Text('Create new playlist'),
              style: OutlinedButton.styleFrom(
                minimumSize: const Size(double.infinity, 48),
              ),
            ),
            const SizedBox(height: 12),
            if (controller.playlists.isEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 16),
                child: Text(
                  'No playlists yet. Create your first cultural mix above.',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              )
            else
              Flexible(
                child: ListView.separated(
                  shrinkWrap: true,
                  itemCount: controller.playlists.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 8),
                  itemBuilder: (context, index) {
                    final playlist = controller.playlists[index];
                    final alreadyAdded = playlist.trackIds.contains(widget.track.id);
                    return Material(
                      color: colors.surfaceContainerHighest.withValues(alpha: 0.55),
                      borderRadius: BorderRadius.circular(16),
                      child: ListTile(
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                        leading: Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: AppColors.purpleRoyal.withValues(alpha: 0.14),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(
                            alreadyAdded ? Icons.check_circle : Icons.queue_music,
                            color: alreadyAdded ? AppColors.gold : colors.primary,
                          ),
                        ),
                        title: Text(playlist.name, style: Theme.of(context).textTheme.titleSmall),
                        subtitle: Text('${playlist.trackIds.length} tracks'),
                        trailing: Text(
                          alreadyAdded ? 'Saved' : 'Add',
                          style: TextStyle(
                            color: alreadyAdded ? AppColors.gold : colors.primary,
                            fontWeight: FontWeight.w700,
                            fontSize: 12.5,
                          ),
                        ),
                        onTap: () {
                          if (alreadyAdded) {
                            controller.removeTrackFromPlaylist(playlist.id, widget.track.id);
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text('Removed from "${playlist.name}"')),
                            );
                          } else {
                            controller.addTrackToPlaylist(playlist.id, widget.track.id);
                            Navigator.of(context).pop();
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text('Added to "${playlist.name}"')),
                            );
                          }
                        },
                      ),
                    );
                  },
                ),
              ),
          ],
        ],
      ),
    );
  }
}
