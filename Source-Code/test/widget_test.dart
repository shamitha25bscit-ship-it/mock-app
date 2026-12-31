import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:introva/app.dart';
import 'package:introva/widgets/introva_logo.dart';

void main() {
  testWidgets(
      'App transitions from splash to login and then to modern home screen',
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

    // Login screen UI elements
    expect(find.text('Email'), findsOneWidget);
    expect(find.text('Password'), findsOneWidget);
    expect(find.text('Forgot password?'), findsOneWidget);
    expect(find.text('Log In'), findsOneWidget);
    expect(find.text('Continue with Google'), findsOneWidget);

    // Validate empty submit shows validation errors
    await tester.tap(find.text('Log In'));
    await tester.pump();
    expect(find.text('Please enter your email'), findsOneWidget);
    expect(find.text('Please enter your password'), findsOneWidget);

    // Enter valid credentials and log in
    final fields = find.byType(TextFormField);
    await tester.enterText(fields.at(0), 'user@introva.app');
    await tester.enterText(fields.at(1), 'secret123');
    await tester.tap(find.text('Log In'));
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pumpAndSettle();

    // Modern home screen elements
    expect(find.text('Welcome back'), findsOneWidget);
    expect(find.byIcon(Icons.person_rounded), findsOneWidget);
    expect(find.byType(TextField), findsOneWidget);
    expect(find.text('Quick Access'), findsOneWidget);

    // Live search filters highlights
    await tester.enterText(find.byType(TextField), 'Widgets');
    await tester.pump();
    expect(find.text('Search Results'), findsOneWidget);
    expect(find.text('Models'), findsNothing);
    expect(find.text('1 result for "Widgets"'), findsOneWidget);

    // Bottom navigation is visible
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Explore'), findsOneWidget);
    expect(find.text('Profile'), findsOneWidget);
  });
}
