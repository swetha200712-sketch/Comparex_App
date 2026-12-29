import 'package:material_ui/material_ui.dart';

import '../models/user_profile.dart';
import '../services/local_storage.dart';

class AppState extends ChangeNotifier {
  LocalStorage? _storage;
  ThemeMode _themeMode = ThemeMode.system;
  int _tabIndex = 0;
  String _searchQuery = '';
  UserProfile? _profile;
  final Set<String> _selectedSchemeIds = <String>{};
  final Set<String> _savedSchemeIds = <String>{};
  final Set<String> _checkedDocuments = <String>{};

  ThemeMode get themeMode => _themeMode;
  int get tabIndex => _tabIndex;
  String get searchQuery => _searchQuery;
  UserProfile? get profile => _profile;
  Set<String> get selectedSchemeIds => Set.unmodifiable(_selectedSchemeIds);
  Set<String> get savedSchemeIds => Set.unmodifiable(_savedSchemeIds);
  Set<String> get checkedDocuments => Set.unmodifiable(_checkedDocuments);

  Future<void> attachStorage(LocalStorage storage) async {
    _storage = storage;
    _themeMode = storage.loadThemeMode();
    _profile = storage.loadProfile();
    _savedSchemeIds
      ..clear()
      ..addAll(storage.loadStringList(LocalStorage.savedSchemesKey));
    _checkedDocuments
      ..clear()
      ..addAll(storage.loadStringList(LocalStorage.checkedDocumentsKey));
    notifyListeners();
  }

  void setTab(int index) {
    if (_tabIndex == index) return;
    _tabIndex = index;
    notifyListeners();
  }

  void setThemeMode(ThemeMode mode) {
    if (_themeMode == mode) return;
    _themeMode = mode;
    _storage?.saveThemeMode(mode);
    notifyListeners();
  }

  void setSearchQuery(String query) {
    if (_searchQuery == query) return;
    _searchQuery = query;
    notifyListeners();
  }

  Future<void> updateProfile(UserProfile profile) async {
    _profile = profile;
    await _storage?.saveProfile(profile);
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
    _storage?.saveStringList(LocalStorage.savedSchemesKey, _savedSchemeIds.toList());
    notifyListeners();
  }

  bool isDocumentChecked(String schemeId, String document) =>
      _checkedDocuments.contains('$schemeId::$document');

  void toggleDocument(String schemeId, String document) {
    final key = '$schemeId::$document';
    if (_checkedDocuments.contains(key)) {
      _checkedDocuments.remove(key);
    } else {
      _checkedDocuments.add(key);
    }
    _storage?.saveStringList(LocalStorage.checkedDocumentsKey, _checkedDocuments.toList());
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
