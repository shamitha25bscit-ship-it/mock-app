import 'package:material_ui/material_ui.dart';

import '../models/achievement_badge.dart';
import '../service/auth_service.dart';
import '../service/bookmark_service.dart';
import '../service/progress_storage.dart';
import '../widgets/daily_reminder_card.dart';
import '../widgets/section_header.dart';
import 'progress_dashboard_screen.dart';
import 'quiz_screen.dart';
import 'saved_screen.dart';
import 'settings_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({
    super.key,
    this.userName = 'Introva Learner',
    this.userEmail = 'learner@introva.app',
    this.progressStorage = const ProgressStorage(),
    this.onLogout,
  });

  final String userName;
  final String userEmail;
  final ProgressStorage progressStorage;
  final VoidCallback? onLogout;

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final BookmarkService _bookmarks = BookmarkService.instance;
  ProgressSnapshot _progress = const ProgressSnapshot(
    completedTopics: {},
    completedActivities: {},
  );

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    await _bookmarks.ensureLoaded();
    final snapshot = await widget.progressStorage.load();
    if (!mounted) return;
    setState(() => _progress = snapshot);
  }

  Future<void> _openAndRefresh(Widget screen) async {
    await Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => screen),
    );
    await _loadData();
  }

  String _initials(String name) {
    final parts = name.trim().split(RegExp(r'\s+'));
    if (parts.isEmpty || parts.first.isEmpty) return 'I';
    if (parts.length == 1) return parts.first[0].toUpperCase();
    return '${parts.first[0]}${parts.last[0]}'.toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
        actions: [
          IconButton(
            tooltip: 'Settings',
            icon: const Icon(Icons.settings_outlined),
            onPressed: () => _openAndRefresh(
              SettingsScreen(onLogout: widget.onLogout),
            ),
          ),
        ],
      ),
      body: ListenableBuilder(
        listenable: _bookmarks,
        builder: (context, _) {
          final completedTopics = ProgressDashboardScreen.allTopics
              .where(_progress.completedTopics.contains)
              .toList();
          final savedTopics = _bookmarks.bookmarks.toList();
          final totalTopics = ProgressDashboardScreen.allTopics.length;
          final totalActivities =
              ProgressDashboardScreen.practiceActivities.length;
          final completedActivities = _progress.completedActivities.length;
          final totalUnits = totalTopics + totalActivities;
          final doneUnits = completedTopics.length + completedActivities;
          final overallPercent =
              totalUnits == 0 ? 0 : ((doneUnits / totalUnits) * 100).round();
          final badgesUnlocked = AchievementBadge.evaluate(
            completedTopics: completedTopics.length,
            totalTopics: totalTopics,
            completedActivities: completedActivities,
            totalActivities: totalActivities,
          ).where((b) => b.unlocked).length;

          return ListView(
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
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(3),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: Colors.white.withValues(alpha: 0.75),
                          width: 2.5,
                        ),
                      ),
                      child: CircleAvatar(
                        radius: 34,
                        backgroundColor: Colors.white,
                        child: Text(
                          _initials(widget.userName),
                          style: TextStyle(
                            color: colors.primary,
                            fontSize: 24,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            widget.userName,
                            style: theme.textTheme.titleLarge?.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            widget.userEmail,
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: Colors.white.withValues(alpha: 0.88),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.2),
                              borderRadius: BorderRadius.circular(999),
                            ),
                            child: Text(
                              '$badgesUnlocked badges unlocked',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 22),
              const SectionHeader(
                title: 'Learning Statistics',
                subtitle: 'Your live progress across Introva',
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: _ProfileStatTile(
                      label: 'Progress',
                      value: '$overallPercent%',
                      icon: Icons.insights_rounded,
                      color: colors.primary,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _ProfileStatTile(
                      label: 'Completed',
                      value: '${completedTopics.length}/$totalTopics',
                      icon: Icons.check_circle_outline_rounded,
                      color: colors.tertiary,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: _ProfileStatTile(
                      label: 'Saved',
                      value: '${savedTopics.length}',
                      icon: Icons.bookmarks_outlined,
                      color: colors.secondary,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _ProfileStatTile(
                      label: 'Activities',
                      value: '$completedActivities/$totalActivities',
                      icon: Icons.bolt_rounded,
                      color: colors.primary,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 22),
              SectionHeader(
                title: 'Completed Topics',
                subtitle: completedTopics.isEmpty
                    ? 'Mark topics done in Progress Dashboard'
                    : '${completedTopics.length} completed',
              ),
              const SizedBox(height: 10),
              Card(
                color: colors.surfaceContainerLow,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: completedTopics.isEmpty
                      ? Text(
                          'No completed topics yet.',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: colors.onSurfaceVariant,
                          ),
                        )
                      : Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: [
                            for (final topic in completedTopics)
                              Chip(
                                avatar: Icon(
                                  Icons.check_circle_rounded,
                                  size: 16,
                                  color: colors.primary,
                                ),
                                label: Text(topic),
                              ),
                          ],
                        ),
                ),
              ),
              const SizedBox(height: 20),
              SectionHeader(
                title: 'Saved Topics',
                subtitle: savedTopics.isEmpty
                    ? 'Bookmark favorite topics to see them here'
                    : '${savedTopics.length} bookmarked',
              ),
              const SizedBox(height: 10),
              Card(
                color: colors.surfaceContainerLow,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: savedTopics.isEmpty
                      ? Text(
                          'No saved topics yet.',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: colors.onSurfaceVariant,
                          ),
                        )
                      : Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: [
                            for (final topic in savedTopics)
                              Chip(
                                avatar: Icon(
                                  Icons.bookmark_rounded,
                                  size: 16,
                                  color: colors.tertiary,
                                ),
                                label: Text(topic),
                              ),
                          ],
                        ),
                ),
              ),
              const SizedBox(height: 22),
              const DailyReminderCard(),
              const SizedBox(height: 22),
              FilledButton.icon(
                onPressed: () =>
                    _openAndRefresh(const ProgressDashboardScreen()),
                icon: const Icon(Icons.insights_rounded),
                label: const Text('Progress Dashboard'),
              ),
              const SizedBox(height: 10),
              OutlinedButton.icon(
                onPressed: () => _openAndRefresh(const SavedScreen()),
                icon: const Icon(Icons.bookmarks_outlined),
                label: const Text('Saved Topics'),
              ),
              const SizedBox(height: 10),
              OutlinedButton.icon(
                onPressed: () => _openAndRefresh(const QuizScreen()),
                icon: const Icon(Icons.quiz_outlined),
                label: const Text('Confidence Quiz'),
              ),
              if (widget.onLogout != null) ...[
                const SizedBox(height: 10),
                TextButton.icon(
                  onPressed: () async {
                    await AuthService.instance.signOut();
                    if (!mounted) return;
                    widget.onLogout?.call();
                  },
                  icon: Icon(Icons.logout_rounded, color: colors.error),
                  label: Text(
                    'Log Out',
                    style: TextStyle(color: colors.error),
                  ),
                ),
              ],
            ],
          );
        },
      ),
    );
  }
}

class _ProfileStatTile extends StatelessWidget {
  const _ProfileStatTile({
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
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.14),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: color, size: 20),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    value,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  Text(
                    label,
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
