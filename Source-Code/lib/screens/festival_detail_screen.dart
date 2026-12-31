import 'package:material_ui/material_ui.dart';

import '../models/folk_models.dart';
import '../providers/melora_controller.dart';
import '../theme/app_colors.dart';
import '../widgets/gold_divider.dart';
import '../widgets/mandala_painter.dart';

class FestivalDetailScreen extends StatelessWidget {
  const FestivalDetailScreen({super.key, required this.festival});

  final FolkFestival festival;

  @override
  Widget build(BuildContext context) {
    final controller = MeloraScope.of(context);
    final isFav = controller.isFavorite('fest_${festival.id}');

    return Scaffold(
      appBar: AppBar(
        title: Text(festival.name),
        actions: [
          IconButton(
            onPressed: () => controller.toggleFavorite('fest_${festival.id}'),
            icon: Icon(
              isFav ? Icons.bookmark : Icons.bookmark_border,
              color: isFav ? AppColors.gold : null,
            ),
            tooltip: 'Bookmark festival',
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 10, 20, 40),
        children: [
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [festival.accentColor, AppColors.purpleDeep],
              ),
              borderRadius: BorderRadius.circular(28),
              border: Border.all(color: AppColors.goldBright.withValues(alpha: 0.5)),
            ),
            child: Stack(
              children: [
                Positioned(
                  right: -30,
                  top: -30,
                  child: SizedBox(
                    width: 140,
                    height: 140,
                    child: CustomPaint(
                      painter: MandalaPainter(
                        color: AppColors.goldBright,
                        opacity: 0.25,
                        petals: 12,
                      ),
                    ),
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                      decoration: BoxDecoration(
                        color: AppColors.goldBright.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: AppColors.goldBright.withValues(alpha: 0.55)),
                      ),
                      child: Text(
                        '${festival.month.toUpperCase()} • ${festival.season.toUpperCase()}',
                        style: const TextStyle(
                          color: AppColors.goldBright,
                          fontSize: 10.5,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 1.1,
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),
                    Text(
                      festival.name,
                      style: const TextStyle(
                        fontFamily: 'serif',
                        fontSize: 28,
                        fontWeight: FontWeight.w700,
                        color: AppColors.cream,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      '${festival.state} • ${festival.theme}',
                      style: TextStyle(color: AppColors.cream.withValues(alpha: 0.85), fontSize: 14),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Text(festival.description, style: Theme.of(context).textTheme.bodyLarge),
          const GoldDivider(),
          Text('Music & Dance Forms', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: festival.musicForms
                .map(
                  (m) => Chip(
                    avatar: const Icon(Icons.music_note, size: 16, color: AppColors.gold),
                    label: Text(m),
                  ),
                )
                .toList(),
          ),
          const SizedBox(height: 22),
          Text('Signature Traditions & Rituals', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
          const SizedBox(height: 10),
          ...festival.rituals.asMap().entries.map(
                (entry) => Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Card(
                    child: Padding(
                      padding: const EdgeInsets.all(14),
                      child: Row(
                        children: [
                          Container(
                            width: 30,
                            height: 30,
                            alignment: Alignment.center,
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              gradient: AppColors.goldAccentGradient,
                            ),
                            child: Text(
                              '${entry.key + 1}',
                              style: const TextStyle(
                                color: AppColors.purpleDeep,
                                fontWeight: FontWeight.w800,
                                fontSize: 13,
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(entry.value, style: Theme.of(context).textTheme.bodyLarge),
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
}
