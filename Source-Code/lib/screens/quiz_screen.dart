import 'package:material_ui/material_ui.dart';

import '../models/folk_models.dart';
import '../providers/melora_controller.dart';
import '../services/folk_catalog.dart';
import '../services/state_quiz_data.dart';
import '../theme/app_colors.dart';

/// Working Folk Culture Quiz with state-wise filters (all 13 states + All States),
/// topic filters (Songs, Dances, Instruments), multiple-choice answers, instant
/// visual feedback banners, explanations, streak counter, and topic score breakdown.
class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key, this.isTab = false});

  final bool isTab;

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  String _selectedState = 'All States';
  String _selectedTopic = 'All Topics';
  int _index = 0;
  int _score = 0;
  int _streak = 0;
  int _bestStreak = 0;
  int? _selectedOption;
  bool _finished = false;
  final Map<String, int> _topicCorrect = {};
  final Map<String, int> _topicTotal = {};

  List<QuizQuestion> get _activeQuestions {
    if (_selectedState == 'All States' && _selectedTopic == 'All Topics') {
      // Preserve classic 10-question default session for quick play & baseline test stability.
      return FolkCatalog.quizQuestions;
    }
    final combined = <QuizQuestion>[
      ...StateQuizData.stateQuestions,
      ...FolkCatalog.quizQuestions,
    ];
    final filtered = combined.where((q) {
      final stateOk = _selectedState == 'All States' || q.state == _selectedState;
      final topicOk = _selectedTopic == 'All Topics' || q.topic == _selectedTopic;
      return stateOk && topicOk;
    }).toList();
    return filtered.isEmpty ? FolkCatalog.quizQuestions : filtered;
  }

  void _applyFilter({String? state, String? topic}) {
    setState(() {
      if (state != null) _selectedState = state;
      if (topic != null) _selectedTopic = topic;
      _resetProgress();
    });
  }

  void _resetProgress() {
    _index = 0;
    _score = 0;
    _streak = 0;
    _bestStreak = 0;
    _selectedOption = null;
    _finished = false;
    _topicCorrect.clear();
    _topicTotal.clear();
  }

  void _selectOption(int optionIndex, QuizQuestion question) {
    if (_selectedOption != null) return;
    final correct = optionIndex == question.correctIndex;
    setState(() {
      _selectedOption = optionIndex;
      _topicTotal[question.topic] = (_topicTotal[question.topic] ?? 0) + 1;
      if (correct) {
        _score += 1;
        _streak += 1;
        if (_streak > _bestStreak) _bestStreak = _streak;
        _topicCorrect[question.topic] = (_topicCorrect[question.topic] ?? 0) + 1;
      } else {
        _streak = 0;
      }
    });
  }

  void _nextQuestion(MeloraController controller, int total) {
    if (_index + 1 < total) {
      setState(() {
        _index += 1;
        _selectedOption = null;
      });
    } else {
      controller.recordQuizResult(_score);
      setState(() {
        _finished = true;
      });
    }
  }

  void _restart() {
    setState(_resetProgress);
  }

  @override
  Widget build(BuildContext context) {
    final controller = MeloraScope.of(context);
    final questions = _activeQuestions;
    final total = questions.length;

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: !widget.isTab,
        title: const Text('Folk Heritage Quiz'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Center(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: AppColors.gold.withValues(alpha: 0.16),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: AppColors.gold.withValues(alpha: 0.45)),
                ),
                child: Text(
                  'Best ${controller.bestQuizScore}',
                  style: const TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w700,
                    color: AppColors.gold,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      body: _finished
          ? _buildResult(context, controller, total)
          : _buildQuestion(context, controller, questions, total),
    );
  }

  Widget _buildQuestion(
    BuildContext context,
    MeloraController controller,
    List<QuizQuestion> questions,
    int total,
  ) {
    final safeIndex = _index.clamp(0, total - 1);
    final question = questions[safeIndex];
    final answered = _selectedOption != null;
    final isSelectedCorrect = answered && _selectedOption == question.correctIndex;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return ListView(
      padding: EdgeInsets.fromLTRB(20, 8, 20, widget.isTab ? 104 : 40),
      children: [
        // State selector chips
        SizedBox(
          height: 38,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: StateQuizData.states.length,
            separatorBuilder: (_, __) => const SizedBox(width: 8),
            itemBuilder: (context, idx) {
              final st = StateQuizData.states[idx];
              return ChoiceChip(
                label: Text(st, style: const TextStyle(fontSize: 11.5)),
                selected: _selectedState == st,
                showCheckmark: false,
                visualDensity: VisualDensity.compact,
                onSelected: (_) => _applyFilter(state: st),
              );
            },
          ),
        ),
        const SizedBox(height: 8),
        // Topic selector chips (Songs / Dances / Instruments)
        SizedBox(
          height: 36,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: StateQuizData.topics.length,
            separatorBuilder: (_, __) => const SizedBox(width: 8),
            itemBuilder: (context, idx) {
              final topic = StateQuizData.topics[idx];
              return FilterChip(
                label: Text(topic, style: const TextStyle(fontSize: 11.5)),
                selected: _selectedTopic == topic,
                showCheckmark: false,
                visualDensity: VisualDensity.compact,
                onSelected: (_) => _applyFilter(topic: topic),
              );
            },
          ),
        ),
        const SizedBox(height: 14),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'QUESTION ${safeIndex + 1} OF $total',
              style: Theme.of(context).textTheme.labelSmall?.copyWith(color: AppColors.gold),
            ),
            Row(
              children: [
                if (_streak >= 2) ...[
                  const Icon(Icons.local_fire_department_rounded, size: 16, color: AppColors.gold),
                  Text(
                    '$_streak  ',
                    style: const TextStyle(
                      fontWeight: FontWeight.w800,
                      color: AppColors.gold,
                      fontSize: 12.5,
                    ),
                  ),
                ],
                Text(
                  'Score: $_score',
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
                ),
              ],
            ),
          ],
        ),
        const SizedBox(height: 8),
        ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: LinearProgressIndicator(
            value: (safeIndex + 1) / total,
            minHeight: 7,
            backgroundColor: Theme.of(context).colorScheme.surfaceContainerHighest,
            valueColor: const AlwaysStoppedAnimation<Color>(AppColors.gold),
          ),
        ),
        const SizedBox(height: 18),
        Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            gradient: AppColors.royalHeroGradient,
            borderRadius: BorderRadius.circular(26),
            border: Border.all(color: AppColors.goldBright.withValues(alpha: 0.45)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Wrap(
                spacing: 8,
                runSpacing: 6,
                children: [
                  _badgePill(question.state.toUpperCase()),
                  _badgePill(question.topic.toUpperCase()),
                  _badgePill(question.regionTag.toUpperCase()),
                ],
              ),
              const SizedBox(height: 14),
              Text(
                question.question,
                style: const TextStyle(
                  fontFamily: 'serif',
                  fontSize: 20.5,
                  fontWeight: FontWeight.w700,
                  color: AppColors.cream,
                  height: 1.32,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 18),
        ...List.generate(question.options.length, (i) {
          final isSelected = _selectedOption == i;
          final isCorrect = i == question.correctIndex;
          Color? bgColor;
          Color borderColor = Theme.of(context).colorScheme.outline;
          IconData? icon;
          Color? iconColor;

          if (answered) {
            if (isCorrect) {
              bgColor = const Color(0xFF1F6A4A).withValues(alpha: isDark ? 0.35 : 0.14);
              borderColor = const Color(0xFF2E8B57);
              icon = Icons.check_circle;
              iconColor = const Color(0xFF2E8B57);
            } else if (isSelected) {
              bgColor = const Color(0xFFB3261E).withValues(alpha: isDark ? 0.35 : 0.12);
              borderColor = const Color(0xFFB3261E);
              icon = Icons.cancel;
              iconColor = const Color(0xFFB3261E);
            }
          }

          return Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Material(
              color: bgColor ?? Theme.of(context).colorScheme.surface,
              borderRadius: BorderRadius.circular(18),
              child: InkWell(
                onTap: () => _selectOption(i, question),
                borderRadius: BorderRadius.circular(18),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(
                      color: borderColor,
                      width: answered && (isCorrect || isSelected) ? 1.8 : 1,
                    ),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 28,
                        height: 28,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: AppColors.gold.withValues(alpha: 0.16),
                          shape: BoxShape.circle,
                        ),
                        child: Text(
                          String.fromCharCode(65 + i),
                          style: TextStyle(
                            fontWeight: FontWeight.w700,
                            color: isDark ? AppColors.goldBright : AppColors.purpleDeep,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          question.options[i],
                          style: Theme.of(context).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w600),
                        ),
                      ),
                      if (icon != null) Icon(icon, color: iconColor, size: 22),
                    ],
                  ),
                ),
              ),
            ),
          );
        }),
        if (answered) ...[
          const SizedBox(height: 6),
          // Instant feedback banner
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
            decoration: BoxDecoration(
              color: (isSelectedCorrect ? const Color(0xFF1F6A4A) : const Color(0xFFB3261E))
                  .withValues(alpha: isDark ? 0.38 : 0.12),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: isSelectedCorrect ? const Color(0xFF2E8B57) : const Color(0xFFB3261E),
              ),
            ),
            child: Row(
              children: [
                Icon(
                  isSelectedCorrect ? Icons.check_circle_rounded : Icons.cancel_rounded,
                  color: isSelectedCorrect ? const Color(0xFF2E8B57) : const Color(0xFFB3261E),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    isSelectedCorrect
                        ? 'Correct! Great knowledge of ${question.state}.'
                        : 'Not quite — correct answer: ${question.options[question.correctIndex]}',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          Card(
            color: isDark ? null : AppColors.creamParchment,
            child: Padding(
              padding: const EdgeInsets.all(15),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(Icons.lightbulb_outline, color: AppColors.gold),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(question.explanation, style: Theme.of(context).textTheme.bodyMedium),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),
          FilledButton.icon(
            onPressed: () => _nextQuestion(controller, total),
            icon: Icon(safeIndex + 1 == total ? Icons.flag_rounded : Icons.arrow_forward_rounded),
            label: Text(safeIndex + 1 == total ? 'See Final Score' : 'Next Question'),
            style: FilledButton.styleFrom(minimumSize: const Size(double.infinity, 52)),
          ),
        ],
      ],
    );
  }

  Widget _badgePill(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.goldBright.withValues(alpha: 0.2),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        text,
        style: const TextStyle(
          color: AppColors.goldBright,
          fontSize: 9.8,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.9,
        ),
      ),
    );
  }

  Widget _buildResult(BuildContext context, MeloraController controller, int total) {
    final pct = total > 0 ? _score / total : 0.0;
    final badgeTitle = pct >= 0.85
        ? 'Heritage Maestro'
        : pct >= 0.55
            ? 'Cultural Explorer'
            : 'Curious Listener';

    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Container(
          padding: const EdgeInsets.all(26),
          decoration: BoxDecoration(
            gradient: AppColors.royalHeroGradient,
            borderRadius: BorderRadius.circular(30),
            border: Border.all(color: AppColors.goldBright, width: 1.4),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 78,
                height: 78,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: AppColors.goldAccentGradient,
                ),
                child: const Icon(Icons.workspace_premium_rounded, color: AppColors.purpleDeep, size: 42),
              ),
              const SizedBox(height: 16),
              Text(
                badgeTitle,
                style: const TextStyle(
                  fontFamily: 'serif',
                  fontSize: 26,
                  fontWeight: FontWeight.w700,
                  color: AppColors.cream,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                '$_selectedState • $_selectedTopic',
                style: TextStyle(color: AppColors.goldSoft.withValues(alpha: 0.9), fontSize: 13),
              ),
              const SizedBox(height: 6),
              Text(
                'You scored $_score out of $total',
                style: const TextStyle(
                  fontSize: 17,
                  color: AppColors.goldBright,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                'Best streak: $_bestStreak  •  All-time best: ${controller.bestQuizScore}',
                style: TextStyle(color: AppColors.cream.withValues(alpha: 0.8), fontSize: 12.5),
              ),
              if (_topicTotal.isNotEmpty) ...[
                const SizedBox(height: 16),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  alignment: WrapAlignment.center,
                  children: _topicTotal.entries.map((e) {
                    final right = _topicCorrect[e.key] ?? 0;
                    return Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: AppColors.goldBright.withValues(alpha: 0.4)),
                      ),
                      child: Text(
                        '${e.key}: $right/${e.value}',
                        style: const TextStyle(color: AppColors.cream, fontSize: 12, fontWeight: FontWeight.w600),
                      ),
                    );
                  }).toList(),
                ),
              ],
              const SizedBox(height: 22),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => _applyFilter(state: 'All States', topic: 'All Topics'),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppColors.cream,
                        side: BorderSide(color: AppColors.cream.withValues(alpha: 0.6)),
                      ),
                      child: const Text('All States'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: _restart,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.goldBright,
                        foregroundColor: AppColors.purpleDeep,
                      ),
                      child: const Text('Play Again'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
