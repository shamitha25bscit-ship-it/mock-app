import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../service/bookmark_service.dart';
import 'saved_screen.dart';

class TopicGuide {
  const TopicGuide({
    required this.title,
    required this.icon,
    required this.meaning,
    required this.explanation,
    required this.sampleIntro,
    required this.practicalExample,
  });

  final String title;
  final IconData icon;
  final String meaning;
  final String explanation;
  final String sampleIntro;
  final String practicalExample;
}

class TopicsGuideScreen extends StatefulWidget {
  const TopicsGuideScreen({super.key});

  static const List<TopicGuide> topics = [
    TopicGuide(
      title: 'Self Introduction',
      icon: Icons.person_outline_rounded,
      meaning: 'Telling people who you are clearly and briefly.',
      explanation:
          'A good self introduction builds a warm first impression in classes, events, and interviews.',
      sampleIntro:
          'Hi, I am [Your Name], a [Student/Role] passionate about [Field]. '
          'I enjoy learning through projects and connecting with new people.',
      practicalExample:
          'At a college seminar: "Good morning, I am Riya, a 2nd-year B.Sc. IT '
          'student at XYZ College. I build Flutter apps and love solving real '
          'everyday problems."',
    ),
    TopicGuide(
      title: 'Elevator Pitch',
      icon: Icons.bolt_rounded,
      meaning: 'A short 30-second summary of your skills and goals.',
      explanation:
          'Called an elevator pitch because it should be quick enough to deliver during a short ride.',
      sampleIntro:
          'I am [Your Name], focused on [Skill/Area]. I recently created '
          '[Project], and I am looking to grow in [Target Role].',
      practicalExample:
          'At a job fair: "Hi, I am Kabir, a fresher skilled in Python and '
          'data analysis. I built a campus attendance dashboard and would love '
          'to explore internship roles here."',
    ),
    TopicGuide(
      title: 'Body Language',
      icon: Icons.accessibility_new_rounded,
      meaning: 'Communicating confidence without using words.',
      explanation:
          'Your posture, smile, and hand gestures often speak louder than your sentences.',
      sampleIntro:
          'Before speaking, stand tall, relax your shoulders, smile naturally, '
          'and keep your hands open rather than crossed.',
      practicalExample:
          'In an interview, sitting upright with a calm smile makes you appear '
          'prepared and approachable even before answering question one.',
    ),
    TopicGuide(
      title: 'Eye Contact',
      icon: Icons.visibility_outlined,
      meaning: 'Looking politely at the listener while speaking.',
      explanation:
          'Steady eye contact shows honesty, respect, and focus without staring.',
      sampleIntro:
          'Look at the person speaking to you, and when presenting to a group, '
          'shift your gaze calmly across the room.',
      practicalExample:
          'During a group discussion, glance at the person who spoke before '
          'you as you add your point: "I agree with what Maya mentioned, and..."',
    ),
    TopicGuide(
      title: 'Voice Tone & Pacing',
      icon: Icons.record_voice_over_outlined,
      meaning: 'How clearly, warmly, and steadily you speak.',
      explanation:
          'Speaking too fast sounds nervous. Short pauses give listeners time to absorb your message.',
      sampleIntro:
          'Take one calm breath before your greeting, speak clearly, and pause '
          'briefly after your name and key points.',
      practicalExample:
          'Instead of rushing through "HiImAaravfromCS", say: "Hi, I am Aarav. '
          '(pause) I am studying Computer Science."',
    ),
    TopicGuide(
      title: 'Active Listening',
      icon: Icons.hearing_outlined,
      meaning: 'Paying full attention instead of just waiting to talk.',
      explanation:
          'Good communicators listen carefully, nod, and respond directly to what was said.',
      sampleIntro:
          'Show you are listening with simple replies like "That makes sense" '
          'or "Could you tell me more about that?"',
      practicalExample:
          'After an interviewer finishes describing a role, summarize briefly: '
          '"So the team focuses heavily on mobile usability—that really excites me."',
    ),
    TopicGuide(
      title: 'Storytelling (STAR)',
      icon: Icons.auto_stories_outlined,
      meaning: 'Sharing achievements as a clear short story.',
      explanation:
          'STAR stands for Situation, Task, Action, and Result—perfect for interviews and vivas.',
      sampleIntro:
          'In [Situation], my goal was [Task]. I took action by [Action], which '
          'resulted in [Result].',
      practicalExample:
          '"During our hackathon (S), our app kept crashing (T). I debugged the '
          'state logic and added tests (A), so our team finished 2nd place (R)."',
    ),
    TopicGuide(
      title: 'Small Talk',
      icon: Icons.chat_bubble_outline_rounded,
      meaning: 'Light, friendly conversation that breaks the ice.',
      explanation:
          'Simple everyday openers help you start conversations easily with classmates or colleagues.',
      sampleIntro:
          'Start with something shared: "Hi, how are you finding the event so '
          'far?" or "What are you working on these days?"',
      practicalExample:
          'Before a workshop begins: "Hey, is this your first time attending a '
          'Flutter session? I am excited to try building the sample app."',
    ),
  ];

