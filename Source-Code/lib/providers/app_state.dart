import 'package:material_ui/material_ui.dart';

class AppState extends ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.system;
  int _tabIndex = 0;
  String _searchQuery = '';
  final Set<String> _selectedSchemeIds = <String>{};
  final Set<String> _savedSchemeIds = <String>{};

  ThemeMode get themeMode => _themeMode;
  int get tabIndex => _tabIndex;
  String get searchQuery => _searchQuery;
  Set<String> get selectedSchemeIds => Set.unmodifiable(_selectedSchemeIds);
  Set<String> get savedSchemeIds => Set.unmodifiable(_savedSchemeIds);

  void setTab(int index) {
    if (_tabIndex == index) return;
    _tabIndex = index;
    notifyListeners();
  }

  void setThemeMode(ThemeMode mode) {
    if (_themeMode == mode) return;
    _themeMode = mode;
    notifyListeners();
  }

  void setSearchQuery(String query) {
    if (_searchQuery == query) return;
    _searchQuery = query;
    notifyListeners();
  }

  void toggleSchemeSelection(String id) {
    if (_selectedSchemeIds.contains(id)) {
      _selectedSchemeIds.remove(id);
    } else {
      if (_selectedSchemeIds.length >= 3) _selectedSchemeIds.remove(_selectedSchemeIds.first);
      _selectedSchemeIds.add(id);
    }
    notifyListeners();
  }

  void clearSchemeSelection() {
    if (_selectedSchemeIds.isEmpty) return;
    _selectedSchemeIds.clear();
    notifyListeners();
  }

  void toggleSavedScheme(String id) {
    if (_savedSchemeIds.contains(id)) {
      _savedSchemeIds.remove(id);
    } else {
      _savedSchemeIds.add(id);
    }
    notifyListeners();
  }
}

class AppScope extends InheritedNotifier<AppState> {
  const AppScope({super.key, required AppState notifier, required super.child})
      : super(notifier: notifier);

  static AppState of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<AppScope>();
    assert(scope != null, 'AppScope not found in context');
    return scope!.notifier!;
  }

  static AppState? maybeOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<AppScope>()?.notifier;
}
