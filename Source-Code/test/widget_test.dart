import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:introva/app.dart';

void main() {
  testWidgets('Splash screen displays logo, name, tagline, and loading bar', (
    tester,
  ) async {
    await tester.pumpWidget(const IntrovaApp());

    expect(find.byIcon(Icons.auto_awesome_rounded), findsOneWidget);
    expect(find.text('Introva'), findsOneWidget);
    expect(find.text('Introduce your confidence'), findsOneWidget);
    expect(find.byType(LinearProgressIndicator), findsOneWidget);

    await tester.pump(const Duration(milliseconds: 2300));
    await tester.pumpAndSettle();

    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Explore'), findsOneWidget);
    expect(find.text('Profile'), findsOneWidget);
  });

  testWidgets('App shell renders navigation when splash is skipped', (
    tester,
  ) async {
    await tester.pumpWidget(const IntrovaApp(showSplash: false));
    expect(find.text('Introva'), findsAtLeastNWidgets(1));
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Explore'), findsOneWidget);
    expect(find.text('Profile'), findsOneWidget);
  });
}
