import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import 'mandala_painter.dart';

/// Bespoke circular cultural medallion used for tracks, traditions & instruments.
class FolkArtDisc extends StatelessWidget {
  const FolkArtDisc({
    super.key,
    required this.icon,
    required this.primaryColor,
    this.secondaryColor = AppColors.goldBright,
    this.size = 64,
    this.petals = 10,
    this.showBorder = true,
  });

  final IconData icon;
  final Color primaryColor;
  final Color secondaryColor;
  final double size;
  final int petals;
  final bool showBorder;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(
          colors: [
            Color.lerp(primaryColor, Colors.white, 0.14) ?? primaryColor,
            primaryColor,
            Color.lerp(primaryColor, AppColors.purpleMidnight, 0.55) ?? primaryColor,
          ],
          stops: const [0.0, 0.62, 1.0],
        ),
        border: showBorder
            ? Border.all(
                color: secondaryColor.withValues(alpha: 0.75),
                width: size > 100 ? 2.2 : 1.4,
              )
            : null,
        boxShadow: [
          BoxShadow(
            color: primaryColor.withValues(alpha: 0.28),
            blurRadius: size * 0.18,
            offset: Offset(0, size * 0.08),
          ),
        ],
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Positioned.fill(
            child: Padding(
              padding: EdgeInsets.all(size * 0.06),
              child: CustomPaint(
                painter: MandalaPainter(
                  color: secondaryColor,
                  secondaryColor: AppColors.cream,
                  petals: petals,
                  opacity: 0.42,
                  strokeWidth: size > 100 ? 1.4 : 0.9,
                ),
              ),
            ),
          ),
          Container(
            width: size * 0.44,
            height: size * 0.44,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.purpleMidnight.withValues(alpha: 0.55),
              border: Border.all(
                color: secondaryColor.withValues(alpha: 0.8),
                width: 1,
              ),
            ),
            child: Icon(
              icon,
              size: size * 0.23,
              color: AppColors.cream,
            ),
          ),
        ],
      ),
    );
  }
}
