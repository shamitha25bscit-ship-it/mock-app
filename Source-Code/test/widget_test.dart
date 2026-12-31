import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:introva/app.dart';
import 'package:introva/screens/topics_guide_screen.dart';
import 'package:introva/service/introva_service.dart';
import 'package:introva/widgets/introva_logo.dart';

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
    expect(find.text('Quick Access'), findsOneWidget);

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
}
