import 'package:flutter_test/flutter_test.dart';

import 'package:comparex/app.dart';

void main() {
  testWidgets('App shell renders five bottom navigation destinations', (tester) async {
    await tester.pumpWidget(const ComparexApp());

    expect(find.text('Comparex'), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Compare'), findsOneWidget);
    expect(find.text('Schemes'), findsOneWidget);
    expect(find.text('Saved'), findsOneWidget);
    expect(find.text('Guide'), findsOneWidget);
  });

  testWidgets('Navigation switches screens', (tester) async {
    await tester.pumpWidget(const ComparexApp());

    await tester.tap(find.text('Compare'));
    await tester.pumpAndSettle();
    expect(find.text('Compare schemes'), findsOneWidget);

    await tester.tap(find.text('Guide'));
    await tester.pumpAndSettle();
    expect(find.text('Guide & settings'), findsOneWidget);
  });
}
