import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

class SampleIntroduction {
  const SampleIntroduction({
    required this.id,
    required this.group,
    required this.title,
    required this.duration,
    required this.contextLabel,
    required this.script,
    required this.icon,
  });

  final String id;
  final String group;
  final String title;
  final String duration;
  final String contextLabel;
  final String script;
  final IconData icon;
}

class IntroLibraryScreen extends StatefulWidget {
  const IntroLibraryScreen({super.key});

  static const List<String> groups = [
    'All',
    'Students',
    'Teachers',
    'Employees',
    'Business Professionals',
    'Job Seekers',
  ];

  static const List<SampleIntroduction> samples = [
    // Students
    SampleIntroduction(
      id: 'lib_student_class',
      group: 'Students',
      title: 'Classroom Self Introduction',
      duration: '30 sec',
      contextLabel: 'First day / Seminar',
      icon: Icons.school_outlined,
      script:
          'Good morning everyone. My name is [Your Name], and I am currently '
          'pursuing [Course/Degree] at [College Name]. I enjoy [Skill or Subject] '
          'and recently worked on [Mini Project]. Outside class, I like [Hobby]. '
          'I am excited to learn and collaborate with all of you this semester.',
    ),
    SampleIntroduction(
      id: 'lib_student_viva',
      group: 'Students',
      title: 'Project Viva / Presentation Intro',
      duration: '45 sec',
      contextLabel: 'Academic demo',
      icon: Icons.co_present_outlined,
      script:
          'Respected panel, I am [Your Name] from [Branch/Year]. Today I am '
          'presenting [Project Title], which helps solve [Problem Statement]. '
          'Using [Technologies], we built [Key Feature]. Let me briefly walk '
          'you through the design, outcome, and future scope.',
    ),

    // Teachers
    SampleIntroduction(
      id: 'lib_teacher_first_day',
      group: 'Teachers',
      title: 'First Day of Class Intro',
      duration: '45 sec',
      contextLabel: 'Classroom teaching',
      icon: Icons.menu_book_outlined,
      script:
          'Welcome everyone! I am [Your Name], and I will be guiding you '
          'through [Subject] this term. I have been teaching for [X] years and '
          'love making complex ideas simple and practical. My goal is for you to '
          'feel comfortable asking questions and leave every class more confident.',
    ),
    SampleIntroduction(
      id: 'lib_teacher_workshop',
      group: 'Teachers',
      title: 'Faculty Seminar / Workshop Intro',
      duration: '45 sec',
      contextLabel: 'Training & events',
      icon: Icons.cast_for_education_outlined,
      script:
          'Good afternoon colleagues. I am [Your Name], a [Subject] educator at '
          '[School/College]. Over the past [X] years, I have focused on '
          '[Teaching Area]. Today, I look forward to sharing a few practical '
          'methods you can use directly in your classroom.',
    ),

    // Employees
    SampleIntroduction(
      id: 'lib_employee_onboarding',
      group: 'Employees',
      title: 'New Team Onboarding Intro',
      duration: '30 sec',
      contextLabel: 'Team standup',
      icon: Icons.badge_outlined,
      script:
          'Hi everyone, I am [Your Name], and I am thrilled to join the team as '
          'a [Role]. Previously, I worked on [Project/Area] where I focused on '
          '[Key Strength]. I am looking forward to learning from you all and '
          'contributing to our upcoming goals.',
    ),
    SampleIntroduction(
      id: 'lib_employee_meeting',
      group: 'Employees',
      title: 'Cross-Team Meeting Intro',
      duration: '30 sec',
      contextLabel: 'Workplace call',
      icon: Icons.groups_outlined,
      script:
          'Hello everyone, I am [Your Name] from the [Department] team. I handle '
          '[Main Responsibility], and for this project I will be supporting '
          '[Deliverable]. Please feel free to reach out anytime we can collaborate.',
    ),

    // Business Professionals
    SampleIntroduction(
      id: 'lib_business_pitch',
      group: 'Business Professionals',
      title: 'Executive Elevator Pitch',
      duration: '30 sec',
      contextLabel: 'Networking',
      icon: Icons.business_center_outlined,
      script:
          'Hi, I am [Your Name], [Title] at [Company]. We help [Target Audience] '
          'achieve [Key Result] through [Product/Service]. Recently, we helped '
          '[Client/Milestone]. I would love to hear more about what your team is '
          'building this quarter.',
    ),
    SampleIntroduction(
      id: 'lib_business_client',
      group: 'Business Professionals',
      title: 'Client Kickoff Introduction',
      duration: '45 sec',
      contextLabel: 'Client meeting',
      icon: Icons.handshake_outlined,
      script:
          'Thank you for making time today. I am [Your Name], and I lead '
          '[Area/Practice] at [Company]. My priority is making sure this project '
          'delivers measurable value smoothly and on schedule. I am excited to '
          'partner with you and understand your top goals.',
    ),

    // Job Seekers
    SampleIntroduction(
      id: 'lib_job_seeker_interview',
      group: 'Job Seekers',
      title: 'Interview Opening Pitch',
      duration: '60 sec',
      contextLabel: 'HR / Technical interview',
      icon: Icons.work_outline_rounded,
      script:
          'Thank you for this opportunity. I am [Your Name], a [Role/Graduate] '
          'skilled in [Skill 1] and [Skill 2]. Recently, I worked on '
          '[Project/Achievement], which achieved [Outcome]. I am eager to bring '
          'this hands-on mindset to your team and grow into the [Target Role] role.',
    ),
    SampleIntroduction(
      id: 'lib_job_seeker_fair',
      group: 'Job Seekers',
      title: 'Job Fair Quick Intro',
      duration: '30 sec',
      contextLabel: 'Career fair / Recruiter',
      icon: Icons.person_search_outlined,
      script:
          'Hello! I am [Your Name], currently looking for [Role] opportunities '
          'in [Field]. I bring strong foundations in [Skill 1] and [Skill 2], '
          'backed by [Project/Internship]. I would love to learn what qualities '
          'your team values most in new hires.',
    ),
  ];

