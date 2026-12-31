import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:introva/app.dart';
import 'package:introva/models/achievement_badge.dart';
import 'package:introva/screens/daily_tips_screen.dart';
import 'package:introva/screens/intro_library_screen.dart';
import 'package:introva/screens/practice_screen.dart';
import 'package:introva/screens/profile_screen.dart';
import 'package:introva/screens/progress_dashboard_screen.dart';
import 'package:introva/screens/quiz_screen.dart';
import 'package:introva/screens/settings_screen.dart';
import 'package:introva/screens/topics_guide_screen.dart';
import 'package:introva/service/auth_service.dart';
import 'package:introva/service/bookmark_service.dart';
import 'package:introva/service/daily_reminder_service.dart';
import 'package:introva/service/firestore_service.dart';
import 'package:introva/service/introva_service.dart';
import 'package:introva/service/quiz_service.dart';
import 'package:introva/service/theme_controller.dart';
import 'package:introva/service/voice_recorder_service.dart';
import 'package:introva/widgets/daily_reminder_card.dart';
import 'package:introva/widgets/introva_logo.dart';
import 'package:introva/widgets/voice_recorder_card.dart';

class _FakeVoiceRecorderService implements VoiceRecorderService {
  _FakeVoiceRecorderService();

  final _completeController = StreamController<void>.broadcast();
  final _positionController = StreamController<Duration>.broadcast();
  final _durationController = StreamController<Duration>.broadcast();

  bool started = false;
  bool played = false;

  @override
  Stream<void> get onPlayerComplete => _completeController.stream;

  @override
  Stream<Duration> get onPositionChanged => _positionController.stream;

  @override
  Stream<Duration> get onDurationChanged => _durationController.stream;

  @override
  Future<bool> hasPermission() async => true;

  @override
  Future<void> startRecording() async {
    started = true;
  }

  @override
  Future<String?> stopRecording() async => 'fake_intro_recording.m4a';

  @override
  Future<void> play(String path) async {
    played = true;
  }

  @override
  Future<void> stopPlayback() async {}

  @override
  Future<void> dispose() async {
    await _completeController.close();
    await _positionController.close();
    await _durationController.close();
  }
}

