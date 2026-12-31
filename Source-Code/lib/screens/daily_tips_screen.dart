import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../widgets/daily_reminder_card.dart';
import '../widgets/section_header.dart';

class DailyTip {
  const DailyTip({
    required this.title,
    required this.category,
    required this.body,
    required this.suggestion,
    required this.icon,
  });

  final String title;
  final String category;
  final String body;
  final String suggestion;
  final IconData icon;
}

class _SpeakingGuide {
  const _SpeakingGuide({
    required this.title,
    required this.summary,
    required this.steps,
    required this.icon,
  });

  final String title;
  final String summary;
  final List<String> steps;
  final IconData icon;
}

class DailyTipsScreen extends StatefulWidget {
  const DailyTipsScreen({super.key});

  static const List<DailyTip> tips = [
    DailyTip(
      title: 'Pause Instead of Using Fillers',
      category: 'Clarity',
      body:
          'A calm one-second pause sounds thoughtful and confident, while '
          '"um", "uh", or "like" can weaken a strong point.',
      suggestion: 'Finish each sentence, close your lips for a beat, then continue.',
      icon: Icons.pause_circle_outline_rounded,
    ),
    DailyTip(
      title: 'Lead With Your Main Point',
      category: 'Structure',
      body:
          'Busy listeners appreciate clarity. State your conclusion first, then '
          'share one or two supporting details.',
      suggestion: 'Try: "My recommendation is X because of A and B."',
      icon: Icons.lightbulb_outline_rounded,
    ),
    DailyTip(
      title: 'Slow Down by 10%',
      category: 'Voice',
      body:
          'Nerves naturally speed up speech. Speaking slightly slower improves '
          'pronunciation and makes you sound composed.',
      suggestion: 'Take one slow breath before answering any question.',
      icon: Icons.speed_rounded,
    ),
    DailyTip(
      title: 'Smile Through Your Greeting',
      category: 'Warmth',
      body:
          'A genuine smile changes the tone of your voice, even on phone calls '
          'and online meetings.',
      suggestion: 'Smile right as you say "Good morning" or "Hello everyone".',
      icon: Icons.sentiment_satisfied_alt_rounded,
    ),
    DailyTip(
      title: 'Listen to Understand, Not Reply',
      category: 'Active Listening',
      body:
          'Reflecting back a key phrase shows respect and builds instant trust '
          'with classmates, interviewers, and teammates.',
      suggestion: 'Say: "If I heard you right, you are focusing on..."',
      icon: Icons.hearing_outlined,
    ),
  ];

  static const List<_SpeakingGuide> _guidance = [
    _SpeakingGuide(
      title: 'Opening Strong in Meetings',
      summary: 'Earn attention in your first 10 seconds.',
      steps: [
        'Sit or stand tall with relaxed shoulders.',
        'Greet the group clearly and state the purpose of your update.',
        'Avoid apologizing before you begin speaking.',
      ],
      icon: Icons.groups_outlined,
    ),
    _SpeakingGuide(
      title: 'Answering Tough Questions',
      summary: 'Stay calm when caught off guard.',
      steps: [
        'Pause briefly and thank them for the question.',
        'Break your answer into 2 clear points (Point -> Example).',
        'If you do not know, say so honestly and explain how you would find out.',
      ],
      icon: Icons.psychology_outlined,
    ),
    _SpeakingGuide(
      title: 'Body Language & Presence',
      summary: 'Align your posture and voice with your message.',
      steps: [
        'Keep steady, natural eye contact while making key points.',
        'Use open, relaxed hand gestures near waist-to-chest height.',
        'End statements with a steady downward tone instead of sounding unsure.',
      ],
      icon: Icons.accessibility_new_rounded,
    ),
  ];

  static const List<String> _checklistItems = [
    'Read one self introduction out loud slowly',
    'Practice a 1-second pause between key sentences',
    'Use steady eye contact during a conversation today',
    'Replace one filler word ("um"/"like") with silence',
  ];

  static DailyTip tipOfTheDay() {
    final dayOfYear = DateTime.now().difference(
      DateTime(DateTime.now().year, 1, 1),
    ).inDays;
    return tips[dayOfYear % tips.length];
  }