  @override
  State<IntroLibraryScreen> createState() => _IntroLibraryScreenState();
}

class _IntroLibraryScreenState extends State<IntroLibraryScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _selectedGroup = 'All';
  String _query = '';

  @override
  void initState() {
    super.initState();
    _searchController.addListener(() {
      final next = _searchController.text.trim();
      if (next != _query) {
        setState(() => _query = next);
      }
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<SampleIntroduction> get _filtered {
    final lower = _query.toLowerCase();
    return IntroLibraryScreen.samples.where((item) {
      final matchesGroup =
          _selectedGroup == 'All' || item.group == _selectedGroup;
      if (!matchesGroup) return false;
      if (lower.isEmpty) return true;
      return item.title.toLowerCase().contains(lower) ||
          item.group.toLowerCase().contains(lower) ||
          item.contextLabel.toLowerCase().contains(lower) ||
          item.script.toLowerCase().contains(lower);
    }).toList();
  }

  void _copyScript(SampleIntroduction item) {
    Clipboard.setData(ClipboardData(text: item.script));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('"${item.title}" copied to clipboard'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final items = _filtered;

    return Scaffold(
      appBar: AppBar(title: const Text('Sample Intro Library')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 10),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Search students, teachers, employees, business...',
                prefixIcon: Icon(
                  Icons.search_rounded,
                  color: colors.onSurfaceVariant,
                ),
                suffixIcon: _query.isNotEmpty
                    ? IconButton(
                        tooltip: 'Clear',
                        icon: const Icon(Icons.close_rounded),
                        onPressed: _searchController.clear,
                      )
                    : null,
                filled: true,
                fillColor: colors.surfaceContainerHigh,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
          SizedBox(
            height: 44,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              scrollDirection: Axis.horizontal,
              itemCount: IntroLibraryScreen.groups.length,
              separatorBuilder: (_, _) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final group = IntroLibraryScreen.groups[index];
                return ChoiceChip(
                  label: Text(group),
                  selected: _selectedGroup == group,
                  onSelected: (_) => setState(() => _selectedGroup = group),
                );
              },
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: items.isEmpty
                ? Center(
                    child: Text(
                      'No sample introductions match your search.',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(20, 6, 20, 24),
                    itemCount: items.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      final item = items[index];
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
                                      item.icon,
                                      color: colors.onPrimaryContainer,
                                      size: 20,
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          '${item.group} • ${item.duration}',
                                          style: theme.textTheme.labelSmall
                                              ?.copyWith(
                                            color: colors.primary,
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),
                                        Text(
                                          item.title,
                                          style: theme.textTheme.titleMedium
                                              ?.copyWith(
                                            fontWeight: FontWeight.w800,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  IconButton(
                                    tooltip: 'Copy script',
                                    icon: const Icon(Icons.copy_rounded,
                                        size: 20),
                                    onPressed: () => _copyScript(item),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 6),
                              Text(
                                item.contextLabel,
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: colors.onSurfaceVariant,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(height: 10),
                              Container(
                                width: double.infinity,
                                padding: const EdgeInsets.all(14),
                                decoration: BoxDecoration(
                                  color: colors.surfaceContainerHigh,
                                  borderRadius: BorderRadius.circular(14),
                                ),
                                child: Text(
                                  item.script,
                                  style: theme.textTheme.bodyMedium?.copyWith(
                                    height: 1.45,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
