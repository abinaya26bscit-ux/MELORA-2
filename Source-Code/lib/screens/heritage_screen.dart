import 'package:material_ui/material_ui.dart';

import '../providers/melora_controller.dart';
import '../screens/quiz_screen.dart';
import '../screens/rhythm_lab_screen.dart';
import '../screens/story_reader_screen.dart';
import '../services/folk_catalog.dart';
import '../theme/app_colors.dart';
import '../widgets/mandala_painter.dart';
import '../widgets/section_header.dart';

class HeritageScreen extends StatelessWidget {
  const HeritageScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = MeloraScope.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(title: const Text('Heritage & Rhythm')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 10, 20, 40),
        children: [

          // Interactive Rhythm & Tala Lab Banner
          GestureDetector(
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute<void>(builder: (_) => const RhythmLabScreen()),
            ),
            child: Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: AppColors.royalHeroGradient,
                borderRadius: BorderRadius.circular(26),
                border: Border.all(color: AppColors.goldBright.withValues(alpha: 0.55)),
              ),
              child: Stack(
                children: [
                  Positioned(
                    right: -35,
                    bottom: -40,
                    child: SizedBox(
                      width: 150,
                      height: 150,
                      child: CustomPaint(
                        painter: MandalaPainter(
                          color: AppColors.goldBright,
                          opacity: 0.25,
                          petals: 10,
                        ),
                      ),
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              color: AppColors.goldBright.withValues(alpha: 0.2),
                              borderRadius: BorderRadius.circular(14),
                              border: Border.all(color: AppColors.goldBright.withValues(alpha: 0.55)),
                            ),
                            child: const Text(
                              'INTERACTIVE STUDIO',
                              style: TextStyle(
                                color: AppColors.goldBright,
                                fontSize: 10,
                                fontWeight: FontWeight.w700,
                                letterSpacing: 1.2,
                              ),
                            ),
                          ),
                          const Spacer(),
                          const Icon(Icons.graphic_eq_rounded, color: AppColors.goldBright, size: 26),
                        ],
                      ),
                      const SizedBox(height: 12),
                      const Text(
                        'Rhythm & Tala Explorer',
                        style: TextStyle(
                          fontFamily: 'serif',
                          fontSize: 22,
                          fontWeight: FontWeight.w700,
                          color: AppColors.cream,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Experience Keherwa (8), Dadra (6), Rupak (7) & Teentaal (16) with live golden beat indicators and adjustable tempo.',
                        style: TextStyle(
                          fontSize: 13,
                          color: AppColors.cream.withValues(alpha: 0.85),
                          height: 1.4,
                        ),
                      ),
                      const SizedBox(height: 14),
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                            decoration: BoxDecoration(
                              color: AppColors.goldBright,
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: const Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(Icons.play_arrow_rounded, size: 18, color: AppColors.purpleDeep),
                                SizedBox(width: 4),
                                Text(
                                  'Open Rhythm Lab',
                                  style: TextStyle(
                                    color: AppColors.purpleDeep,
                                    fontWeight: FontWeight.w700,
                                    fontSize: 13,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),

          // Folk Heritage Quiz Card
          Card(
            color: isDark ? null : AppColors.creamParchment,
            child: InkWell(
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute<void>(builder: (_) => const QuizScreen()),
              ),
              borderRadius: BorderRadius.circular(22),
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Row(
                  children: [
                    Container(
                      width: 56,
                      height: 56,
                      decoration: BoxDecoration(
                        gradient: AppColors.goldAccentGradient,
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: const Icon(Icons.workspace_premium_rounded, color: AppColors.purpleDeep, size: 28),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Folk Heritage Quiz',
                            style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                          ),
                          const SizedBox(height: 3),
                          Text(
                            '10 questions • Best score: ${controller.bestQuizScore}/10 • ${controller.quizzesCompleted} played',
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                        ],
                      ),
                    ),
                    const Icon(Icons.arrow_forward_ios_rounded, size: 16, color: AppColors.gold),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 26),

          SectionHeader(
            title: 'Cultural Chronicles',
            subtitle: 'Curated long-form essays & folk poetry',
          ),
          const SizedBox(height: 14),

          ...FolkCatalog.stories.map((story) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Card(
                child: InkWell(
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => StoryReaderScreen(story: story),
                    ),
                  ),
                  borderRadius: BorderRadius.circular(22),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                              decoration: BoxDecoration(
                                color: story.accentColor.withValues(alpha: 0.16),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text(
                                '${story.region.toUpperCase()} • ${story.readMinutes} MIN READ',
                                style: TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: 0.9,
                                  color: isDark ? AppColors.goldBright : story.accentColor,
                                ),
                              ),
                            ),
                            const Spacer(),
                            Icon(story.icon, color: AppColors.gold, size: 20),
                          ],
                        ),
                        const SizedBox(height: 10),
                        Text(
                          story.title,
                          style: Theme.of(context).textTheme.headlineSmall,
                        ),
                        const SizedBox(height: 5),
                        Text(
                          story.subtitle,
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                        const SizedBox(height: 12),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
                          decoration: BoxDecoration(
                            color: Theme.of(context).colorScheme.surfaceContainerHighest.withValues(alpha: 0.6),
                            borderRadius: BorderRadius.circular(14),
                            border: const Border(
                              left: BorderSide(color: AppColors.gold, width: 3),
                            ),
                          ),
                          child: Text(
                            story.pullQuote,
                            style: TextStyle(
                              fontFamily: 'serif',
                              fontStyle: FontStyle.italic,
                              fontSize: 12.5,
                              color: Theme.of(context).colorScheme.onSurface,
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}
