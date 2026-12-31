import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:introva/app.dart';
import 'package:introva/widgets/introva_logo.dart';

void main() {
  testWidgets(
      'App transitions from splash to login, register, and modern home screen',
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
    expect(find.text('Sign Up'), findsOneWidget);

    // Navigate to RegisterScreen
    final signUpButton = find.text('Sign Up');
    await tester.ensureVisible(signUpButton);
    await tester.pumpAndSettle();
    await tester.tap(signUpButton);
    await tester.pumpAndSettle();

    expect(find.text('Full Name'), findsOneWidget);
    expect(find.text('Confirm Password'), findsOneWidget);
    expect(find.text('Create Account'), findsOneWidget);

    // Validate mismatched passwords
    final registerFields = find.byType(TextFormField);
    await tester.enterText(registerFields.at(0), 'Shamitha');
    await tester.enterText(registerFields.at(1), 'user@introva.app');
    await tester.enterText(registerFields.at(2), 'secret123');
    await tester.enterText(registerFields.at(3), 'different');
    final createBtn = find.text('Create Account');
    await tester.ensureVisible(createBtn);
    await tester.pumpAndSettle();
    await tester.tap(createBtn);
    await tester.pump();
    expect(find.text('Passwords do not match'), findsOneWidget);

    // Fix confirm password and create account
    await tester.enterText(registerFields.at(3), 'secret123');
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
