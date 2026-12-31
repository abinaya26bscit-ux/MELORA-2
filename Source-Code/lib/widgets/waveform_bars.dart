import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';

/// Animated golden equalizer bars for active audio preview.
class WaveformBars extends StatelessWidget {
  const WaveformBars({
    super.key,
    required this.isPlaying,
    required this.progress,
    this.barCount = 28,
    this.height = 46,
    this.activeColor = AppColors.goldBright,
    this.inactiveColor = const Color(0x55FBF6EE),
  });

  final bool isPlaying;
  final double progress;
  final int barCount;
  final double height;
  final Color activeColor;
  final Color inactiveColor;

  static const List<double> _basePattern = [
    0.34, 0.58, 0.44, 0.78, 0.95, 0.62, 0.84, 0.52,
    0.72, 0.40, 0.90, 0.66, 0.48, 0.88, 1.0, 0.74,
    0.50, 0.82, 0.60, 0.92, 0.46, 0.76, 0.56, 0.86,
    0.64, 0.42, 0.70, 0.36,
  ];

  @override
  Widget build(BuildContext context) {
    final activeIndex = (progress.clamp(0.0, 1.0) * barCount).round();
    return SizedBox(
      height: height,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: List.generate(barCount, (index) {
          final base = _basePattern[index % _basePattern.length];
          final pulse = isPlaying
              ? 0.72 + 0.28 * math.sin((progress * 38) + index * 0.9).abs()
              : 0.75;
          final barHeight = (height * base * pulse).clamp(6.0, height);
          final isPlayed = index <= activeIndex;
          return AnimatedContainer(
            duration: const Duration(milliseconds: 220),
            curve: Curves.easeOut,
            width: 3.4,
            height: barHeight,
            decoration: BoxDecoration(
              color: isPlayed ? activeColor : inactiveColor,
              borderRadius: BorderRadius.circular(4),
            ),
          );
        }),
      ),
    );
  }
}
