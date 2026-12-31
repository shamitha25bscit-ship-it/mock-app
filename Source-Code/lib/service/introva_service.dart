import 'package:material_ui/material_ui.dart';

import '../models/introva_item.dart';

class IntrovaService {
  const IntrovaService();

  static const List<String> categories = [
    'All',
    'Self Intro',
    'Students',
    'Topics',
    'Interview',
  ];

  List<IntrovaItem> getHighlights() {
    return const [
      IntrovaItem(
        id: 'self_intro_basic',
        title: 'Self Introduction',
        subtitle: 'Confident 30-second personal introduction template',
        category: 'Self Intro',
        icon: Icons.record_voice_over_outlined,
        keywords: ['self', 'intro', 'introduction', 'elevator pitch', 'bio'],
        sampleText:
            'Hi, I am [Your Name]. I am passionate about [Your Interest/Field]. '
            'Recently, I have been working on [Key Project or Achievement], and '
            'I am excited to connect, learn, and contribute with confidence.',
      ),
      IntrovaItem(
        id: 'self_intro_networking',
        title: 'Self Intro for Networking',
        subtitle: 'Friendly conversation starter for events and meetups',
        category: 'Self Intro',
        icon: Icons.handshake_outlined,
        keywords: ['self', 'intro', 'networking', 'casual', 'meetup'],
        sampleText:
            'Hello! I am [Your Name], currently focused on [Your Area]. '
            'I enjoy exploring new ideas around [Topic]. What brought you here today?',
      ),
      IntrovaItem(
        id: 'student_intro_class',
        title: 'Students Introduction',
        subtitle: 'Clear classroom, seminar, and fresher intro guide',
        category: 'Students',
        icon: Icons.school_outlined,
        keywords: [
          'student',
          'students',
          'college',
          'fresher',
          'classroom',
          'intro',
          'introduction',
        ],
        sampleText:
            'Good morning everyone. My name is [Your Name], and I am pursuing '
            '[Degree/Branch] at [College]. My strengths are [Skill 1] and '
            '[Skill 2]. I look forward to building practical projects and growing '
            'with this class.',
      ),
      IntrovaItem(
        id: 'student_intro_viva',
        title: 'Student Project Viva Intro',
        subtitle: 'Structured opening for academic demos and vivas',
        category: 'Students',
        icon: Icons.co_present_outlined,
        keywords: ['student', 'students', 'viva', 'project', 'demo', 'seminar'],
        sampleText:
            'Respected panel, I am [Your Name]. Today I am presenting '
            '[Project Title], built to solve [Problem Statement] using '
            '[Key Technology]. Let me walk you through the main outcome.',
      ),
      IntrovaItem(
        id: 'topics_speaking',
        title: 'Public Speaking Topics',
        subtitle: 'Trending ideas for speeches, debates, and presentations',
        category: 'Topics',
        icon: Icons.campaign_outlined,
        keywords: ['topic', 'topics', 'speech', 'presentation', 'debate'],
        sampleText:
            'Try these topics: (1) How daily habits shape confidence, '
            '(2) AI as a creative partner for students, '
            '(3) Turning stage fear into clear storytelling.',
      ),
      IntrovaItem(
        id: 'topics_gd',
        title: 'Group Discussion Topics',
        subtitle: 'Practical prompts for campus and placement GD rounds',
        category: 'Topics',
        icon: Icons.forum_outlined,
        keywords: ['topic', 'topics', 'group discussion', 'gd', 'placement'],
        sampleText:
            'Popular GD prompts: Remote work vs. office collaboration, '
            'Skills vs. degrees in hiring, and Sustainable technology on campus.',
      ),
      IntrovaItem(
        id: 'interview_intro',
        title: 'Interview Introduction',
        subtitle: 'Answer "Tell me about yourself" with clarity and structure',
        category: 'Interview',
        icon: Icons.work_outline_rounded,
        keywords: ['interview', 'hr', 'tell me about yourself', 'job', 'career'],
        sampleText:
            'Thank you for the opportunity. I am [Your Name], a [Role/Student] '
            'with hands-on experience in [Skill/Project]. I am drawn to this role '
            'because I want to apply my strengths to [Impact Area].',
      ),
      IntrovaItem(
        id: 'interview_hr_qa',
        title: 'Interview HR Q&A Prep',
        subtitle: 'Core behavioral questions using the STAR method',
        category: 'Interview',
        icon: Icons.quiz_outlined,
        keywords: ['interview', 'questions', 'qa', 'hr', 'star', 'behavioral'],
        sampleText:
            'Structure answers with STAR: Situation (context), Task (your goal), '
            'Action (what you did), and Result (measurable outcome).',
      ),
    ];
  }

  List<IntrovaItem> search(String query, {String category = 'All'}) {
    final normalizedQuery = query.trim().toLowerCase();
    return getHighlights().where((item) {
      final matchesCategory = category == 'All' || item.category == category;
      if (!matchesCategory) return false;
      if (normalizedQuery.isEmpty) return true;

      return item.title.toLowerCase().contains(normalizedQuery) ||
          item.subtitle.toLowerCase().contains(normalizedQuery) ||
          item.category.toLowerCase().contains(normalizedQuery) ||
          item.keywords.any((k) => k.toLowerCase().contains(normalizedQuery));
    }).toList();
  }
}