void main() {
  test('IntrovaService includes all requested categories', () {
    expect(
      IntrovaService.categories,
      containsAll([
        'Students',
        'Freshers',
        'Professional',
        'Interview',
        'College Activities',
        'Daily Communication',
      ]),
    );

    const service = IntrovaService();
    for (final category in IntrovaService.categories.where((c) => c != 'All')) {
      expect(
        service.search('', category: category),
        isNotEmpty,
        reason: 'Expected at least one item in category "$category"',
      );
    }
  });

  testWidgets(
      'App flow verifies splash, auth, categories, and functional home search',
      (tester) async {
    SharedPreferences.setMockInitialValues({});
    await tester.pumpWidget(const IntrovaApp());

    // Splash screen content is visible on startup
    expect(find.byType(IntrovaLogo), findsOneWidget);
    expect(find.text('Introva'), findsOneWidget);
    expect(find.text('Introduce your confidence'), findsOneWidget);
    expect(find.text('Loading...'), findsOneWidget);

    // Wait for splash timer and transition to LoginScreen
    await tester.pump(const Duration(milliseconds: 2500));
    await tester.pumpAndSettle();

    // Navigate to RegisterScreen and create account
    final signUpButton = find.text('Sign Up');
    await tester.ensureVisible(signUpButton);
    await tester.pumpAndSettle();
    await tester.tap(signUpButton);
    await tester.pumpAndSettle();

    final registerFields = find.byType(TextFormField);
    await tester.enterText(registerFields.at(0), 'Shamitha');
    await tester.enterText(registerFields.at(1), 'user@introva.app');
    await tester.enterText(registerFields.at(2), 'secret123');
    await tester.enterText(registerFields.at(3), 'secret123');

    final createBtn = find.text('Create Account');
    await tester.ensureVisible(createBtn);
    await tester.pumpAndSettle();
    await tester.tap(createBtn);
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pumpAndSettle();

    // Modern home screen elements
    expect(find.text('Welcome back'), findsOneWidget);
    expect(find.byIcon(Icons.person_rounded), findsOneWidget);
    expect(find.byType(TextField), findsOneWidget);
    expect(find.text('Daily Tips & Speaking Guidance'), findsOneWidget);

    // Search for "students" finds student introductions
    await tester.enterText(find.byType(TextField), 'students');
    await tester.pump();
    expect(find.text('Search Results'), findsOneWidget);
    expect(find.text('Students Introduction'), findsOneWidget);
    expect(find.text('Interview HR Q&A Prep'), findsNothing);

    // Search for "freshers" finds fresher guides
    await tester.enterText(find.byType(TextField), 'freshers');
    await tester.pump();
    expect(find.text('Freshers Self Introduction'), findsOneWidget);

    // Search for "professional" finds professional guides
    await tester.enterText(find.byType(TextField), 'professional');
    await tester.pump();
    expect(find.text('Professional Elevator Pitch'), findsOneWidget);

    // Search for "interview" finds interview guides
    await tester.enterText(find.byType(TextField), 'interview');
    await tester.pump();
    expect(find.text('Interview Introduction'), findsOneWidget);

    // Tap result to open the full Interview Introduction Guide page
    await tester.tap(find.text('Interview Introduction'));
    await tester.pumpAndSettle();
    expect(find.text('Interview Introduction Guide'), findsOneWidget);
    expect(find.text('The 3-Step Formula'), findsOneWidget);

    await tester.scrollUntilVisible(find.text('Simple Examples'), 200);
    expect(find.text('Simple Examples'), findsOneWidget);

    await tester.scrollUntilVisible(find.text('Useful Confidence Tips'), 200);
    expect(find.text('Useful Confidence Tips'), findsOneWidget);
  });

  testWidgets('TopicsGuideScreen displays simple meaning, sample intro, and example',
      (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: TopicsGuideScreen()),
    );

    expect(find.text('Important Topics'), findsOneWidget);
    expect(find.text('Self Introduction'), findsOneWidget);
    expect(find.text('Simple Meaning'), findsWidgets);
    expect(find.text('Sample Intro'), findsWidgets);
    expect(find.text('Practical Example'), findsWidgets);
  });

  testWidgets('PracticeScreen lets users write, save, and edit a self intro',
      (tester) async {
    SharedPreferences.setMockInitialValues({});

    await tester.pumpWidget(
      const MaterialApp(home: PracticeScreen()),
    );
    await tester.pumpAndSettle();

    // Write and save a self intro
    await tester.enterText(
      find.byKey(const ValueKey('intro_title_field')),
      'My Student Intro',
    );
    await tester.enterText(
      find.byKey(const ValueKey('intro_content_field')),
      'Hi, I am Shamitha, a BSc IT student passionate about Flutter.',
    );
    await tester.pump();
    final saveBtn = find.text('Save Intro');
    await tester.ensureVisible(saveBtn);
    await tester.pumpAndSettle();
    await tester.tap(saveBtn);
    await tester.pumpAndSettle();

    expect(find.text('My Student Intro'), findsOneWidget);

    // Edit the saved intro
    final editButton = find.byTooltip('Edit');
    await tester.ensureVisible(editButton);
    await tester.pumpAndSettle();
    await tester.tap(editButton);
    await tester.pumpAndSettle();

    expect(find.text('Save Changes'), findsOneWidget);
    await tester.enterText(
      find.byKey(const ValueKey('intro_content_field')),
      'Hi, I am Shamitha. I build clean Flutter apps with confidence.',
    );
    final saveChangesBtn = find.text('Save Changes');
    await tester.ensureVisible(saveChangesBtn);
    await tester.pumpAndSettle();
    await tester.tap(saveChangesBtn);
    await tester.pumpAndSettle();

    expect(
      find.text('Hi, I am Shamitha. I build clean Flutter apps with confidence.'),
      findsOneWidget,
    );
  });

  testWidgets('VoiceRecorderCard can record and play back audio',
      (tester) async {
    final fakeService = _FakeVoiceRecorderService();
    addTearDown(fakeService.dispose);

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: VoiceRecorderCard(service: fakeService),
        ),
      ),
    );

    expect(find.text('Voice Practice Recorder'), findsOneWidget);
    expect(find.text('Record'), findsOneWidget);
    expect(find.text('Listen'), findsOneWidget);

    await tester.tap(find.text('Record'));
    await tester.pump();
    expect(fakeService.started, isTrue);
    expect(find.text('Stop'), findsOneWidget);

    await tester.tap(find.text('Stop'));
    await tester.pumpAndSettle();
    expect(find.text('Listen'), findsOneWidget);

    await tester.tap(find.text('Listen'));
    await tester.pump();
    expect(fakeService.played, isTrue);
  });

  testWidgets('DailyTipsScreen shows tip of the day, checklist, and guidance',
      (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: DailyTipsScreen()),
    );

    expect(find.text('Daily Tips & Guidance'), findsOneWidget);
    expect(find.text('TIP OF THE DAY'), findsOneWidget);
    expect(find.text('Today’s 2-Minute Checklist'), findsOneWidget);

    await tester.scrollUntilVisible(find.text('Professional Speaking Guidance'), 250);
    expect(find.text('Professional Speaking Guidance'), findsOneWidget);
  });

  testWidgets('IntroLibraryScreen shows all 5 groups and filters samples',
      (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: IntroLibraryScreen()),
    );

    expect(find.text('Sample Intro Library'), findsOneWidget);
    expect(
      IntroLibraryScreen.groups,
      containsAll([
        'Students',
        'Teachers',
        'Employees',
        'Business Professionals',
        'Job Seekers',
      ]),
    );
    expect(find.text('Classroom Self Introduction'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'Teachers');
    await tester.pump();
    expect(find.text('First Day of Class Intro'), findsOneWidget);
    expect(find.text('Classroom Self Introduction'), findsNothing);
  });

  testWidgets('ProgressDashboardScreen tracks completed, pending topics, and progress',
      (tester) async {
    SharedPreferences.setMockInitialValues({});

    await tester.pumpWidget(
      const MaterialApp(home: ProgressDashboardScreen()),
    );
    await tester.pumpAndSettle();

    expect(find.text('Progress Dashboard'), findsOneWidget);
    expect(find.text('LEARNING PROGRESS'), findsOneWidget);
    expect(find.text('0%'), findsOneWidget);
    await tester.scrollUntilVisible(find.text('Achievement Badges'), 150);
    expect(find.text('Achievement Badges'), findsOneWidget);

    await tester.scrollUntilVisible(find.text('Self Introduction'), 150);
    final topicTile = find.text('Self Introduction');
    await tester.tap(topicTile);
    await tester.pumpAndSettle();

    await tester.scrollUntilVisible(find.text('1 completed'), 150);
    expect(find.text('1 completed'), findsOneWidget);
    await tester.scrollUntilVisible(find.text('8%'), -300);
    expect(find.text('8%'), findsOneWidget);
  });

  testWidgets('Users can bookmark a topic and view it in SavedScreen',
      (tester) async {
    SharedPreferences.setMockInitialValues({});
    BookmarkService.instance.resetForTest();

    await tester.pumpWidget(
      const MaterialApp(home: TopicsGuideScreen()),
    );
    await tester.pumpAndSettle();

    // Bookmark the first topic (Self Introduction)
    await tester.tap(find.byTooltip('Bookmark topic').first);
    await tester.pumpAndSettle();
    expect(BookmarkService.instance.isBookmarked('Self Introduction'), isTrue);

    // Open Saved Topics screen from AppBar
    await tester.tap(find.byTooltip('Saved topics'));
    await tester.pumpAndSettle();

    expect(find.text('Saved Topics'), findsOneWidget);
    expect(find.text('Self Introduction'), findsOneWidget);

    // Remove bookmark inside SavedScreen
    await tester.tap(find.byTooltip('Remove bookmark'));
    await tester.pumpAndSettle();
    expect(find.text('No saved topics yet'), findsOneWidget);
  });

  test('QuizService provides questions for every category', () {
    const service = QuizService();
    for (final category in QuizService.categories.where((c) => c != 'All')) {
      expect(
        service.questionsFor(category).length,
        greaterThanOrEqualTo(3),
        reason: 'Expected at least 3 quiz questions in "$category"',
      );
    }
  });

  testWidgets('QuizScreen answers a question and updates score', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: QuizScreen(initialCategory: 'Interview')),
    );

    expect(find.text('Confidence Quiz'), findsOneWidget);
    expect(find.text('Question 1 of 3'), findsOneWidget);
    expect(find.text('Score: 0'), findsOneWidget);

    await tester.tap(find.text('Present -> Past -> Future'));
    await tester.pumpAndSettle();

    expect(find.text('Score: 1'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Next Question'),
      150,
      scrollable: find.byType(Scrollable).last,
    );
    expect(find.text('Next Question'), findsOneWidget);
  });

  test('AchievementBadge unlocks badges as topics and activities complete', () {
    final startBadges = AchievementBadge.evaluate(
      completedTopics: 0,
      totalTopics: 8,
      completedActivities: 0,
      totalActivities: 5,
    );
    expect(startBadges.where((b) => b.unlocked), isEmpty);

    final topicBadges = AchievementBadge.evaluate(
      completedTopics: 8,
      totalTopics: 8,
      completedActivities: 0,
      totalActivities: 5,
    );
    expect(
      topicBadges.firstWhere((b) => b.id == 'first_step').unlocked,
      isTrue,
    );
    expect(
      topicBadges.firstWhere((b) => b.id == 'topic_master').unlocked,
      isTrue,
    );
    expect(
      topicBadges.firstWhere((b) => b.id == 'introva_champion').unlocked,
      isFalse,
    );

    final allBadges = AchievementBadge.evaluate(
      completedTopics: 8,
      totalTopics: 8,
      completedActivities: 5,
      totalActivities: 5,
    );
    expect(allBadges.every((b) => b.unlocked), isTrue);
  });

  testWidgets(
      'ProfileScreen displays user info, avatar initials, saved topics, and stats',
      (tester) async {
    SharedPreferences.setMockInitialValues({});
    BookmarkService.instance.resetForTest();
    await BookmarkService.instance.toggle('Self Introduction');

    await tester.pumpWidget(
      const MaterialApp(
        home: ProfileScreen(
          userName: 'Shamitha Rao',
          userEmail: 'shamitha@introva.app',
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Shamitha Rao'), findsOneWidget);
    expect(find.text('shamitha@introva.app'), findsOneWidget);
    expect(find.text('SR'), findsOneWidget);
    expect(find.text('Learning Statistics'), findsOneWidget);

    await tester.scrollUntilVisible(find.text('Self Introduction'), 150);
    expect(find.text('Self Introduction'), findsOneWidget);
  });

  test('FirestoreService sanitizes email IDs and no-ops safely when unconfigured',
      () async {
    expect(
      FirestoreService.userIdFromEmail('Shamitha.Rao@Introva.app'),
      'shamitha_rao_introva_app',
    );
    expect(FirestoreService.userIdFromEmail('   '), 'local_learner');

    FirestoreService.instance.configureForTest(enabled: false);
    await FirestoreService.instance.saveUserProfile(
      name: 'Shamitha',
      email: 'shamitha@introva.app',
    );
    await FirestoreService.instance.saveBookmarkedTopics({'Self Introduction'});
    await FirestoreService.instance.saveLearningProgress(
      completedTopics: {'Self Introduction'},
      completedActivities: {'Write your personal self introduction'},
    );
    await FirestoreService.instance.saveQuizResult(
      category: 'Interview',
      score: 3,
      total: 3,
    );
    expect(await FirestoreService.instance.loadBookmarkedTopics(), isNull);
  });

  test('AuthService handles register, login, reset, and logout cleanly offline',
      () async {
    AuthService.instance.configureForTest(enabled: false);

    final reg = await AuthService.instance.register(
      name: 'Shamitha',
      email: 'shamitha@introva.app',
      password: 'password123',
    );
    expect(reg.success, isTrue);
    expect(reg.displayName, 'Shamitha');
    expect(reg.usedOfflineFallback, isTrue);

    final login = await AuthService.instance.signIn(
      email: 'shamitha@introva.app',
      password: 'password123',
    );
    expect(login.success, isTrue);

    final emptyReset = await AuthService.instance.sendPasswordReset('  ');
    expect(emptyReset.success, isFalse);

    final validReset =
        await AuthService.instance.sendPasswordReset('shamitha@introva.app');
    expect(validReset.success, isTrue);

    await AuthService.instance.signOut();
  });

  testWidgets('DailyReminderCard toggles and saves daily reminder preferences',
      (tester) async {
    SharedPreferences.setMockInitialValues({});
    DailyReminderService.instance.disablePlatformSchedulingForTest();

    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(body: DailyReminderCard()),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Daily Reminders'), findsOneWidget);
    expect(find.text('Change time'), findsOneWidget);

    await tester.tap(find.byType(Switch));
    await tester.pumpAndSettle();

    final saved = await DailyReminderService.instance.loadSettings();
    expect(saved.enabled, isTrue);
    expect(saved.hour, 9);
    expect(saved.minute, 0);
  });

  testWidgets('SettingsScreen switches theme and shows policy, help, and logout',
      (tester) async {
    SharedPreferences.setMockInitialValues({});
    ThemeController.instance.resetForTest();
    var loggedOut = false;

    await tester.pumpWidget(
      MaterialApp(
        home: SettingsScreen(onLogout: () => loggedOut = true),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Settings'), findsOneWidget);
    expect(find.text('Dark Mode'), findsOneWidget);
    expect(find.text('Light'), findsOneWidget);
    expect(find.text('Dark'), findsOneWidget);

    await tester.tap(find.text('Dark Mode'));
    await tester.pumpAndSettle();
    expect(ThemeController.instance.themeMode, ThemeMode.dark);

    await tester.scrollUntilVisible(find.text('Privacy Policy'), 200);
    expect(find.text('Privacy Policy'), findsOneWidget);
    expect(find.text('Help & Support'), findsOneWidget);

    await tester.scrollUntilVisible(find.text('Log Out'), 200);
    await tester.tap(find.text('Log Out'));
    await tester.pumpAndSettle();
    expect(loggedOut, isTrue);
  });
}
