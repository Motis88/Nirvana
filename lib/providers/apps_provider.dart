import 'package:flutter/foundation.dart';
import '../models/app_item.dart';
import '../services/apps_service.dart';

/// Manages the list of installed apps and essential/hidden state.
class AppsProvider extends ChangeNotifier {
  final AppsService _service;

  List<AppItem> _allApps = [];
  bool _loading = false;
  String _searchQuery = '';

  AppsProvider(this._service);

  bool get loading => _loading;
  String get searchQuery => _searchQuery;

  List<AppItem> get allApps => _allApps;

  List<AppItem> get essentialApps =>
      _allApps.where((a) => a.isEssential).toList();

  List<AppItem> get visibleApps {
    final query = _searchQuery.toLowerCase();
    return _allApps
        .where((a) => !a.isHidden)
        .where(
          (a) => query.isEmpty || a.appName.toLowerCase().contains(query),
        )
        .toList();
  }

  Future<void> load() async {
    _loading = true;
    notifyListeners();
    _allApps = await _service.loadInstalledApps();
    _loading = false;
    notifyListeners();
  }

  void setSearch(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  void toggleEssential(String packageName) {
    _allApps = _allApps.map((a) {
      if (a.packageName != packageName) return a;
      return a.copyWith(isEssential: !a.isEssential);
    }).toList();
    notifyListeners();
  }

  void toggleHidden(String packageName) {
    _allApps = _allApps.map((a) {
      if (a.packageName != packageName) return a;
      return a.copyWith(isHidden: !a.isHidden);
    }).toList();
    notifyListeners();
  }

  Future<void> launch(String packageName) => _service.launch(packageName);
}
