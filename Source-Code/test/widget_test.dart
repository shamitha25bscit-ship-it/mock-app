import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:introva/app.dart';
import 'package:introva/widgets/introva_logo.dart';

void main() {
  testWidgets(
      'Splash screen transitions to modern home screen with profile and search',
      (tester) async {
    await tester.pumpWidget(const IntrovaApp());

    // Splash screen content is visible on startup
    expect(find.byType(IntrovaLogo), findsOneWidget);
    expect(find.text('Introva'), findsOneWidget);
    expect(find.text('Introduce your confidence'), findsOneWidget);
    expect(find.text('Loading...'), findsOneWidget);

    // Wait for splash timer and transition animation to complete
    await tester.pump(const Duration(milliseconds: 2500));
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
