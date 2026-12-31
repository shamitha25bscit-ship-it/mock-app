import 'package:flutter_test/flutter_test.dart';

import 'package:introva/app.dart';
import 'package:introva/widgets/introva_logo.dart';

void main() {
  testWidgets('Splash screen shows logo, name, tagline, and transitions to shell',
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

    // Main app shell navigation is visible
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Explore'), findsOneWidget);
    expect(find.text('Profile'), findsOneWidget);
  });
}
