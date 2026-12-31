import '../models/quiz_question.dart';

class QuizService {
  const QuizService();

  static const List<String> categories = [
    'All',
    'Students',
    'Freshers',
    'Professional',
    'Interview',
    'College Activities',
    'Daily Communication',
  ];

  static const List<QuizQuestion> allQuestions = [
    // Students
    QuizQuestion(
      category: 'Students',
      question:
          'What is the best order for a short student self introduction?',
      options: [
        'Hobbies -> Weaknesses -> Name',
        'Greeting & Name -> Education -> Skills -> Goal',
        'Full family history -> Marks -> Name',
        'Favorite movies -> Name -> College',
      ],
      correctIndex: 1,
      explanation:
          'Starting with your greeting, name, education, skills, and goal keeps a student intro clear and confident.',
    ),
    QuizQuestion(
      category: 'Students',
      question:
          'How long should a typical classroom self introduction last?',
      options: [
        '5 to 10 seconds',
        '45 to 60 seconds',
        '5 to 7 minutes',
        'At least 10 minutes',
      ],
      correctIndex: 1,
      explanation:
          'About 45 to 60 seconds is long enough to share key details without losing your audience.',
    ),
    QuizQuestion(
      category: 'Students',
      question:
          'During a project viva intro, what should you mention right after your name?',
      options: [
        'Your project title and the problem it solves',
        'Your favorite sports team',
        'Every line of code in the app',
        'Unrelated personal hobbies',
      ],
      correctIndex: 0,
      explanation:
          'Panelists immediately want to know what you built and why it matters.',
    ),

    // Freshers
    QuizQuestion(
      category: 'Freshers',
      question:
          'As a fresher without job experience, what is best to highlight in your intro?',
      options: [
        'Nothing — apologize for being a fresher',
        'Academic projects, internships, and key skills',
        'Complaints about college classes',
        'Only your high school hobbies',
      ],
      correctIndex: 1,
      explanation:
          'Projects, internships, and hands-on skills prove you can learn and deliver value.',
    ),
    QuizQuestion(
      category: 'Freshers',
      question:
          'Which closing line sounds most confident for a fresher?',
      options: [
        'That is all, I guess.',
        'I hope you give me a chance even though I know nothing.',
        'I am eager to contribute, learn quickly, and grow with your team.',
        'Okay, done.',
      ],
      correctIndex: 2,
      explanation:
          'A positive, forward-looking closing leaves a strong professional impression.',
    ),
    QuizQuestion(
      category: 'Freshers',
      question:
          'What makes a fresher LinkedIn or resume summary stand out?',
      options: [
        'A vague paragraph with buzzwords only',
        'Clear degree, core tools, and a real project outcome',
        'Listing every school event since grade 5',
        'Using all capital letters',
      ],
      correctIndex: 1,
      explanation:
          'Specific tools and real projects immediately make your profile credible.',
    ),

    // Professional
    QuizQuestion(
      category: 'Professional',
      question: 'What is an elevator pitch?',
      options: [
        'A speech given only inside office buildings',
        'A crisp 30-second summary of your role, value, and goal',
        'A 20-minute company presentation',
        'A list of your past job titles',
      ],
      correctIndex: 1,
      explanation:
          'An elevator pitch is concise enough to share clearly in about 30 seconds.',
    ),
    QuizQuestion(
      category: 'Professional',
      question:
          'In a cross-team workplace call, what helps teammates remember your role?',
      options: [
        'Sharing your name, team, and what you support on the project',
        'Speaking as fast as possible',
        'Skipping your name altogether',
        'Reading your entire resume',
      ],
      correctIndex: 0,
      explanation:
          'Context about your team and responsibility makes collaboration effortless.',
    ),
    QuizQuestion(
      category: 'Professional',
      question:
          'Which tone habit projects authority and calm in meetings?',
      options: [
        'Ending every sentence like a question',
        'Apologizing before sharing your update',
        'Speaking steadily and finishing sentences clearly',
        'Interrupting others to finish early',
      ],
      correctIndex: 2,
      explanation:
          'A steady pace and clear sentence endings communicate confidence.',
    ),

    // Interview
    QuizQuestion(
      category: 'Interview',
      question:
          'What is the recommended structure for "Tell me about yourself"?',
      options: [
        'Childhood -> School -> Travel stories',
        'Present -> Past -> Future',
        'Weaknesses -> Complaints -> Salary',
        'Hobbies -> Friends -> Future',
      ],
      correctIndex: 1,
      explanation:
          'Present -> Past -> Future connects who you are, what you achieved, and why this role fits.',
    ),
    QuizQuestion(
      category: 'Interview',
      question: 'What does the "R" stand for in the STAR interview method?',
      options: ['Reason', 'Result', 'Resume', 'Role'],
      correctIndex: 1,
      explanation:
          'STAR stands for Situation, Task, Action, and Result — showing the measurable outcome.',
    ),
    QuizQuestion(
      category: 'Interview',
      question: 'What should you avoid when introducing yourself in an interview?',
      options: [
        'Smiling and making eye contact',
        'Tailoring skills to the job description',
        'Reciting your entire resume word-for-word',
        'Ending with enthusiasm for the role',
      ],
      correctIndex: 2,
      explanation:
          'Focus on relevant highlights instead of reading every resume line.',
    ),

    // College Activities
    QuizQuestion(
      category: 'College Activities',
      question:
          'What makes a great opening when anchoring a college event?',
      options: [
        'Starting with a warm greeting, your name, and the event welcome',
        'Whispering into the microphone',
        'Looking only at the floor',
        'Starting without welcoming the audience',
      ],
      correctIndex: 0,
      explanation:
          'Warm energy and a clear welcome instantly engage the crowd.',
    ),
    QuizQuestion(
      category: 'College Activities',
      question:
          'In a Group Discussion (GD), what shows strong leadership?',
      options: [
        'Shouting louder than everyone else',
        'Listening, adding clear points, and respecting others’ turns',
        'Staying completely silent',
        'Changing the topic randomly',
      ],
      correctIndex: 1,
      explanation:
          'Balanced listening and structured contributions earn high marks in GD rounds.',
    ),
    QuizQuestion(
      category: 'College Activities',
      question: 'How should you prepare for a college debate topic?',
      options: [
        'Memorize only one line',
        'Ignore the opposite viewpoint',
        'Prepare key arguments for your side and anticipate counter-points',
        'Speak only about personal stories',
      ],
      correctIndex: 2,
      explanation:
          'Anticipating counter-points helps you respond calmly and logically.',
    ),

    // Daily Communication
    QuizQuestion(
      category: 'Daily Communication',
      question:
          'What is a better habit than saying "um" or "uh" while thinking?',
      options: [
        'Speaking even faster',
        'Taking a calm one-second pause',
        'Saying "like" twice instead',
        'Looking away nervously',
      ],
      correctIndex: 1,
      explanation:
          'A short pause sounds composed and gives your brain time to choose the right words.',
    ),
    QuizQuestion(
      category: 'Daily Communication',
      question: 'Which response shows active listening?',
      options: [
        'Checking your phone while someone speaks',
        'Interrupting with your own story',
        'Summarizing a key point they shared before replying',
        'Walking away mid-sentence',
      ],
      correctIndex: 2,
      explanation:
          'Reflecting back a key phrase proves you genuinely listened and understood.',
    ),
    QuizQuestion(
      category: 'Daily Communication',
      question:
          'How can you make your voice sound warmer during greetings?',
      options: [
        'Smile naturally as you say hello',
        'Speak in a flat monotone',
        'Rush through your greeting',
        'Mumble quietly',
      ],
      correctIndex: 0,
      explanation:
          'A natural smile lifts the warmth and clarity of your speaking tone.',
    ),
  ];

  List<QuizQuestion> questionsFor(String category) {
    if (category == 'All') return allQuestions;
    return allQuestions.where((q) => q.category == category).toList();
  }
}
