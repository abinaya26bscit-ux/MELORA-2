import 'package:material_ui/material_ui.dart';

import '../models/folk_models.dart';
import '../services/folk_catalog.dart';
import '../theme/app_colors.dart';
import '../widgets/gold_divider.dart';
import 'tradition_detail_screen.dart';

class StoryReaderScreen extends StatelessWidget {
  const StoryReaderScreen({super.key, required this.story});

  final CulturalStory story;

  @override
  Widget build(BuildContext context) {
    final related = FolkCatalog.traditionById(story.relatedTraditionId);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(title: const Text('Folk Chronicle')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(22, 8, 22, 42),
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 5),
            decoration: BoxDecoration(
              color: story.accentColor.withValues(alpha: 0.16),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Text(
              '${story.era.toUpperCase()}  •  ${story.readMinutes} MIN READ',
              style: TextStyle(
                fontSize: 10.5,
                fontWeight: FontWeight.w700,
                letterSpacing: 1.0,
                color: isDark ? AppColors.goldBright : story.accentColor,
              ),
            ),
          ),
          const SizedBox(height: 14),
          Text(
            story.title,
            style: Theme.of(context).textTheme.displaySmall,
          ),
          const SizedBox(height: 8),
          Text(
            story.subtitle,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                  fontWeight: FontWeight.w500,
                ),
          ),
          const GoldDivider(padding: EdgeInsets.symmetric(vertical: 18)),
          // Pull quote banner
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              gradient: AppColors.royalHeroGradient,
              borderRadius: BorderRadius.circular(22),
              border: Border.all(color: AppColors.goldBright.withValues(alpha: 0.5)),
            ),
            child: Text(
              story.pullQuote,
              style: const TextStyle(
                fontFamily: 'serif',
                fontSize: 17.5,
                fontStyle: FontStyle.italic,
                color: AppColors.cream,
                height: 1.48,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          const SizedBox(height: 20),
          ...story.paragraphs.map(
            (p) => Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: Text(
                p,
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(fontSize: 16, height: 1.68),
              ),
            ),
          ),
          const SizedBox(height: 6),
          // Poetic verse callout
          Card(
            color: isDark ? null : AppColors.creamParchment,
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'FEATURED FOLK VERSE',
                    style: TextStyle(
                      color: AppColors.gold,
                      fontSize: 10.5,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 1.3,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    story.verseOriginal,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontFamily: 'serif',
                          fontStyle: FontStyle.italic,
                        ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    story.verseTranslation,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ],
              ),
            ),
          ),
          if (related != null) ...[
            const SizedBox(height: 22),
            OutlinedButton.icon(
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => TraditionDetailScreen(tradition: related),
                ),
              ),
              icon: const Icon(Icons.explore_outlined),
              label: Text('Explore ${related.name}'),
              style: OutlinedButton.styleFrom(
                minimumSize: const Size(double.infinity, 50),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
