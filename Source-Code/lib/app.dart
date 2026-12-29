import 'package:material_ui/material_ui.dart';

import 'providers/app_state.dart';
import 'screens/compare_screen.dart';
import 'screens/home_screen.dart';
import 'screens/profile_screen.dart';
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
    this.appState,
  });

  final int initialIndex;
  final ThemeMode themeMode;
  final bool showWelcome;
  final AppState? appState;

  @override
  State<ComparexApp> createState() => _ComparexAppState();
}

class _ComparexAppState extends State<ComparexApp> {
  late final AppState _appState;
  late bool _showWelcome;

  @override
  void initState() {
    super.initState();
    _appState = widget.appState ?? AppState();
    if (widget.appState == null) {
      _appState
        ..setTab(widget.initialIndex)
        ..setThemeMode(widget.themeMode);
    }
    _showWelcome = widget.showWelcome;
  }

  @override
  void dispose() {
    _appState.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AppScope(
      notifier: _appState,
      child: ListenableBuilder(
        listenable: _appState,
        builder: (context, _) {
          return MaterialApp(
            title: 'Comparex',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.light,
            darkTheme: AppTheme.dark,
            themeMode: _appState.themeMode,
            home: _showWelcome
                ? WelcomeScreen(onGetStarted: () => setState(() => _showWelcome = false))
                : _buildShell(),
          );
        },
      ),
    );
  }

  Widget _buildShell() {
    final index = _appState.tabIndex;
    void goTo(int tab) => _appState.setTab(tab);

    final destinations = <Widget>[
      HomeScreen(
        onCompare: () => goTo(2),
        onBrowseSchemes: () => goTo(1),
        onOpenSaved: () => goTo(3),
        onOpenProfile: () => goTo(4),
      ),
      const SchemesScreen(),
      CompareScreen(onBrowseSchemes: () => goTo(1)),
      const SavedScreen(),
      const ProfileScreen(),
    ];

    return Scaffold(
      body: SafeArea(
        top: false,
        child: IndexedStack(index: index, children: destinations),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: index,
        onDestinationSelected: goTo,
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.account_balance_outlined), selectedIcon: Icon(Icons.account_balance), label: 'Schemes'),
          NavigationDestination(icon: Icon(Icons.compare_arrows_outlined), selectedIcon: Icon(Icons.compare_arrows), label: 'Compare'),
          NavigationDestination(icon: Icon(Icons.bookmark_border), selectedIcon: Icon(Icons.bookmark), label: 'Saved'),
          NavigationDestination(icon: Icon(Icons.person_outline), selectedIcon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}
