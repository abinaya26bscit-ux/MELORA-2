import 'package:material_ui/material_ui.dart';

import '../models/folk_models.dart';
import '../theme/app_colors.dart';

/// Immutable record capturing a single question's quiz outcome for review.
class QuizReviewEntry {
  const QuizReviewEntry({
    required this.questionNumber,
    required this.question,
    required this.selectedOptionIndex,
    required this.timedOut,
    required this.pointsAvailable,
  });

  final int questionNumber;
  final QuizQuestion question;
  final int? selectedOptionIndex;
  final bool timedOut;
  final int pointsAvailable;

  bool get isCorrect =>
      !timedOut && selectedOptionIndex != null && selectedOptionIndex == question.correctIndex;

  bool get isWrong =>
      !timedOut && selectedOptionIndex != null && selectedOptionIndex != question.correctIndex;

  bool get isSkipped => !timedOut && selectedOptionIndex == null;

  int get pointsEarned => isCorrect ? pointsAvailable : 0;
}

/// Dedicated Quiz Result page displaying total score, correct answers, wrong
/// answers, timed-out/skipped counts, per-topic accuracy, filterable full
/// answer review with explanations, and working Play Again / Reset buttons.
class QuizResultScreen extends StatefulWidget {
  const QuizResultScreen({
    super.key,
    required this.totalScore,
    required this.maxScore,
    required this.correctCount,
    required this.wrongCount,
    required this.timedOutCount,
    required this.skippedCount,
    required this.accuracyPercent,
    required this.bestScore,
    required this.filterSummary,
    required this.topicCorrect,
    required this.topicTotal,
    required this.reviewEntries,
    required this.onPlayAgain,
    required this.onResetAll,
    this.isTab = false,
  });

  final int totalScore;
  final int maxScore;
  final int correctCount;
  final int wrongCount;
  final int timedOutCount;
  final int skippedCount;
  final int accuracyPercent;
  final int bestScore;
  final String filterSummary;
  final Map<String, int> topicCorrect;
  final Map<String, int> topicTotal;
  final List<QuizReviewEntry> reviewEntries;
  final VoidCallback onPlayAgain;
  final VoidCallback onResetAll;
  final bool isTab;

  @override
  State<QuizResultScreen> createState() => _QuizResultScreenState();
}

class _QuizResultScreenState extends State<QuizResultScreen> {
  String _reviewFilter = 'All'; // All | Correct | Wrong

  List<QuizReviewEntry> get _filteredEntries {
    return switch (_reviewFilter) {
      'Correct' => widget.reviewEntries.where((e) => e.isCorrect).toList(),
      'Wrong' => widget.reviewEntries.where((e) => !e.isCorrect).toList(),
      _ => widget.reviewEntries,
    };
  }

