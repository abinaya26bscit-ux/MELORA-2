import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';

/// Ornamental gold hairline divider with a centered diamond lotus motif.
class GoldDivider extends StatelessWidget {
  const GoldDivider({super.key, this.padding = const EdgeInsets.symmetric(vertical: 14)});

  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final lineColor = isDark ? AppColors.goldBright.withValues(alpha: 0.45) : AppColors.gold.withValues(alpha: 0.55);
    return Padding(
      padding: padding,
      child: Row(
        children: [
          Expanded(child: Container(height: 1, color: lineColor)),
          const SizedBox(width: 10),
          Transform.rotate(
            angle: 0.785398, // 45 degrees
            child: Container(
              width: 7,
              height: 7,
              decoration: BoxDecoration(
                color: isDark ? AppColors.goldBright : AppColors.gold,
                borderRadius: BorderRadius.circular(1.5),
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(child: Container(height: 1, color: lineColor)),
        ],
      ),
    );
  }
}