  @override
  State<TopicsGuideScreen> createState() => _TopicsGuideScreenState();
}

class _TopicsGuideScreenState extends State<TopicsGuideScreen> {
  final BookmarkService _bookmarks = BookmarkService.instance;

  @override
  void initState() {
    super.initState();
    _bookmarks.ensureLoaded();
  }

  void _copy(BuildContext context, String label, String text) {
    Clipboard.setData(ClipboardData(text: text));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$label copied'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  Future<void> _toggleBookmark(String title) async {
    final wasSaved = _bookmarks.isBookmarked(title);
    await _bookmarks.toggle(title);
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          wasSaved ? 'Removed "$title" from Saved' : 'Saved "$title"',
        ),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Important Topics'),
        actions: [
          IconButton(
            tooltip: 'Saved topics',
            icon: const Icon(Icons.bookmarks_outlined),
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => const SavedScreen(),
                ),
              );
            },
          ),
        ],
      ),
      body: ListenableBuilder(
        listenable: _bookmarks,
        builder: (context, _) => ListView.separated(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
          itemCount: TopicsGuideScreen.topics.length + 1,
          separatorBuilder: (_, _) => const SizedBox(height: 12),
          itemBuilder: (context, index) {
            if (index == 0) {
              return Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [colors.primary, colors.tertiary],
                  ),
                  borderRadius: BorderRadius.circular(22),
                ),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'COMMUNICATION ESSENTIALS',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 1.1,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Important topics explained simply',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    SizedBox(height: 6),
                    Text(
                      'Bookmark your favorite topics to find them quickly in Saved.',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              );
            }

            final topic = TopicsGuideScreen.topics[index - 1];
            final saved = _bookmarks.isBookmarked(topic.title);

            return Card(
              color: colors.surfaceContainerLow,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: colors.primaryContainer,
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Icon(
                            topic.icon,
                            color: colors.onPrimaryContainer,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            topic.title,
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                        IconButton(
                          tooltip: saved ? 'Remove bookmark' : 'Bookmark topic',
                          icon: Icon(
                            saved
                                ? Icons.bookmark_rounded
                                : Icons.bookmark_border_rounded,
                            color: saved ? colors.primary : null,
                          ),
                          onPressed: () => _toggleBookmark(topic.title),
                        ),
                        IconButton(
                          tooltip: 'Copy sample intro',
                          icon: const Icon(Icons.copy_rounded, size: 20),
                          onPressed: () => _copy(
                            context,
                            topic.title,
                            topic.sampleIntro,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    _SectionBlock(
                      label: 'Simple Meaning',
                      text: topic.meaning,
                      labelColor: colors.primary,
                    ),
                    const SizedBox(height: 10),
                    _SectionBlock(
                      label: 'Why It Matters',
                      text: topic.explanation,
                      labelColor: colors.onSurfaceVariant,
                    ),
                    const SizedBox(height: 12),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: colors.surfaceContainerHigh,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: _SectionBlock(
                        label: 'Sample Intro',
                        text: topic.sampleIntro,
                        labelColor: colors.tertiary,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: colors.secondaryContainer.withValues(alpha: 0.5),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: _SectionBlock(
                        label: 'Practical Example',
                        text: topic.practicalExample,
                        labelColor: colors.onSecondaryContainer,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _SectionBlock extends StatelessWidget {
  const _SectionBlock({
    required this.label,
    required this.text,
    required this.labelColor,
  });

  final String label;
  final String text;
  final Color labelColor;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: theme.textTheme.labelMedium?.copyWith(
            color: labelColor,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 3),
        Text(
          text,
          style: theme.textTheme.bodyMedium?.copyWith(height: 1.4),
        ),
      ],
    );
  }
}
