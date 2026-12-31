import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../widgets/section_header.dart';

class InterviewGuideScreen extends StatelessWidget {
  const InterviewGuideScreen({super.key});

  static const _fresherExample =
      'Good morning, thank you for having me. I am [Your Name], a recent '
      '[Degree] graduate from [College Name]. During my studies, I built '
      '[Project Name] using [Skill/Tool], which strengthened my problem-solving '
      'and teamwork skills. I am excited to start my career as a [Target Role] '
      'and contribute to your team while continuing to learn.';

  static const _experiencedExample =
      'Hi, I am [Your Name], a [Current Role] with [X] years of experience in '
      '[Domain]. In my current role at [Company], I focused on [Key Achievement '
      'or Impact]. I am now looking for an opportunity like this one to take on '
      'greater ownership and bring my strengths in [Skill 1] and [Skill 2] to '
      'your team.';

  void _copyExample(BuildContext context, String label, String text) {
    Clipboard.setData(ClipboardData(text: text));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$label copied to clipboard'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Interview Introduction Guide')),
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
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'JOB INTERVIEW GUIDE',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1.1,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'Answer "Tell me about yourself" with confidence',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 21,
                    fontWeight: FontWeight.w800,
                    height: 1.25,
                  ),
                ),
                SizedBox(height: 10),
                Text(
                  'Use the simple Present → Past → Future formula to stay clear, natural, and under 60 seconds.',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          const SectionHeader(
            title: 'The 3-Step Formula',
            subtitle: 'Keep your introduction short, structured, and relevant',
          ),
          const SizedBox(height: 12),
          const _StepCard(
            step: '1',
            title: 'Present — Who you are now',
            description:
                'Greet politely, state your name, and briefly mention your current role, degree, or main skill area.',
          ),
          const SizedBox(height: 10),
          const _StepCard(
            step: '2',
            title: 'Past — What you have done',
            description:
                'Share 1–2 relevant projects, internships, or achievements that prove your skills.',
          ),
          const SizedBox(height: 10),
          const _StepCard(
            step: '3',
            title: 'Future — Why this role',
            description:
                'Connect your career goal to the company and explain what you are excited to contribute.',
          ),
          const SizedBox(height: 24),
          const SectionHeader(
            title: 'Simple Examples',
            subtitle: 'Customize the bracketed parts and practice out loud',
          ),
          const SizedBox(height: 12),
          _ExampleCard(
            label: 'Fresher / Student',
            text: _fresherExample,
            onCopy: () =>
                _copyExample(context, 'Fresher example', _fresherExample),
          ),
          const SizedBox(height: 12),
          _ExampleCard(
            label: 'Experienced Professional',
            text: _experiencedExample,
            onCopy: () => _copyExample(
              context,
              'Professional example',
              _experiencedExample,
            ),
          ),
          const SizedBox(height: 24),
          const SectionHeader(
            title: 'Useful Confidence Tips',
            subtitle: 'Small habits that make a strong first impression',
          ),
          const SizedBox(height: 12),
          const _TipTile(
            icon: Icons.timer_outlined,
            title: 'Aim for 45–60 seconds',
            subtitle: 'Short and focused keeps the interviewer engaged.',
          ),
          const SizedBox(height: 8),
          const _TipTile(
            icon: Icons.visibility_outlined,
            title: 'Smile and keep steady eye contact',
            subtitle: 'Warm body language communicates calm confidence.',
          ),
          const SizedBox(height: 8),
          const _TipTile(
            icon: Icons.record_voice_over_outlined,
            title: 'Don’t memorize word-for-word',
            subtitle: 'Remember key bullet points so your answer sounds natural.',
          ),
          const SizedBox(height: 8),
          const _TipTile(
            icon: Icons.work_outline_rounded,
            title: 'Tailor it to the job description',
            subtitle: 'Highlight the exact skills the interviewer cares about.',
          ),
          const SizedBox(height: 8),
          const _TipTile(
            icon: Icons.check_circle_outline_rounded,
            title: 'Finish with a clean closing line',
            subtitle: 'End with why you are excited about this opportunity.',
          ),
          const SizedBox(height: 24),
          Card(
            color: colors.errorContainer.withValues(alpha: 0.55),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.info_outline_rounded,
                          color: colors.onErrorContainer),
                      const SizedBox(width: 8),
                      Text(
                        'What to Avoid',
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                          color: colors.onErrorContainer,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '• Reciting your entire resume line by line\n'
                    '• Sharing overly personal details unrelated to the job\n'
                    '• Speaking too fast out of nervousness — pause and breathe',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: colors.onErrorContainer,
                      height: 1.5,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _StepCard extends StatelessWidget {
  const _StepCard({
    required this.step,
    required this.title,
    required this.description,
  });

  final String step;
  final String title;
  final String description;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Card(
      color: colors.surfaceContainerLow,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(
              radius: 16,
              backgroundColor: colors.primaryContainer,
              child: Text(
                step,
                style: TextStyle(
                  color: colors.onPrimaryContainer,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    description,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: colors.onSurfaceVariant,
                      height: 1.4,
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

class _ExampleCard extends StatelessWidget {
  const _ExampleCard({
    required this.label,
    required this.text,
    required this.onCopy,
  });

  final String label;
  final String text;
  final VoidCallback onCopy;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Card(
      color: colors.surfaceContainerHigh,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    label,
                    style: theme.textTheme.labelLarge?.copyWith(
                      color: colors.primary,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                TextButton.icon(
                  onPressed: onCopy,
                  icon: const Icon(Icons.copy_rounded, size: 18),
                  label: const Text('Copy'),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              text,
              style: theme.textTheme.bodyLarge?.copyWith(height: 1.45),
            ),
          ],
        ),
      ),
    );
  }
}

class _TipTile extends StatelessWidget {
  const _TipTile({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Card(
      color: colors.surfaceContainerLow,
      child: ListTile(
        leading: Icon(icon, color: colors.primary),
        title: Text(
          title,
          style: theme.textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
        subtitle: Text(
          subtitle,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: colors.onSurfaceVariant,
          ),
        ),
      ),
    );
  }
}
