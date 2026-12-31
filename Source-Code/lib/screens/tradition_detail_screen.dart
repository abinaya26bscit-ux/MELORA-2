import 'package:material_ui/material_ui.dart';

import '../models/folk_models.dart';
import '../providers/melora_controller.dart';
import '../services/folk_catalog.dart';
import '../theme/app_colors.dart';
import '../widgets/folk_art_disc.dart';
import '../widgets/folk_cards.dart';
import '../widgets/gold_divider.dart';
import '../widgets/mandala_painter.dart';
import '../widgets/now_playing_sheet.dart';
import '../widgets/section_header.dart';
import 'instrument_detail_screen.dart';

class TraditionDetailScreen extends StatelessWidget {
  const TraditionDetailScreen({super.key, required this.tradition});

  final FolkTradition tradition;

  @override
  Widget build(BuildContext context) {
    final controller = MeloraScope.of(context);
    final isFav = controller.isFavorite('trad_${tradition.id}');
    final tracks = FolkCatalog.tracksForTradition(tradition.id);
    final instruments = FolkCatalog.instrumentsForTradition(tradition);

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 250,
            pinned: true,
            backgroundColor: AppColors.purpleDeep,
            foregroundColor: AppColors.cream,
            actions: [
              IconButton(
                onPressed: () => controller.toggleFavorite('trad_${tradition.id}'),
                icon: Icon(
                  isFav ? Icons.bookmark : Icons.bookmark_border,
                  color: isFav ? AppColors.goldBright : AppColors.cream,
                ),
                tooltip: isFav ? 'Remove bookmark' : 'Bookmark tradition',
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      tradition.accentColor,
                      AppColors.purpleDeep,
                    ],
                  ),
                ),
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Positioned(
                      right: -45,
                      top: -20,
                      child: SizedBox(
                        width: 220,
                        height: 220,
                        child: CustomPaint(
                          painter: MandalaPainter(
                            color: AppColors.goldBright,
                            opacity: 0.24,
                            petals: 14,
                          ),
                        ),
                      ),
                    ),
                    SafeArea(
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(20, 46, 20, 20),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            FolkArtDisc(
                              icon: tradition.icon,
                              primaryColor: tradition.accentColor,
                              size: 86,
                              petals: 12,
                            ),
                            const SizedBox(height: 12),
                            Text(
                              tradition.name,
                              style: const TextStyle(
                                fontFamily: 'serif',
                                fontSize: 26,
                                fontWeight: FontWeight.w700,
                                color: AppColors.cream,
                              ),
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: 4),
                            Text(
                              '${tradition.state} • ${tradition.region} India',
                              style: const TextStyle(
                                color: AppColors.goldBright,
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 40),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    _pill(context, Icons.category_outlined, tradition.category),
                    _pill(context, Icons.mood_outlined, tradition.mood),
                    _pill(context, Icons.history_edu_outlined, tradition.era),
                  ],
                ),
                const SizedBox(height: 18),
                Text(
                  tradition.description,
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
                const GoldDivider(),
                _infoBlock(context, 'Cultural Significance', tradition.culturalSignificance),
                const SizedBox(height: 14),
                Row(
                  children: [
                    Expanded(
                      child: _metaCard(context, 'COMMUNITY', tradition.community, Icons.groups_outlined),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _metaCard(context, 'RHYTHM', tradition.signatureRhythm, Icons.graphic_eq),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                _metaCard(context, 'OCCASIONS & SETTINGS', tradition.occasion, Icons.calendar_today_outlined),
                if (tracks.isNotEmpty) ...[
                  const SizedBox(height: 24),
                  const SectionHeader(title: 'Featured Recordings', subtitle: 'Tap to open the preview player'),
                  const SizedBox(height: 12),
                  ...tracks.map(
                    (track) => Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: TrackTileCard(
                        track: track,
                        onTap: () {
                          controller.playTrack(track, queue: tracks);
                          showNowPlayingSheet(context);
                        },
                      ),
                    ),
                  ),
                ],
                if (instruments.isNotEmpty) ...[
                  const SizedBox(height: 22),
                  const SectionHeader(title: 'Signature Instruments'),
                  const SizedBox(height: 12),
                  ...instruments.map(
                    (instrument) => Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: InstrumentListCard(
                        instrument: instrument,
                        onTap: () => Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (_) => InstrumentDetailScreen(instrument: instrument),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ]),
            ),
          ),
        ],
      ),
    );
  }

  Widget _pill(BuildContext context, IconData icon, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.primaryContainer.withValues(alpha: 0.6),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.gold.withValues(alpha: 0.35)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 15, color: Theme.of(context).colorScheme.primary),
          const SizedBox(width: 6),
          Text(
            label,
            style: Theme.of(context).textTheme.labelLarge?.copyWith(fontSize: 12),
          ),
        ],
      ),
    );
  }

  Widget _infoBlock(BuildContext context, String title, String body) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
        const SizedBox(height: 6),
        Text(body, style: Theme.of(context).textTheme.bodyLarge),
      ],
    );
  }

  Widget _metaCard(BuildContext context, String label, String value, IconData icon) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, size: 15, color: AppColors.gold),
                const SizedBox(width: 6),
                Text(label, style: Theme.of(context).textTheme.labelSmall),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              value,
              style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
            ),
          ],
        ),
      ),
    );
  }
}
