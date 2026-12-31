import 'package:material_ui/material_ui.dart';

class AchievementBadge {
  const AchievementBadge({
    required this.id,
    required this.title,
    required this.requirement,
    required this.icon,
    required this.unlocked,
  });

  final String id;
  final String title;
  final String requirement;
  final IconData icon;
  final bool unlocked;

  static List<AchievementBadge> evaluate({
    required int completedTopics,
    required int totalTopics,
    required int completedActivities,
    required int totalActivities,
  }) {
    final allTopicsDone = totalTopics > 0 && completedTopics >= totalTopics;
    final allActivitiesDone =
        totalActivities > 0 && completedActivities >= totalActivities;

    return [
      AchievementBadge(
        id: 'first_step',
        title: 'First Step',
        requirement: 'Complete 1 topic',
        icon: Icons.flag_rounded,
        unlocked: completedTopics >= 1,
      ),
      AchievementBadge(
        id: 'rising_speaker',
        title: 'Rising Speaker',
        requirement: 'Complete 3 topics',
        icon: Icons.trending_up_rounded,
        unlocked: completedTopics >= 3,
      ),
      AchievementBadge(
        id: 'halfway_hero',
        title: 'Halfway Hero',
        requirement: 'Complete ${(totalTopics / 2).ceil()} topics',
        icon: Icons.auto_awesome_rounded,
        unlocked: completedTopics >= (totalTopics / 2).ceil(),
      ),
      AchievementBadge(
        id: 'topic_master',
        title: 'Topic Master',
        requirement: 'Complete all $totalTopics topics',
        icon: Icons.workspace_premium_rounded,
        unlocked: allTopicsDone,
      ),
      AchievementBadge(
        id: 'action_taker',
        title: 'Action Taker',
        requirement: 'Complete 1 activity',
        icon: Icons.bolt_rounded,
        unlocked: completedActivities >= 1,
      ),
      AchievementBadge(
        id: 'practice_pro',
        title: 'Practice Pro',
        requirement: 'Complete all $totalActivities activities',
        icon: Icons.mic_rounded,
        unlocked: allActivitiesDone,
      ),
      AchievementBadge(
        id: 'introva_champion',
        title: 'Introva Champion',
        requirement: 'Complete all topics & activities',
        icon: Icons.emoji_events_rounded,
        unlocked: allTopicsDone && allActivitiesDone,
      ),
    ];
  }
}