  @override
  State<DailyTipsScreen> createState() => _DailyTipsScreenState();
}

class _DailyTipsScreenState extends State<DailyTipsScreen> {
  final Set<int> _checked = {};

  void _copyTip(DailyTip tip) {
    Clipboard.setData(
      ClipboardData(text: '${tip.title}: ${tip.body} Tip: ${tip.suggestion}'),
    );
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('"${tip.title}" copied'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final todayTip = DailyTipsScreen.tipOfTheDay();

    return Scaffold(
      appBar: AppBar(title: const Text('Daily Tips & Guidance')),
      body: ListView(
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
                Row(
                  children: [
                    const Expanded(
                      child: Text(
                        'TIP OF THE DAY',
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 1.1,
                        ),
                      ),
                    ),
                    IconButton(
                      tooltip: 'Copy tip',
                      icon: const Icon(Icons.copy_rounded,
                          color: Colors.white, size: 20),
                      onPressed: () => _copyTip(todayTip),
                    ),
                  ],
                ),
                Text(
                  todayTip.title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 21,
                    fontWeight: FontWeight.w800,
                    height: 1.25,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  todayTip.body,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    height: 1.45,
                  ),
                ),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.16),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(Icons.tips_and_updates_outlined,
                          color: Colors.white, size: 18),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          todayTip.suggestion,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          const DailyReminderCard(),
          const SizedBox(height: 24),
          SectionHeader(
            title: 'Today’s 2-Minute Checklist',
            subtitle:
                '${_checked.length} of ${DailyTipsScreen._checklistItems.length} completed',
          ),
          const SizedBox(height: 10),
          Card(
            color: colors.surfaceContainerLow,
            child: Column(
              children: [
                for (var i = 0;
                    i < DailyTipsScreen._checklistItems.length;
                    i++) ...[
                  CheckboxListTile(
                    value: _checked.contains(i),
                    title: Text(
                      DailyTipsScreen._checklistItems[i],
                      style: theme.textTheme.bodyMedium?.copyWith(
                        decoration: _checked.contains(i)
                            ? TextDecoration.lineThrough
                            : null,
                        color: _checked.contains(i)
                            ? colors.onSurfaceVariant
                            : colors.onSurface,
                      ),
                    ),
                    onChanged: (checked) {
                      setState(() {
                        if (checked == true) {
                          _checked.add(i);
                        } else {
                          _checked.remove(i);
                        }
                      });
                    },
                  ),
                  if (i < DailyTipsScreen._checklistItems.length - 1)
                    Divider(height: 1, color: colors.outlineVariant),
                ],
              ],
            ),
          ),
          const SizedBox(height: 24),
          const SectionHeader(
            title: 'Communication Tips',
            subtitle: 'Small daily suggestions that build lasting confidence',
          ),
          const SizedBox(height: 12),
          for (final tip in DailyTipsScreen.tips) ...[
            Card(
              color: colors.surfaceContainerLow,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(9),
                          decoration: BoxDecoration(
                            color: colors.primaryContainer,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(
                            tip.icon,
                            size: 20,
                            color: colors.onPrimaryContainer,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                tip.category,
                                style: theme.textTheme.labelSmall?.copyWith(
                                  color: colors.primary,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              Text(
                                tip.title,
                                style: theme.textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Text(
                      tip.body,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        height: 1.4,
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Try this: ${tip.suggestion}',
                      style: theme.textTheme.bodySmall?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: colors.onSurface,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 10),
          ],
          const SizedBox(height: 16),
          const SectionHeader(
            title: 'Professional Speaking Guidance',
            subtitle: 'Structured habits for meetings, presentations, and Q&A',
          ),
          const SizedBox(height: 12),
          for (final guide in DailyTipsScreen._guidance) ...[
            Card(
              color: colors.surfaceContainerHigh,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(guide.icon, color: colors.primary),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            guide.title,
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      guide.summary,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: 10),
                    for (final step in guide.steps)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 6),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '• ',
                              style: TextStyle(
                                color: colors.primary,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            Expanded(
                              child: Text(
                                step,
                                style: theme.textTheme.bodyMedium?.copyWith(
                                  height: 1.35,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 10),
          ],
        ],
      ),
    );
  }
}
