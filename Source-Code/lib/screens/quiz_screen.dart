import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../models/folk_models.dart';
import '../providers/melora_controller.dart';
import '../services/folk_catalog.dart';
import '../services/state_quiz_data.dart';
import '../theme/app_colors.dart';

/// Working Folk Culture Quiz with:
/// - State-wise questions (all 13 states + All States)
/// - Topic filters (Songs, Dances, Instruments)
/// - Difficulty levels (Easy: 30s/10pt, Medium: 20s/20pt, Hard: 12s/30pt)
/// - Working per-question countdown timer with auto-timeout
/// - Full question navigation (Previous, Next, and interactive number pills)
/// - Exact, non-double-counted score & accuracy calculations
class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key, this.isTab = false});

  final bool isTab;

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  static const int _timedOutSentinel = -1;

  String _selectedState = 'All States';
  String _selectedTopic = 'All Topics';
  String _selectedDifficulty = 'All Levels';

  int _index = 0;
  bool _finished = false;
  Timer? _timer;

  /// Question index -> selected option index (0..3), or [_timedOutSentinel] on timeout.
  final Map<int, int> _answers = {};

  /// Question index -> remaining seconds saved when leaving or answering a question.
  final Map<int, int> _remainingByIndex = {};

  int _secondsLeft = 30;

  List<QuizQuestion> get _activeQuestions {
    if (_selectedState == 'All States' &&
        _selectedTopic == 'All Topics' &&
        _selectedDifficulty == 'All Levels') {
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
      final diffOk =
          _selectedDifficulty == 'All Levels' || q.difficulty == _selectedDifficulty;
      return stateOk && topicOk && diffOk;
    }).toList();
    return filtered.isEmpty ? FolkCatalog.quizQuestions : filtered;
  }

  int _durationFor(QuizQuestion q) {
    final effective = _selectedDifficulty == 'All Levels' ? q.difficulty : _selectedDifficulty;
    return StateQuizData.secondsForDifficulty(effective);
  }

  int _pointsFor(QuizQuestion q) {
    final effective = _selectedDifficulty == 'All Levels' ? q.difficulty : _selectedDifficulty;
    return StateQuizData.pointsForDifficulty(effective);
  }

  // === EXACT DERIVED SCORE METRICS (never double-counted across navigation) ===
  _QuizMetrics _computeMetrics(List<QuizQuestion> questions) {
    var correct = 0;
    var wrong = 0;
    var timedOut = 0;
    var points = 0;
    var maxPoints = 0;
    final topicCorrect = <String, int>{};
    final topicTotal = <String, int>{};

    for (var i = 0; i < questions.length; i++) {
      final q = questions[i];
      final pts = _pointsFor(q);
      maxPoints += pts;
      final ans = _answers[i];
      if (ans == null) continue;
      topicTotal[q.topic] = (topicTotal[q.topic] ?? 0) + 1;
      if (ans == _timedOutSentinel) {
        timedOut += 1;
      } else if (ans == q.correctIndex) {
        correct += 1;
        points += pts;
        topicCorrect[q.topic] = (topicCorrect[q.topic] ?? 0) + 1;
      } else {
        wrong += 1;
      }
    }

    final answered = correct + wrong + timedOut;
    final unanswered = questions.length - answered;
    final accuracy = questions.isEmpty ? 0 : ((correct / questions.length) * 100).round();

    return _QuizMetrics(
      correct: correct,
      wrong: wrong,
      timedOut: timedOut,
      unanswered: unanswered,
      points: points,
      maxPoints: maxPoints,
      accuracyPercent: accuracy,
      topicCorrect: topicCorrect,
      topicTotal: topicTotal,
    );
  }

  @override
  void initState() {
    super.initState();
    _syncTimerForCurrentQuestion();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _syncTimerForCurrentQuestion() {
    _timer?.cancel();
    if (_finished) return;
    final questions = _activeQuestions;
    if (questions.isEmpty) return;
    final safeIdx = _index.clamp(0, questions.length - 1);
    final q = questions[safeIdx];
    final maxDur = _durationFor(q);
    _secondsLeft = (_remainingByIndex[safeIdx] ?? maxDur).clamp(0, maxDur);

    if (_answers.containsKey(safeIdx)) return;
    if (_secondsLeft <= 0) {
      _answers[safeIdx] = _timedOutSentinel;
      return;
    }

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted || _finished || _answers.containsKey(safeIdx)) {
        timer.cancel();
        return;
      }
      setState(() {
        if (_secondsLeft > 1) {
          _secondsLeft -= 1;
          _remainingByIndex[safeIdx] = _secondsLeft;
        } else {
          _secondsLeft = 0;
          _remainingByIndex[safeIdx] = 0;
          _answers[safeIdx] = _timedOutSentinel;
          timer.cancel();
        }
      });
    });
  }

  void _saveCurrentTime() {
    final questions = _activeQuestions;
    if (questions.isEmpty) return;
    final safeIdx = _index.clamp(0, questions.length - 1);
    if (!_answers.containsKey(safeIdx)) {
      _remainingByIndex[safeIdx] = _secondsLeft;
    }
  }

  void _applyFilter({String? state, String? topic, String? difficulty}) {
    _timer?.cancel();
    setState(() {
      if (state != null) _selectedState = state;
      if (topic != null) _selectedTopic = topic;
      if (difficulty != null) _selectedDifficulty = difficulty;
      _resetProgress();
    });
    _syncTimerForCurrentQuestion();
  }

  void _resetProgress() {
    _index = 0;
    _finished = false;
    _answers.clear();
    _remainingByIndex.clear();
    final qs = _activeQuestions;
    _secondsLeft = qs.isEmpty ? 30 : _durationFor(qs.first);
  }

  void _goToQuestion(int targetIndex, int total) {
    final clamped = targetIndex.clamp(0, total - 1);
    if (clamped == _index) return;
    _saveCurrentTime();
    _timer?.cancel();
    setState(() {
      _index = clamped;
    });
    _syncTimerForCurrentQuestion();
  }

  void _selectOption(int optionIndex, int safeIdx) {
    if (_answers.containsKey(safeIdx)) return;
    _timer?.cancel();
    setState(() {
      _answers[safeIdx] = optionIndex;
      _remainingByIndex[safeIdx] = _secondsLeft;
    });
  }

  void _finishQuiz(MeloraController controller, List<QuizQuestion> questions) {
    _timer?.cancel();
    final metrics = _computeMetrics(questions);
    controller.recordQuizResult(metrics.correct);
    setState(() {
      _finished = true;
    });
  }

  void _restart() {
    _timer?.cancel();
    setState(_resetProgress);
    _syncTimerForCurrentQuestion();
  }

  @override
  Widget build(BuildContext context) {
    final controller = MeloraScope.of(context);
    final questions = _activeQuestions;
    final total = questions.length;
    final metrics = _computeMetrics(questions);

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
          ? _buildResult(context, controller, metrics, total)
          : _buildQuestion(context, controller, questions, metrics, total),
    );
  }

  Widget _buildQuestion(
    BuildContext context,
    MeloraController controller,
    List<QuizQuestion> questions,
    _QuizMetrics metrics,
    int total,
  ) {
    final safeIndex = _index.clamp(0, total - 1);
    final question = questions[safeIndex];
    final selectedAnswer = _answers[safeIndex];
    final answered = selectedAnswer != null;
    final isTimedOut = selectedAnswer == _timedOutSentinel;
    final isSelectedCorrect = answered && selectedAnswer == question.correctIndex;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final maxSecs = _durationFor(question);
    final timerRatio = maxSecs > 0 ? (_secondsLeft / maxSecs).clamp(0.0, 1.0) : 0.0;
    final timerColor = _secondsLeft <= 4
        ? const Color(0xFFD9382E)
        : _secondsLeft <= 7
            ? const Color(0xFFD97D2E)
            : AppColors.gold;

    return ListView(
      padding: EdgeInsets.fromLTRB(20, 8, 20, widget.isTab ? 108 : 40),
      children: [
        // Difficulty Level Chips (All Levels / Easy / Medium / Hard)
        SizedBox(
          height: 36,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: StateQuizData.difficulties.length,
            separatorBuilder: (_, __) => const SizedBox(width: 8),
            itemBuilder: (context, idx) {
              final diff = StateQuizData.difficulties[idx];
              final label = diff == 'All Levels'
                  ? diff
                  : '$diff (${StateQuizData.secondsForDifficulty(diff)}s)';
              return ChoiceChip(
                label: Text(label, style: const TextStyle(fontSize: 11.2)),
                selected: _selectedDifficulty == diff,
                showCheckmark: false,
                visualDensity: VisualDensity.compact,
                onSelected: (_) => _applyFilter(difficulty: diff),
              );
            },
          ),
        ),
        const SizedBox(height: 6),
        // State Filter Chips
        SizedBox(
          height: 36,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: StateQuizData.states.length,
            separatorBuilder: (_, __) => const SizedBox(width: 8),
            itemBuilder: (context, idx) {
              final st = StateQuizData.states[idx];
              return ChoiceChip(
                label: Text(st, style: const TextStyle(fontSize: 11.2)),
                selected: _selectedState == st,
                showCheckmark: false,
                visualDensity: VisualDensity.compact,
                onSelected: (_) => _applyFilter(state: st),
              );
            },
          ),
        ),
        const SizedBox(height: 6),
        // Topic Filter Chips (Songs / Dances / Instruments)
        SizedBox(
          height: 34,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: StateQuizData.topics.length,
            separatorBuilder: (_, __) => const SizedBox(width: 8),
            itemBuilder: (context, idx) {
              final topic = StateQuizData.topics[idx];
              return FilterChip(
                label: Text(topic, style: const TextStyle(fontSize: 11.2)),
                selected: _selectedTopic == topic,
                showCheckmark: false,
                visualDensity: VisualDensity.compact,
                onSelected: (_) => _applyFilter(topic: topic),
              );
            },
          ),
        ),
        const SizedBox(height: 12),

        // Interactive Question Number Navigator Strip
        SizedBox(
          height: 36,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: total,
            separatorBuilder: (_, __) => const SizedBox(width: 6),
            itemBuilder: (context, i) {
              final ans = _answers[i];
              final isCurrent = i == safeIndex;
              Color bg = Theme.of(context).colorScheme.surface;
              Color fg = Theme.of(context).colorScheme.onSurface;
              Color border = Theme.of(context).colorScheme.outline;

              if (ans != null) {
                if (ans == questions[i].correctIndex) {
                  bg = const Color(0xFF2E8B57).withValues(alpha: 0.18);
                  border = const Color(0xFF2E8B57);
                  fg = const Color(0xFF2E8B57);
                } else {
                  bg = const Color(0xFFB3261E).withValues(alpha: 0.18);
                  border = const Color(0xFFB3261E);
                  fg = const Color(0xFFB3261E);
                }
              }
              if (isCurrent) {
                bg = AppColors.purpleRoyal;
                fg = AppColors.goldBright;
                border = AppColors.goldBright;
              }

              return InkWell(
                onTap: () => _goToQuestion(i, total),
                borderRadius: BorderRadius.circular(10),
                child: Container(
                  width: 34,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: bg,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: border, width: isCurrent ? 1.8 : 1.0),
                  ),
                  child: Text(
                    '${i + 1}',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w800,
                      color: fg,
                    ),
                  ),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 12),

        // Header Row: Question # + Live Timer + Points Score
        Row(
          children: [
            Expanded(
              child: Text(
                'QUESTION ${safeIndex + 1} OF $total',
                style: Theme.of(context).textTheme.labelSmall?.copyWith(color: AppColors.gold),
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: timerColor.withValues(alpha: 0.16),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: timerColor),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.timer_outlined, size: 14, color: timerColor),
                  const SizedBox(width: 4),
                  Text(
                    '${_secondsLeft}s',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w800,
                      color: timerColor,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 10),
            Text(
              '${metrics.points}/${metrics.maxPoints} pts',
              style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
            ),
          ],
        ),
        const SizedBox(height: 6),
        ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: LinearProgressIndicator(
            value: timerRatio,
            minHeight: 6,
            backgroundColor: Theme.of(context).colorScheme.surfaceContainerHighest,
            valueColor: AlwaysStoppedAnimation<Color>(timerColor),
          ),
        ),
        const SizedBox(height: 16),

        // Question Card
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: AppColors.royalHeroGradient,
            borderRadius: BorderRadius.circular(24),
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
                  _badgePill('${question.difficulty.toUpperCase()} • +${_pointsFor(question)} PTS'),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                question.question,
                style: const TextStyle(
                  fontFamily: 'serif',
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: AppColors.cream,
                  height: 1.32,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),

        // Answer Options
        ...List.generate(question.options.length, (i) {
          final isSelected = selectedAnswer == i;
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
                onTap: () => _selectOption(i, safeIndex),
                borderRadius: BorderRadius.circular(18),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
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

        // Instant Feedback Banner & Explanation
        if (answered) ...[
          const SizedBox(height: 6),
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
                  isSelectedCorrect
                      ? Icons.check_circle_rounded
                      : isTimedOut
                          ? Icons.timer_off_rounded
                          : Icons.cancel_rounded,
                  color: isSelectedCorrect ? const Color(0xFF2E8B57) : const Color(0xFFB3261E),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    isSelectedCorrect
                        ? 'Correct! +${_pointsFor(question)} points.'
                        : isTimedOut
                            ? 'Time’s up! Correct answer: ${question.options[question.correctIndex]}'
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
              padding: const EdgeInsets.all(14),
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
        ],

        const SizedBox(height: 14),
        // Previous / Next / Submit Navigation Bar
        Row(
          children: [
            Expanded(
              child: OutlinedButton.icon(
                onPressed: safeIndex > 0 ? () => _goToQuestion(safeIndex - 1, total) : null,
                icon: const Icon(Icons.arrow_back_rounded, size: 18),
                label: const Text('Previous'),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: FilledButton.icon(
                onPressed: safeIndex + 1 < total
                    ? () => _goToQuestion(safeIndex + 1, total)
                    : () => _finishQuiz(controller, questions),
                icon: Icon(
                  safeIndex + 1 < total ? Icons.arrow_forward_rounded : Icons.flag_rounded,
                  size: 18,
                ),
                label: Text(safeIndex + 1 < total ? 'Next' : 'Finish Quiz'),
              ),
            ),
          ],
        ),
        if (metrics.unanswered == 0 && safeIndex + 1 < total) ...[
          const SizedBox(height: 10),
          ElevatedButton.icon(
            onPressed: () => _finishQuiz(controller, questions),
            icon: const Icon(Icons.check_circle_outline_rounded),
            label: const Text('Submit & See Score'),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.goldBright,
              foregroundColor: AppColors.purpleDeep,
            ),
          ),
        ],
      ],
    );
  }

  Widget _badgePill(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.goldBright.withValues(alpha: 0.2),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        text,
        style: const TextStyle(
          color: AppColors.goldBright,
          fontSize: 9.5,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.85,
        ),
      ),
    );
  }

  Widget _buildResult(
    BuildContext context,
    MeloraController controller,
    _QuizMetrics metrics,
    int total,
  ) {
    final badgeTitle = metrics.accuracyPercent >= 85
        ? 'Heritage Maestro'
        : metrics.accuracyPercent >= 55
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
              const SizedBox(height: 4),
              Text(
                '$_selectedState • $_selectedTopic • $_selectedDifficulty',
                textAlign: TextAlign.center,
                style: TextStyle(color: AppColors.goldSoft.withValues(alpha: 0.9), fontSize: 12.5),
              ),
              const SizedBox(height: 10),
              Text(
                '${metrics.points} / ${metrics.maxPoints} points (${metrics.accuracyPercent}%)',
                style: const TextStyle(
                  fontSize: 18,
                  color: AppColors.goldBright,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                alignment: WrapAlignment.center,
                children: [
                  _resultStat('Correct', '${metrics.correct}/$total', const Color(0xFF4ADE80)),
                  _resultStat('Wrong', '${metrics.wrong}', const Color(0xFFF87171)),
                  _resultStat('Timed Out', '${metrics.timedOut}', const Color(0xFFFBBF24)),
                  _resultStat('Skipped', '${metrics.unanswered}', AppColors.cream),
                ],
              ),
              if (metrics.topicTotal.isNotEmpty) ...[
                const SizedBox(height: 14),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  alignment: WrapAlignment.center,
                  children: metrics.topicTotal.entries.map((e) {
                    final right = metrics.topicCorrect[e.key] ?? 0;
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
                      onPressed: () => _applyFilter(
                        state: 'All States',
                        topic: 'All Topics',
                        difficulty: 'All Levels',
                      ),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppColors.cream,
                        side: BorderSide(color: AppColors.cream.withValues(alpha: 0.6)),
                      ),
                      child: const Text('Reset Quiz'),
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

  Widget _resultStat(String label, String value, Color accent) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 7),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: accent.withValues(alpha: 0.5)),
      ),
      child: Column(
        children: [
          Text(
            value,
            style: TextStyle(color: accent, fontSize: 14, fontWeight: FontWeight.w800),
          ),
          Text(
            label,
            style: TextStyle(color: AppColors.cream.withValues(alpha: 0.78), fontSize: 10.5),
          ),
        ],
      ),
    );
  }
}

class _QuizMetrics {
  const _QuizMetrics({
    required this.correct,
    required this.wrong,
    required this.timedOut,
    required this.unanswered,
    required this.points,
    required this.maxPoints,
    required this.accuracyPercent,
    required this.topicCorrect,
    required this.topicTotal,
  });

  final int correct;
  final int wrong;
  final int timedOut;
  final int unanswered;
  final int points;
  final int maxPoints;
  final int accuracyPercent;
  final Map<String, int> topicCorrect;
  final Map<String, int> topicTotal;
}
