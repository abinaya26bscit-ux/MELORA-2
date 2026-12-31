import 'package:material_ui/material_ui.dart';

import '../models/folk_models.dart';
import '../providers/melora_controller.dart';
import '../theme/app_colors.dart';
import 'folk_art_disc.dart';
import 'folk_photo.dart';
import 'mandala_painter.dart';

/// Reusable track row card with instant playback & favorite toggle.
class TrackTileCard extends StatelessWidget {
  const TrackTileCard({
    super.key,
    required this.track,
    required this.onTap,
    this.trailing,
  });

  final FolkTrack track;
  final VoidCallback onTap;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final controller = MeloraScope.of(context);
    final colors = Theme.of(context).colorScheme;
    final isCurrent = controller.currentTrack?.id == track.id;
    final isPlaying = isCurrent && controller.isPlaying;
    final isFav = controller.isFavorite(track.id);

    return Card(
      color: isCurrent ? colors.primaryContainer.withValues(alpha: 0.45) : null,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(22),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          child: Row(
            children: [
              Stack(
                alignment: Alignment.center,
                children: [
                  FolkArtDisc(
                    icon: isPlaying ? Icons.graphic_eq : track.icon,
                    primaryColor: track.accentColor,
                    size: 54,
                    petals: 10,
                  ),
                ],
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      track.title,
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                            color: isCurrent ? colors.primary : null,
                            fontWeight: FontWeight.w700,
                          ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 3),
                    Text(
                      '${track.traditionName} • ${track.state}',
                      style: Theme.of(context).textTheme.bodySmall,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 5),
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                          decoration: BoxDecoration(
                            color: AppColors.gold.withValues(alpha: 0.16),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(
                            track.mood,
                            style: TextStyle(
                              fontSize: 10.5,
                              fontWeight: FontWeight.w700,
                              color: Theme.of(context).brightness == Brightness.dark
                                  ? AppColors.goldBright
                                  : AppColors.goldDeep,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        if (track.hasLiveAudio) ...[
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                            decoration: BoxDecoration(
                              gradient: AppColors.goldAccentGradient,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: const Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(Icons.volume_up_rounded, size: 10, color: AppColors.purpleDeep),
                                SizedBox(width: 2),
                                Text(
                                  'LIVE',
                                  style: TextStyle(
                                    fontSize: 9,
                                    fontWeight: FontWeight.w800,
                                    color: AppColors.purpleDeep,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 6),
                        ],
                        Text(
                          track.formattedDuration,
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              trailing ??
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        onPressed: () => controller.toggleFavorite(track.id),
                        icon: Icon(
                          isFav ? Icons.favorite : Icons.favorite_border,
                          size: 20,
                          color: isFav ? AppColors.gold : colors.onSurfaceVariant,
                        ),
                        tooltip: 'Toggle favorite',
                      ),
                      IconButton(
                        onPressed: onTap,
                        icon: Icon(
                          isPlaying ? Icons.pause_circle_filled : Icons.play_circle_filled,
                          size: 32,
                          color: colors.primary,
                        ),
                        tooltip: isPlaying ? 'Pause' : 'Play preview',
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

/// Rich portrait card for a folk music or dance tradition.
class TraditionFeatureCard extends StatelessWidget {
  const TraditionFeatureCard({
    super.key,
    required this.tradition,
    required this.onTap,
    this.width = 215,
  });

  final FolkTradition tradition;
  final VoidCallback onTap;
  final double width;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: width,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              tradition.accentColor,
              Color.lerp(tradition.accentColor, AppColors.purpleMidnight, 0.58) ??
                  AppColors.purpleDeep,
            ],
          ),
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: AppColors.goldBright.withValues(alpha: 0.45)),
          boxShadow: [
            BoxShadow(
              color: tradition.accentColor.withValues(alpha: 0.25),
              blurRadius: 14,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Stack(
          children: [
            Positioned(
              right: -36,
              top: -36,
              child: SizedBox(
                width: 130,
                height: 130,
                child: CustomPaint(
                  painter: MandalaPainter(
                    color: AppColors.goldBright,
                    opacity: 0.24,
                    petals: 12,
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
                        color: AppColors.purpleMidnight.withValues(alpha: 0.42),
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: AppColors.goldBright.withValues(alpha: 0.4)),
                      ),
                      child: Text(
                        tradition.state.toUpperCase(),
                        style: const TextStyle(
                          color: AppColors.goldSoft,
                          fontSize: 9.5,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 1.0,
                        ),
                      ),
                    ),
                    const Spacer(),
                    Icon(tradition.icon, color: AppColors.goldBright, size: 22),
                  ],
                ),
                const Spacer(),
                Text(
                  tradition.name,
                  style: const TextStyle(
                    fontFamily: 'serif',
                    fontSize: 19,
                    fontWeight: FontWeight.w700,
                    color: AppColors.cream,
                    height: 1.15,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 5),
                Text(
                  tradition.subtitle,
                  style: TextStyle(
                    fontSize: 12,
                    color: AppColors.cream.withValues(alpha: 0.85),
                    height: 1.3,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Text(
                      tradition.category,
                      style: const TextStyle(
                        color: AppColors.goldBright,
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      '• ${tradition.region}',
                      style: TextStyle(
                        color: AppColors.cream.withValues(alpha: 0.72),
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// Compact horizontal list card for traditions in Explore/Library.
class TraditionListCard extends StatelessWidget {
  const TraditionListCard({
    super.key,
    required this.tradition,
    required this.onTap,
  });

  final FolkTradition tradition;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final controller = MeloraScope.of(context);
    final isFav = controller.isFavorite('trad_${tradition.id}');
    final colors = Theme.of(context).colorScheme;

    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(22),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              FolkArtDisc(
                icon: tradition.icon,
                primaryColor: tradition.accentColor,
                size: 58,
                petals: 10,
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      tradition.name,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 3),
                    Text(
                      '${tradition.state} • ${tradition.category} • ${tradition.mood}',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(color: colors.primary),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      tradition.subtitle,
                      style: Theme.of(context).textTheme.bodyMedium,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              IconButton(
                onPressed: () => controller.toggleFavorite('trad_${tradition.id}'),
                icon: Icon(
                  isFav ? Icons.bookmark : Icons.bookmark_border,
                  color: isFav ? AppColors.gold : colors.onSurfaceVariant,
                ),
                tooltip: 'Bookmark tradition',
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Card representing an Indian folk instrument.
class InstrumentListCard extends StatelessWidget {
  const InstrumentListCard({
    super.key,
    required this.instrument,
    required this.onTap,
  });

  final FolkInstrument instrument;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final controller = MeloraScope.of(context);
    final isFav = controller.isFavorite('inst_${instrument.id}');
    final colors = Theme.of(context).colorScheme;

    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(22),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              if (instrument.imagePath != null)
                ClipRRect(
                  borderRadius: BorderRadius.circular(14),
                  child: SizedBox(
                    width: 60,
                    height: 60,
                    child: FolkPhoto(
                      assetPath: instrument.imagePath!,
                      fallbackColor: instrument.accentColor,
                      fallbackIcon: instrument.icon,
                    ),
                  ),
                )
              else
                FolkArtDisc(
                  icon: instrument.icon,
                  primaryColor: instrument.accentColor,
                  size: 56,
                  petals: 12,
                ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      instrument.name,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      '${instrument.family} • ${instrument.region}',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(color: AppColors.gold),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      instrument.states,
                      style: Theme.of(context).textTheme.bodySmall,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              IconButton(
                onPressed: () => controller.toggleFavorite('inst_${instrument.id}'),
                icon: Icon(
                  isFav ? Icons.favorite_rounded : Icons.favorite_border_rounded,
                  color: isFav ? const Color(0xFFD93855) : colors.onSurfaceVariant,
                ),
                tooltip: isFav ? 'Remove from favorites' : 'Save to favorites',
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Card representing a cultural festival on the folk calendar.
class FestivalCard extends StatelessWidget {
  const FestivalCard({
    super.key,
    required this.festival,
    required this.onTap,
    this.compact = false,
  });

  final FolkFestival festival;
  final VoidCallback onTap;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final controller = MeloraScope.of(context);
    final isFav = controller.isFavorite('fest_${festival.id}');
    final colors = Theme.of(context).colorScheme;

    if (compact) {
      return GestureDetector(
        onTap: onTap,
        child: Container(
          width: 210,
          padding: const EdgeInsets.all(15),
          decoration: BoxDecoration(
            color: colors.surface,
            borderRadius: BorderRadius.circular(22),
            border: Border.all(color: colors.outline),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppColors.gold.withValues(alpha: 0.16),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      festival.month.toUpperCase(),
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.8,
                        color: Theme.of(context).brightness == Brightness.dark
                            ? AppColors.goldBright
                            : AppColors.goldDeep,
                      ),
                    ),
                  ),
                  const Spacer(),
                  Icon(festival.icon, color: festival.accentColor, size: 20),
                ],
              ),
              const SizedBox(height: 10),
              Text(
                festival.name,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 4),
              Text(
                '${festival.state} • ${festival.season}',
                style: Theme.of(context).textTheme.bodySmall,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              const Spacer(),
              Text(
                festival.theme,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: colors.primary,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      );
    }

    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(22),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      festival.accentColor,
                      Color.lerp(festival.accentColor, AppColors.purpleMidnight, 0.45) ??
                          festival.accentColor,
                    ],
                  ),
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: AppColors.goldBright.withValues(alpha: 0.45)),
                ),
                child: Icon(festival.icon, color: AppColors.cream, size: 26),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      festival.name,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      '${festival.month} • ${festival.state}',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(color: AppColors.gold),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      festival.theme,
                      style: Theme.of(context).textTheme.bodyMedium,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              IconButton(
                onPressed: () => controller.toggleFavorite('fest_${festival.id}'),
                icon: Icon(
                  isFav ? Icons.bookmark : Icons.bookmark_border,
                  color: isFav ? AppColors.gold : colors.onSurfaceVariant,
                ),
                tooltip: 'Bookmark festival',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
