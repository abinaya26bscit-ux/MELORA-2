import 'package:material_ui/material_ui.dart';

import '../models/folk_models.dart';
import '../providers/melora_controller.dart';
import '../services/folk_catalog.dart';
import '../theme/app_colors.dart';
import '../widgets/folk_art_disc.dart';
import '../widgets/folk_cards.dart';
import '../widgets/gold_divider.dart';
import '../widgets/section_header.dart';
import 'tradition_detail_screen.dart';

class InstrumentDetailScreen extends StatelessWidget {
  const InstrumentDetailScreen({super.key, required this.instrument});

  final FolkInstrument instrument;

  @override
  Widget build(BuildContext context) {
    final controller = MeloraScope.of(context);
    final isFav = controller.isFavorite('inst_${instrument.id}');
    final traditions = FolkCatalog.traditionsForInstrument(instrument);

    return Scaffold(
      appBar: AppBar(
        title: Text(instrument.name),
        actions: [
          IconButton(
            onPressed: () => controller.toggleFavorite('inst_${instrument.id}'),
            icon: Icon(
              isFav ? Icons.bookmark : Icons.bookmark_border,
              color: isFav ? AppColors.gold : null,
            ),
            tooltip: 'Bookmark instrument',
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 10, 20, 40),
        children: [
          // Medallion header card
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [instrument.accentColor, AppColors.purpleDeep],
              ),
              borderRadius: BorderRadius.circular(28),
              border: Border.all(color: AppColors.goldBright.withValues(alpha: 0.5)),
            ),
            child: Column(
              children: [
                FolkArtDisc(
                  icon: instrument.icon,
                  primaryColor: instrument.accentColor,
                  size: 112,
                  petals: 14,
                ),
                const SizedBox(height: 16),
                Text(
                  instrument.name,
                  style: const TextStyle(
                    fontFamily: 'serif',
                    fontSize: 28,
                    fontWeight: FontWeight.w700,
                    color: AppColors.cream,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  instrument.family,
                  style: const TextStyle(
                    color: AppColors.goldBright,
                    fontSize: 13.5,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  instrument.states,
                  style: TextStyle(color: AppColors.cream.withValues(alpha: 0.85), fontSize: 12.5),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Text(instrument.description, style: Theme.of(context).textTheme.bodyLarge),
          const GoldDivider(),

          // Acoustic Profile Bars
          Text('Acoustic Profile', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
          const SizedBox(height: 12),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  _profileBar(context, 'Pitch Range', instrument.pitchProfile),
                  const SizedBox(height: 12),
                  _profileBar(context, 'Resonance', instrument.resonanceProfile),
                  const SizedBox(height: 12),
                  _profileBar(context, 'Rhythmic Drive', instrument.tempoRole),
                  const SizedBox(height: 12),
                  _profileBar(context, 'Portability', instrument.portability),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),

          _detailCard(context, 'MATERIALS & CRAFT', instrument.materials, Icons.handyman_outlined),
          const SizedBox(height: 12),
          _detailCard(context, 'HOW IT IS PLAYED', instrument.playingTechnique, Icons.touch_app_outlined),

          if (traditions.isNotEmpty) ...[
            const SizedBox(height: 24),
            const SectionHeader(title: 'Heard In'),
            const SizedBox(height: 12),
            ...traditions.map(
              (t) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: TraditionListCard(
                  tradition: t,
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => TraditionDetailScreen(tradition: t),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _profileBar(BuildContext context, String label, double value) {
    final percent = (value * 100).round();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label, style: Theme.of(context).textTheme.titleSmall),
            Text(
              '$percent%',
              style: const TextStyle(color: AppColors.gold, fontWeight: FontWeight.w700, fontSize: 12.5),
            ),
          ],
        ),
        const SizedBox(height: 6),
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: LinearProgressIndicator(
            value: value.clamp(0.0, 1.0),
            minHeight: 8,
            backgroundColor: Theme.of(context).colorScheme.surfaceContainerHighest,
            valueColor: const AlwaysStoppedAnimation<Color>(AppColors.gold),
          ),
        ),
      ],
    );
  }

  Widget _detailCard(BuildContext context, String label, String body, IconData icon) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, size: 16, color: AppColors.gold),
                const SizedBox(width: 7),
                Text(label, style: Theme.of(context).textTheme.labelSmall),
              ],
            ),
            const SizedBox(height: 8),
            Text(body, style: Theme.of(context).textTheme.bodyLarge),
          ],
        ),
      ),
    );
  }
}
