import 'package:material_ui/material_ui.dart';

import '../providers/melora_controller.dart';
import '../services/folk_catalog.dart';
import '../theme/app_colors.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key, this.isTab = false});

  final bool isTab;

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int _index = 0;
  int _score = 0;
  int? _selectedOption;
  bool _finished = false;

  void _selectOption(int optionIndex) {
    if (_selectedOption != null) return;
    final question = FolkCatalog.quizQuestions[_index];
    setState(() {
      _selectedOption = optionIndex;
      if (optionIndex == question.correctIndex) {
        _score += 1;
      }
    });
  }

  void _nextQuestion(MeloraController controller) {
    if (_index + 1 < FolkCatalog.quizQuestions.length) {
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
    setState(() {
      _index = 0;
      _score = 0;
      _selectedOption = null;
      _finished = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final controller = MeloraScope.of(context);
    final total = FolkCatalog.quizQuestions.length;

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
                  'Best ${controller.bestQuizScore}/$total',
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
      body: _finished ? _buildResult(context, controller, total) : _buildQuestion(context, controller, total),
    );
  }

  Widget _buildQuestion(BuildContext context, MeloraController controller, int total) {
    final question = FolkCatalog.quizQuestions[_index];
    final answered = _selectedOption != null;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return ListView(
      padding: EdgeInsets.fromLTRB(20, 12, 20, widget.isTab ? 104 : 40),
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'QUESTION ${_index + 1} OF $total',
              style: Theme.of(context).textTheme.labelSmall?.copyWith(color: AppColors.gold),
            ),
            Text(
              'Score: $_score',
              style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
            ),
          ],
        ),
        const SizedBox(height: 8),
        ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: LinearProgressIndicator(
            value: (_index + 1) / total,
            minHeight: 7,
            backgroundColor: Theme.of(context).colorScheme.surfaceContainerHighest,
            valueColor: const AlwaysStoppedAnimation<Color>(AppColors.gold),
          ),
        ),
        const SizedBox(height: 22),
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
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.goldBright.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  question.regionTag.toUpperCase(),
                  style: const TextStyle(
                    color: AppColors.goldBright,
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1.0,
                  ),
                ),
              ),
              const SizedBox(height: 14),
              Text(
                question.question,
                style: const TextStyle(
                  fontFamily: 'serif',
                  fontSize: 21,
                  fontWeight: FontWeight.w700,
                  color: AppColors.cream,
                  height: 1.32,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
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
                onTap: () => _selectOption(i),
                borderRadius: BorderRadius.circular(18),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: borderColor, width: answered && (isCorrect || isSelected) ? 1.6 : 1),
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
          const SizedBox(height: 8),
          Card(
            color: isDark ? null : AppColors.creamParchment,
            child: Padding(
              padding: const EdgeInsets.all(16),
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
          const SizedBox(height: 16),
          FilledButton.icon(
            onPressed: () => _nextQuestion(controller),
            icon: Icon(_index + 1 == total ? Icons.flag_rounded : Icons.arrow_forward_rounded),
            label: Text(_index + 1 == total ? 'See Final Score' : 'Next Question'),
            style: FilledButton.styleFrom(minimumSize: const Size(double.infinity, 52)),
          ),
        ],
      ],
    );
  }

  Widget _buildResult(BuildContext context, MeloraController controller, int total) {
    final badgeTitle = _score >= 9
        ? 'Heritage Maestro'
        : _score >= 6
            ? 'Cultural Explorer'
            : 'Curious Listener';

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Container(
          padding: const EdgeInsets.all(28),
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
              const SizedBox(height: 18),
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
                'You scored $_score out of $total',
                style: const TextStyle(
                  fontSize: 17,
                  color: AppColors.goldBright,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'All-time best: ${controller.bestQuizScore}/$total',
                style: TextStyle(color: AppColors.cream.withValues(alpha: 0.8)),
              ),
              const SizedBox(height: 24),
              Row(
                children: [
                  if (!widget.isTab) ...[
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => Navigator.of(context).pop(),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: AppColors.cream,
                          side: BorderSide(color: AppColors.cream.withValues(alpha: 0.6)),
                        ),
                        child: const Text('Done'),
                      ),
                    ),
                    const SizedBox(width: 12),
                  ],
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
