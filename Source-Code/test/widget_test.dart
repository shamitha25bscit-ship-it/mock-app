import 'package:flutter_test/flutter_test.dart';

import 'package:introva/app.dart';

void main() {
  testWidgets('Introva app shell renders navigation', (tester) async {
    await tester.pumpWidget(const IntrovaApp());
    expect(find.text('Introva'), findsAtLeastNWidgets(1));
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Explore'), findsOneWidget);
    expect(find.text('Profile'), findsOneWidget);
  });
}