  @override
  Widget build(BuildContext context) {
    final badgeTitle = widget.accuracyPercent >= 85
        ? 'Heritage Maestro'
        : widget.accuracyPercent >= 55
            ? 'Cultural Explorer'
            : 'Curious Listener';
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final entries = _filteredEntries;

    return ListView(
      padding: EdgeInsets.fromLTRB(20, 12, 20, widget.isTab ? 108 : 40),
      children: [
        // Hero Summary Card
        Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            gradient: AppColors.royalHeroGradient,
            borderRadius: BorderRadius.circular(28),
            border: Border.all(color: AppColors.goldBright, width: 1.4),
          ),
          child: Column(
            children: [
              Container(
                width: 72,
                height: 72,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: AppColors.goldAccentGradient,
                ),
                child: const Icon(
                  Icons.workspace_premium_rounded,
                  color: AppColors.purpleDeep,
                  size: 40,
                ),
              ),
              const SizedBox(height: 14),
              Text(
                badgeTitle,
                style: const TextStyle(
                  fontFamily: 'serif',
                  fontSize: 25,
                  fontWeight: FontWeight.w700,
                  color: AppColors.cream,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                widget.filterSummary,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: AppColors.goldSoft.withValues(alpha: 0.9),
                  fontSize: 12.5,
                ),
              ),
              const SizedBox(height: 14),
              Text(
                '${widget.totalScore} / ${widget.maxScore} pts',
                style: const TextStyle(
                  fontSize: 28,
                  color: AppColors.goldBright,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Accuracy: ${widget.accuracyPercent}%  •  All-time best: ${widget.bestScore} correct',
                style: TextStyle(
                  color: AppColors.cream.withValues(alpha: 0.84),
                  fontSize: 12.5,
                ),
              ),
              const SizedBox(height: 18),
              // Summary Stat Pills
              Wrap(
                spacing: 8,
                runSpacing: 8,
                alignment: WrapAlignment.center,
                children: [
                  _statTile('Total Score', '${widget.totalScore}', AppColors.goldBright),
                  _statTile('Correct', '${widget.correctCount}', const Color(0xFF4ADE80)),
                  _statTile('Wrong', '${widget.wrongCount}', const Color(0xFFF87171)),
                  if (widget.timedOutCount > 0)
                    _statTile('Timed Out', '${widget.timedOutCount}', const Color(0xFFFBBF24)),
                  if (widget.skippedCount > 0)
                    _statTile('Skipped', '${widget.skippedCount}', AppColors.cream),
                ],
              ),
              if (widget.topicTotal.isNotEmpty) ...[
                const SizedBox(height: 14),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  alignment: WrapAlignment.center,
                  children: widget.topicTotal.entries.map((e) {
                    final right = widget.topicCorrect[e.key] ?? 0;
                    return Container(
                      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 5),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: AppColors.goldBright.withValues(alpha: 0.4)),
                      ),
                      child: Text(
                        '${e.key}: $right/${e.value}',
                        style: const TextStyle(
                          color: AppColors.cream,
                          fontSize: 11.8,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ],
              const SizedBox(height: 20),
              // Action Buttons (Play Again + Reset)
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: widget.onResetAll,
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppColors.cream,
                        side: BorderSide(color: AppColors.cream.withValues(alpha: 0.65)),
                        minimumSize: const Size(0, 48),
                      ),
                      child: const Text('All States'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: widget.onPlayAgain,
                      icon: const Icon(Icons.replay_rounded, size: 19),
                      label: const Text('Play Again'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.goldBright,
                        foregroundColor: AppColors.purpleDeep,
                        minimumSize: const Size(0, 48),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 22),

        // Answer Review Header & Filter Chips
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Answer Review',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
            ),
            Text(
              '${entries.length} shown',
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8,
          children: ['All', 'Correct', 'Wrong'].map((label) {
            return ChoiceChip(
              label: Text(label),
              selected: _reviewFilter == label,
              showCheckmark: false,
              visualDensity: VisualDensity.compact,
              onSelected: (_) => setState(() => _reviewFilter = label),
            );
          }).toList(),
        ),
        const SizedBox(height: 12),

        if (entries.isEmpty)
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Text(
                _reviewFilter == 'Correct'
                    ? 'No correct answers in this round — tap Play Again to try again!'
                    : 'Perfect round! Zero wrong or skipped answers.',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ),
          )
        else
          for (final entry in entries) ...[
            _ReviewCard(entry: entry, isDark: isDark),
            const SizedBox(height: 12),
          ],

        const SizedBox(height: 8),
        FilledButton.icon(
          onPressed: widget.onPlayAgain,
          icon: const Icon(Icons.replay_rounded),
          label: const Text('Play Again'),
          style: FilledButton.styleFrom(
            minimumSize: const Size(double.infinity, 52),
            backgroundColor: AppColors.purpleRoyal,
            foregroundColor: AppColors.goldBright,
          ),
        ),
      ],
    );
  }

  Widget _statTile(String label, String value, Color accent) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: accent.withValues(alpha: 0.55)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            value,
            style: TextStyle(color: accent, fontSize: 16, fontWeight: FontWeight.w800),
          ),
          Text(
            label,
            style: TextStyle(color: AppColors.cream.withValues(alpha: 0.8), fontSize: 10.5),
          ),
        ],
      ),
    );
  }
}

class _ReviewCard extends StatelessWidget {
  const _ReviewCard({required this.entry, required this.isDark});

  final QuizReviewEntry entry;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    final q = entry.question;
    final statusColor = entry.isCorrect
        ? const Color(0xFF2E8B57)
        : entry.timedOut
            ? const Color(0xFFD97D2E)
            : entry.isSkipped
                ? Colors.blueGrey
                : const Color(0xFFB3261E);
    final statusLabel = entry.isCorrect
        ? 'Correct (+${entry.pointsEarned} pts)'
        : entry.timedOut
            ? 'Timed Out (0 pts)'
            : entry.isSkipped
                ? 'Skipped (0 pts)'
                : 'Wrong (0 pts)';
    final statusIcon = entry.isCorrect
        ? Icons.check_circle_rounded
        : entry.timedOut
            ? Icons.timer_off_rounded
            : entry.isSkipped
                ? Icons.remove_circle_outline_rounded
                : Icons.cancel_rounded;

    final yourAnswerText = entry.timedOut
        ? 'No answer (time expired)'
        : entry.selectedOptionIndex == null
            ? 'Not answered'
            : q.options[entry.selectedOptionIndex!];
    final correctAnswerText = q.options[q.correctIndex];

    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: BorderSide(color: statusColor.withValues(alpha: 0.55), width: 1.2),
      ),
      child: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(statusIcon, color: statusColor, size: 19),
                const SizedBox(width: 7),
                Expanded(
                  child: Text(
                    'Q${entry.questionNumber} • ${q.state} • ${q.topic}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          fontWeight: FontWeight.w800,
                          color: AppColors.gold,
                        ),
                  ),
                ),
                Text(
                  statusLabel,
                  style: TextStyle(
                    color: statusColor,
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              q.question,
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                    height: 1.35,
                  ),
            ),
            const SizedBox(height: 10),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 8),
              decoration: BoxDecoration(
                color: statusColor.withValues(alpha: isDark ? 0.22 : 0.09),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                'Your answer: $yourAnswerText',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
              ),
            ),
            if (!entry.isCorrect) ...[
              const SizedBox(height: 6),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 8),
                decoration: BoxDecoration(
                  color: const Color(0xFF2E8B57).withValues(alpha: isDark ? 0.22 : 0.10),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  'Correct answer: $correctAnswerText',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: const Color(0xFF2E8B57),
                      ),
                ),
              ),
            ],
            const SizedBox(height: 8),
            Text(
              q.explanation,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(height: 1.4),
            ),
          ],
        ),
      ),
    );
  }
}
