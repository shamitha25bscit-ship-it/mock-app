import 'package:material_ui/material_ui.dart';

import '../models/achievement_badge.dart';
import '../service/progress_storage.dart';
import '../widgets/achievement_badges_section.dart';
import '../widgets/section_header.dart';

class ProgressDashboardScreen extends StatefulWidget {
  const ProgressDashboardScreen({
    super.key,
    this.storage = const ProgressStorage(),
  });

  final ProgressStorage storage;

  static const List<String> allTopics = [
    'Self Introduction',
    'Elevator Pitch',
    'Body Language',
    'Eye Contact',
    'Voice Tone & Pacing',
    'Active Listening',
    'Storytelling (STAR)',
    'Small Talk',
  ];

  static const List<String> practiceActivities = [
    'Write your personal self introduction',
    'Record a 30-second voice pitch',
    'Read the Job Interview Guide',
    'Copy a script from the Sample Intro Library',
    'Complete today’s 2-minute daily checklist',
  ];

  @override
  State<ProgressDashboardScreen> createState() =>
      _ProgressDashboardScreenState();
}

class _ProgressDashboardScreenState extends State<ProgressDashboardScreen> {
  Set<String> _completedTopics = {};
  Set<String> _completedActivities = {};
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final snapshot = await widget.storage.load();
    if (!mounted) return;
    setState(() {
      _completedTopics = Set<String>.from(snapshot.completedTopics);
      _completedActivities = Set<String>.from(snapshot.completedActivities);
      _isLoading = false;
    });
  }

  Future<void> _persist() {
    return widget.storage.save(
      ProgressSnapshot(
        completedTopics: _completedTopics,
        completedActivities: _completedActivities,
      ),
    );
  }

  void _toggleTopic(String topic) {
    setState(() {
      if (_completedTopics.contains(topic)) {
        _completedTopics.remove(topic);
      } else {
        _completedTopics.add(topic);
      }
    });
    _persist();
  }

  void _toggleActivity(String activity) {
    setState(() {
      if (_completedActivities.contains(activity)) {
        _completedActivities.remove(activity);
      } else {
        _completedActivities.add(activity);
      }
    });
    _persist();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    final completedList = ProgressDashboardScreen.allTopics
        .where(_completedTopics.contains)
        .toList();
    final pendingList = ProgressDashboardScreen.allTopics
        .where((t) => !_completedTopics.contains(t))
        .toList();

    final totalUnits = ProgressDashboardScreen.allTopics.length +
        ProgressDashboardScreen.practiceActivities.length;
    final doneUnits = completedList.length + _completedActivities.length;
    final progress = totalUnits == 0 ? 0.0 : doneUnits / totalUnits;
    final percent = (progress * 100).round();
    final badges = AchievementBadge.evaluate(
      completedTopics: completedList.length,
      totalTopics: ProgressDashboardScreen.allTopics.length,
      completedActivities: _completedActivities.length,
      totalActivities: ProgressDashboardScreen.practiceActivities.length,
    );

    return Scaffold(
      appBar: AppBar(title: const Text('Progress Dashboard')),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
              children: [
                Container(
                  padding: const EdgeInsets.all(22),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [colors.primary, colors.tertiary],
                    ),
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'LEARNING PROGRESS',
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 1.1,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            '$percent%',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 40,
                              fontWeight: FontWeight.w900,
                              height: 1.0,
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.only(bottom: 6),
                              child: Text(
                                '$doneUnits of $totalUnits milestones done',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(999),
                        child: LinearProgressIndicator(
                          value: progress,
                          minHeight: 8,
                          backgroundColor: Colors.white.withValues(alpha: 0.25),
                          valueColor:
                              const AlwaysStoppedAnimation<Color>(Colors.white),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: _StatCard(
                        label: 'Completed',
                        value: '${completedList.length}',
                        icon: Icons.check_circle_outline_rounded,
                        color: colors.primary,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: _StatCard(
                        label: 'Pending',
                        value: '${pendingList.length}',
                        icon: Icons.hourglass_empty_rounded,
                        color: colors.tertiary,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: _StatCard(
                        label: 'Activities',
                        value:
                            '${_completedActivities.length}/${ProgressDashboardScreen.practiceActivities.length}',
                        icon: Icons.bolt_rounded,
                        color: colors.secondary,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 26),
                AchievementBadgesSection(badges: badges),
                const SizedBox(height: 26),
                SectionHeader(
                  title: 'Pending Topics',
                  subtitle: pendingList.isEmpty
                      ? 'Great job! All topics are completed'
                      : '${pendingList.length} left — tap to mark complete',
                ),
                const SizedBox(height: 10),
                if (pendingList.isEmpty)
                  Card(
                    color: colors.primaryContainer.withValues(alpha: 0.5),
                    child: const Padding(
                      padding: EdgeInsets.all(16),
                      child: Row(
                        children: [
                          Icon(Icons.emoji_events_outlined),
                          SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              'You have completed every communication topic!',
                              style: TextStyle(fontWeight: FontWeight.w600),
                            ),
                          ),
                        ],
                      ),
                    ),
                  )
                else
                  Card(
                    color: colors.surfaceContainerLow,
                    child: Column(
                      children: [
                        for (var i = 0; i < pendingList.length; i++) ...[
                          CheckboxListTile(
                            value: false,
                            title: Text(pendingList[i]),
                            onChanged: (_) => _toggleTopic(pendingList[i]),
                          ),
                          if (i < pendingList.length - 1)
                            Divider(height: 1, color: colors.outlineVariant),
                        ],
                      ],
                    ),
                  ),
                const SizedBox(height: 24),
                SectionHeader(
                  title: 'Completed Topics',
                  subtitle: completedList.isEmpty
                      ? 'Complete a pending topic to see it here'
                      : '${completedList.length} completed',
                ),
                const SizedBox(height: 10),
                if (completedList.isEmpty)
                  Card(
                    color: colors.surfaceContainerLow,
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Text(
                        'No completed topics yet. Start with any topic above!',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                    ),
                  )
                else
                  Card(
                    color: colors.surfaceContainerLow,
                    child: Column(
                      children: [
                        for (var i = 0; i < completedList.length; i++) ...[
                          CheckboxListTile(
                            value: true,
                            title: Text(
                              completedList[i],
                              style: TextStyle(
                                decoration: TextDecoration.lineThrough,
                                color: colors.onSurfaceVariant,
                              ),
                            ),
                            onChanged: (_) => _toggleTopic(completedList[i]),
                          ),
                          if (i < completedList.length - 1)
                            Divider(height: 1, color: colors.outlineVariant),
                        ],
                      ],
                    ),
                  ),
                const SizedBox(height: 24),
                SectionHeader(
                  title: 'Practice Activities',
                  subtitle:
                      '${_completedActivities.length} of ${ProgressDashboardScreen.practiceActivities.length} completed',
                ),
                const SizedBox(height: 10),
                Card(
                  color: colors.surfaceContainerLow,
                  child: Column(
                    children: [
                      for (var i = 0;
                          i < ProgressDashboardScreen.practiceActivities.length;
                          i++) ...[
                        CheckboxListTile(
                          value: _completedActivities.contains(
                            ProgressDashboardScreen.practiceActivities[i],
                          ),
                          title: Text(
                            ProgressDashboardScreen.practiceActivities[i],
                            style: theme.textTheme.bodyMedium?.copyWith(
                              decoration: _completedActivities.contains(
                                ProgressDashboardScreen.practiceActivities[i],
                              )
                                  ? TextDecoration.lineThrough
                                  : null,
                            ),
                          ),
                          onChanged: (_) => _toggleActivity(
                            ProgressDashboardScreen.practiceActivities[i],
                          ),
                        ),
                        if (i <
                            ProgressDashboardScreen.practiceActivities.length -
                                1)
                          Divider(height: 1, color: colors.outlineVariant),
                      ],
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
  });

  final String label;
  final String value;
  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    return Card(
      color: colors.surfaceContainerLow,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 14),
        child: Column(
          children: [
            Icon(icon, color: color, size: 22),
            const SizedBox(height: 6),
            Text(
              value,
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.labelSmall?.copyWith(
                color: colors.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
