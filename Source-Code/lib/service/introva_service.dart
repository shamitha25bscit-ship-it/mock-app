import 'package:material_ui/material_ui.dart';

import '../models/introva_item.dart';

class IntrovaService {
  const IntrovaService();

  static const List<String> categories = [
    'All',
    'Students',
    'Freshers',
    'Professional',
    'Interview',
    'College Activities',
    'Daily Communication',
  ];

  List<IntrovaItem> getHighlights() {
    return const [
      // Students
      IntrovaItem(
        id: 'student_intro_class',
        title: 'Students Introduction',
        subtitle: 'Clear classroom, seminar, and first-day intro guide',
        category: 'Students',
        icon: Icons.school_outlined,
        keywords: ['student', 'students', 'self', 'intro', 'classroom', 'school'],
        sampleText:
            'Good morning everyone. My name is [Your Name], and I am pursuing '
            '[Degree/Branch] at [College]. My strengths are [Skill 1] and '
            '[Skill 2]. I look forward to learning and growing with this class.',
      ),
      IntrovaItem(
        id: 'student_viva_intro',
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

      // Freshers
      IntrovaItem(
        id: 'freshers_self_intro',
        title: 'Freshers Self Introduction',
        subtitle: 'Confident pitch for placements, internships, and first jobs',
        category: 'Freshers',
        icon: Icons.rocket_launch_outlined,
        keywords: ['fresher', 'freshers', 'self', 'intro', 'placement', 'graduate'],
        sampleText:
            'Hello, I am [Your Name], a recent [Degree] graduate from [College]. '
            'I enjoy [Domain/Skill] and recently completed [Project/Internship]. '
            'I am eager to contribute, learn quickly, and grow with your team.',
      ),
      IntrovaItem(
        id: 'freshers_linkedin_bio',
        title: 'Fresher Profile Summary',
        subtitle: 'Short LinkedIn and resume introduction for newcomers',
        category: 'Freshers',
        icon: Icons.badge_outlined,
        keywords: ['fresher', 'freshers', 'resume', 'linkedin', 'bio', 'self'],
        sampleText:
            'Motivated [Degree] graduate passionate about [Field]. Built '
            '[Project Name] with [Tools], focusing on clean execution and '
            'problem solving. Open to entry-level opportunities.',
      ),

      // Professional
      IntrovaItem(
        id: 'professional_elevator_pitch',
        title: 'Professional Elevator Pitch',
        subtitle: 'Sharp 30-second self intro for meetings and networking',
        category: 'Professional',
        icon: Icons.business_center_outlined,
        keywords: [
          'professional',
          'self',
          'intro',
          'elevator pitch',
          'networking',
          'work',
        ],
        sampleText:
            'Hi, I am [Your Name], a [Role] specializing in [Area]. '
            'I help teams achieve [Result/Outcome] through [Key Strength]. '
            'I would love to learn more about what you are working on.',
      ),
      IntrovaItem(
        id: 'professional_standup',
        title: 'Team Meeting Introduction',
        subtitle: 'Introduce yourself smoothly in cross-team calls',
        category: 'Professional',
        icon: Icons.groups_outlined,
        keywords: ['professional', 'meeting', 'team', 'standup', 'corporate'],
        sampleText:
            'Hi everyone, I am [Your Name] from the [Team] team. I lead '
            '[Responsibility] and am excited to collaborate with you on '
            '[Project Name].',
      ),

      // Interview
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

      // College Activities
      IntrovaItem(
        id: 'college_event_anchoring',
        title: 'College Event & Club Intro',
        subtitle: 'Confident opening for fests, clubs, and cultural events',
        category: 'College Activities',
        icon: Icons.celebration_outlined,
        keywords: [
          'college',
          'activities',
          'club',
          'fest',
          'event',
          'anchoring',
          'topics',
        ],
        sampleText:
            'Good evening everyone! I am [Your Name], representing [Club/Team]. '
            'We are thrilled to welcome you to [Event Name]—get ready for an '
            'inspiring session full of ideas and energy.',
      ),
      IntrovaItem(
        id: 'college_gd_topics',
        title: 'Group Discussion & Debate Topics',
        subtitle: 'Ready prompts for campus GD rounds and speaking clubs',
        category: 'College Activities',
        icon: Icons.forum_outlined,
        keywords: [
          'college',
          'activities',
          'topics',
          'group discussion',
          'gd',
          'debate',
        ],
        sampleText:
            'Try these topics: (1) Skills vs. degrees in hiring, '
            '(2) AI as a creative partner for students, '
            '(3) Turning stage fear into confident storytelling.',
      ),

      // Daily Communication
      IntrovaItem(
        id: 'daily_small_talk',
        title: 'Everyday Conversation Starters',
        subtitle: 'Natural openers for friends, classmates, and new people',
        category: 'Daily Communication',
        icon: Icons.chat_bubble_outline_rounded,
        keywords: [
          'daily',
          'communication',
          'conversation',
          'small talk',
          'speaking',
          'topics',
        ],
        sampleText:
            'Keep it simple and warm: "Hey, how is your day going?", '
            '"What are you working on lately?", or "I noticed you are into '
            '[Interest]—how did you get started?"',
      ),
      IntrovaItem(
        id: 'daily_confidence_tips',
        title: 'Daily Speaking Confidence Habits',
        subtitle: 'Short voice, posture, and eye-contact drills for every day',
        category: 'Daily Communication',
        icon: Icons.record_voice_over_outlined,
        keywords: [
          'daily',
          'communication',
          'confidence',
          'habits',
          'voice',
          'self',
        ],
        sampleText:
            'Practice for 2 minutes daily: relax your shoulders, pause for a '
            'breath before speaking, maintain gentle eye contact, and finish '
            'your sentences clearly without rushing.',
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
