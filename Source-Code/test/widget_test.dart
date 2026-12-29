import 'package:flutter_test/flutter_test.dart';

import 'package:comparex/app.dart';
import 'package:comparex/widgets/app_logo.dart';

void main() {
  testWidgets('Welcome screen shows app name, description and Get Started', (tester) async {
    await tester.pumpWidget(const ComparexApp());

    expect(find.byType(Wordmark), findsOneWidget);
    expect(find.byType(AppLogo), findsOneWidget);
    expect(find.text('Get Started'), findsOneWidget);
    expect(find.textContaining('Government schemes'), findsOneWidget);
  });

  testWidgets('Get Started opens the main app shell', (tester) async {
    await tester.pumpWidget(const ComparexApp());

    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();

    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Compare'), findsOneWidget);
    expect(find.text('Schemes'), findsOneWidget);
    expect(find.text('Saved'), findsOneWidget);
    expect(find.text('Guide'), findsOneWidget);
  });

  testWidgets('App shell renders five bottom navigation destinations', (tester) async {
    await tester.pumpWidget(const ComparexApp(showWelcome: false));

    expect(find.text('Comparex'), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Compare'), findsOneWidget);
    expect(find.text('Schemes'), findsOneWidget);
    expect(find.text('Saved'), findsOneWidget);
    expect(find.text('Guide'), findsOneWidget);
  });

  testWidgets('Navigation switches screens', (tester) async {
    await tester.pumpWidget(const ComparexApp(showWelcome: false));

    await tester.tap(find.text('Compare'));
    await tester.pumpAndSettle();
    expect(find.text('Compare schemes'), findsOneWidget);

    await tester.tap(find.text('Guide'));
    await tester.pumpAndSettle();
    expect(find.text('Guide & settings'), findsOneWidget);
  });
}
