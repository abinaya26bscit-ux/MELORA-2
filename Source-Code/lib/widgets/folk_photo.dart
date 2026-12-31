import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import 'mandala_painter.dart';

/// Displays a bundled asset photograph with a graceful royal purple & gold fallback.
class FolkPhoto extends StatelessWidget {
  const FolkPhoto({
    super.key,
    required this.assetPath,
    this.fit = BoxFit.cover,
    this.fallbackColor = AppColors.purpleRoyal,
    this.fallbackIcon = Icons.music_note_rounded,
    this.alignment = Alignment.center,
  });

  final String assetPath;
  final BoxFit fit;
  final Color fallbackColor;
  final IconData fallbackIcon;
  final Alignment alignment;

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      assetPath,
      fit: fit,
      alignment: alignment,
      errorBuilder: (_, __, ___) {
        return Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                fallbackColor,
                Color.lerp(fallbackColor, AppColors.purpleMidnight, 0.58) ??
                    AppColors.purpleDeep,
              ],
            ),
          ),
          child: Stack(
            alignment: Alignment.center,
            children: [
              Positioned.fill(
                child: CustomPaint(
                  painter: MandalaPainter(
                    color: AppColors.goldBright,
                    opacity: 0.22,
                    petals: 12,
                  ),
                ),
              ),
              Icon(
                fallbackIcon,
                color: AppColors.goldBright.withValues(alpha: 0.85),
                size: 36,
              ),
            ],
          ),
        );
      },
    );
  }
}
