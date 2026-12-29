import 'package:material_ui/material_ui.dart';

import 'screens/compare_screen.dart';
import 'screens/guide_screen.dart';
import 'screens/home_screen.dart';
import 'screens/saved_screen.dart';
import 'screens/schemes_screen.dart';
import 'screens/welcome_screen.dart';
import 'theme/app_theme.dart';

class ComparexApp extends StatefulWidget {
  const ComparexApp({
    super.key,
    this.initialIndex = 0,
    this.themeMode = ThemeMode.system,
    this.showWelcome = true,
  });

  final int initialIndex;
  final ThemeMode themeMode;
  final bool showWelcome;

  @override
  State<ComparexApp> createState() => _ComparexAppState();
}

class _ComparexAppState extends State<ComparexApp> {
  late int _selectedIndex;
  late ThemeMode _themeMode;
  late bool _showWelcome;

  @override
  void initState() {
    super.initState();
    _selectedIndex = widget.initialIndex;
    _themeMode = widget.themeMode;
    _showWelcome = widget.showWelcome;
  }

  void _setThemeMode(ThemeMode mode) => setState(() => _themeMode = mode);

  void _goTo(int index) => setState(() => _selectedIndex = index);

  @override
  Widget build(BuildContext context) {
    final destinations = <Widget>[
      HomeScreen(
        onCompare: () => _goTo(1),
        onBrowseSchemes: () => _goTo(2),
        onOpenSaved: () => _goTo(3),
      ),
      CompareScreen(onBrowseSchemes: () => _goTo(2)),
      const SchemesScreen(),
      const SavedScreen(),
      GuideScreen(themeMode: _themeMode, onThemeModeChanged: _setThemeMode),
    ];

    return MaterialApp(
      title: 'Comparex',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: _themeMode,
      home: _showWelcome
          ? WelcomeScreen(onGetStarted: () => setState(() => _showWelcome = false))
          : Scaffold(
        body: SafeArea(
          top: false,
          child: IndexedStack(index: _selectedIndex, children: destinations),
        ),
        bottomNavigationBar: NavigationBar(
          selectedIndex: _selectedIndex,
          onDestinationSelected: _goTo,
          destinations: const [
            NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'Home'),
            NavigationDestination(icon: Icon(Icons.compare_arrows_outlined), selectedIcon: Icon(Icons.compare_arrows), label: 'Compare'),
            NavigationDestination(icon: Icon(Icons.account_balance_outlined), selectedIcon: Icon(Icons.account_balance), label: 'Schemes'),
            NavigationDestination(icon: Icon(Icons.bookmark_border), selectedIcon: Icon(Icons.bookmark), label: 'Saved'),
            NavigationDestination(icon: Icon(Icons.help_outline), selectedIcon: Icon(Icons.help), label: 'Guide'),
          ],
        ),
      ),
    );
  }
}
