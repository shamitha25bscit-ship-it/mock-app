import 'package:material_ui/material_ui.dart';

import '../models/achievement_badge.dart';
import 'section_header.dart';

class AchievementBadgesSection extends StatelessWidget {
  const AchievementBadgesSection({
    super.key,
    required this.badges,
  });

  final List<AchievementBadge> badges;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final unlockedCount = badges.where((b) => b.unlocked).length;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(
          title: 'Achievement Badges',
          subtitle: '$unlockedCount of ${badges.length} unlocked',
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: [
            for (final badge in badges)
              _BadgeChip(badge: badge, theme: theme, colors: colors),
          ],
        ),
      ],
    );
  }
}

class _BadgeChip extends StatelessWidget {
  const _BadgeChip({
    required this.badge,
    required this.theme,
    required this.colors,
  });

  final AchievementBadge badge;
  final ThemeData theme;
  final ColorScheme colors;

  @override
  Widget build(BuildContext context) {
    final unlocked = badge.unlocked;

    return Container(
      width: 160,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: unlocked
            ? colors.primaryContainer.withValues(alpha: 0.72)
            : colors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: unlocked ? colors.primary : colors.outlineVariant,
          width: unlocked ? 1.4 : 1.0,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 18,
                backgroundColor:
                    unlocked ? colors.primary : colors.surfaceContainerHigh,
                child: Icon(
                  badge.icon,
                  size: 18,
                  color: unlocked ? colors.onPrimary : colors.onSurfaceVariant,
                ),
              ),
              const Spacer(),
              Icon(
                unlocked ? Icons.check_circle_rounded : Icons.lock_outline_rounded,
                size: 18,
                color: unlocked ? colors.primary : colors.onSurfaceVariant,
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            badge.title,
            style: theme.textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w800,
              color: unlocked ? colors.onPrimaryContainer : colors.onSurface,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            badge.requirement,
            style: theme.textTheme.bodySmall?.copyWith(
              color: unlocked
                  ? colors.onPrimaryContainer.withValues(alpha: 0.85)
                  : colors.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}
