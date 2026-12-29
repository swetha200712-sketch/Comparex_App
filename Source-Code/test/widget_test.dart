import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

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
    expect(find.text('Schemes'), findsWidgets);
    expect(find.text('Compare'), findsWidgets);
    expect(find.text('Saved'), findsWidgets);
    expect(find.text('Profile'), findsWidgets);
  });

  testWidgets('App shell renders five bottom navigation destinations', (tester) async {
    await tester.pumpWidget(const ComparexApp(showWelcome: false));

    expect(find.byType(Wordmark), findsOneWidget);
    expect(find.byType(NavigationBar), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Schemes'), findsWidgets);
    expect(find.text('Compare'), findsWidgets);
    expect(find.text('Saved'), findsWidgets);
    expect(find.text('Profile'), findsWidgets);
  });

  testWidgets('Home screen shows welcome, search, featured schemes and compare action', (tester) async {
    await tester.pumpWidget(const ComparexApp(showWelcome: false));

    expect(find.text('Welcome to Comparex'), findsOneWidget);
    expect(find.text('Compare Schemes'), findsOneWidget);
    expect(find.text('Quick Actions'), findsOneWidget);
    expect(find.byType(TextField), findsOneWidget);
    await tester.drag(find.byType(ListView).first, const Offset(0, -600));
    await tester.pumpAndSettle();
    expect(find.text('Featured Government Schemes'), findsOneWidget);
  });

  testWidgets('Navigation switches screens', (tester) async {
    await tester.pumpWidget(const ComparexApp(showWelcome: false));

    await tester.tap(find.text('Compare').last);
    await tester.pumpAndSettle();
    expect(find.text('Compare government schemes'), findsOneWidget);

    await tester.tap(find.text('Profile').last);
    await tester.pumpAndSettle();
    expect(find.text('Citizen ID: 25BIT106'), findsOneWidget);
  });

  testWidgets('Profile screen allows entering and updating details', (tester) async {
    await tester.pumpWidget(const ComparexApp(showWelcome: false));
    await tester.tap(find.text('Profile').last);
    await tester.pumpAndSettle();

    expect(find.text('Your Details'), findsOneWidget);
    await tester.enterText(find.byType(TextFormField).at(0), 'Asha Devi');
    await tester.enterText(find.byType(TextFormField).at(1), '34');
    await tester.enterText(find.byType(TextFormField).at(2), '150000');
    await tester.drag(find.byType(ListView).last, const Offset(0, -500));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Save Details'));
    await tester.pumpAndSettle();

    expect(find.text('Details saved on this device'), findsOneWidget);
  });
}
