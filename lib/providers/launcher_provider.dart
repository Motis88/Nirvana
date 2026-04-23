import 'dart:async';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../services/apps_service.dart';

enum LauncherMode { calm, deepFocus, weekend }

class LauncherProvider extends ChangeNotifier {
  final AppsService _appsService = AppsService();

  List<AppData> _allApps = [];
  List<String> _pinnedPackages = [];
  Set<String> _hiddenPackages = {};
  Set<String> _distractingPackages = {};
  LauncherMode _mode = LauncherMode.calm;
  bool _isLoading = true;
  String _searchQuery = '';

  // Deep Focus timer
  Timer? _focusTimer;
  int _focusMinutesRemaining = 0;
  bool _focusTimerActive = false;
  bool _showNudge = false;

  List<AppData> get allApps {
    final query = _searchQuery.toLowerCase();
    final isDeepFocus = _mode == LauncherMode.deepFocus;
    return _allApps.where((app) {
      if (_hiddenPackages.contains(app.packageName)) return false;
      if (isDeepFocus && _distractingPackages.contains(app.packageName)) return false;
      if (query.isEmpty) return true;
      return app.appName.toLowerCase().contains(query);
    }).toList();
  }

  List<AppData> get pinnedApps {
    final isDeepFocus = _mode == LauncherMode.deepFocus;
    return _pinnedPackages
        .map((pkg) {
          try {
            return _allApps.firstWhere((a) => a.packageName == pkg);
          } catch (_) {
            return null;
          }
        })
        .whereType<AppData>()
        .where((app) => !isDeepFocus || !_distractingPackages.contains(app.packageName))
        .toList();
  }

  LauncherMode get mode => _mode;
  bool get isLoading => _isLoading;
  String get searchQuery => _searchQuery;
  Set<String> get hiddenPackages => _hiddenPackages;
  Set<String> get distractingPackages => _distractingPackages;
  int get focusMinutesRemaining => _focusMinutesRemaining;
  bool get focusTimerActive => _focusTimerActive;
  bool get showNudge => _showNudge;

  Future<void> init() async {
    _isLoading = true;
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    _pinnedPackages = prefs.getStringList('pinned') ?? [];
    _hiddenPackages = (prefs.getStringList('hidden') ?? []).toSet();
    _distractingPackages = (prefs.getStringList('distracting') ?? []).toSet();
    _mode = LauncherMode.values[prefs.getInt('mode') ?? 0];

    _allApps = await _appsService.getInstalledApps();
    _isLoading = false;
    notifyListeners();
  }

  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  void setMode(LauncherMode mode) async {
    if (_mode == LauncherMode.deepFocus && mode != LauncherMode.deepFocus) {
      _stopFocusTimer();
    }
    _mode = mode;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('mode', mode.index);
    notifyListeners();
  }

  void startFocusTimer(int minutes) {
    _stopFocusTimer();
    _focusMinutesRemaining = minutes;
    _focusTimerActive = true;
    _showNudge = false;
    notifyListeners();

    _focusTimer = Timer.periodic(const Duration(minutes: 1), (_) {
      if (_focusMinutesRemaining > 0) {
        _focusMinutesRemaining--;
        notifyListeners();
      } else {
        _stopFocusTimer();
        _showNudge = true;
        notifyListeners();
      }
    });
  }

  void dismissNudge() {
    _showNudge = false;
    notifyListeners();
  }

  void extendFocus(int minutes) {
    _showNudge = false;
    startFocusTimer(minutes);
  }

  void _stopFocusTimer() {
    _focusTimer?.cancel();
    _focusTimer = null;
    _focusTimerActive = false;
    _focusMinutesRemaining = 0;
  }

  Future<void> pinApp(String packageName) async {
    if (!_pinnedPackages.contains(packageName) && _pinnedPackages.length < 6) {
      _pinnedPackages.add(packageName);
      final prefs = await SharedPreferences.getInstance();
      await prefs.setStringList('pinned', _pinnedPackages);
      notifyListeners();
    }
  }

  Future<void> unpinApp(String packageName) async {
    _pinnedPackages.remove(packageName);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList('pinned', _pinnedPackages);
    notifyListeners();
  }

  Future<void> toggleHide(String packageName) async {
    if (_hiddenPackages.contains(packageName)) {
      _hiddenPackages.remove(packageName);
    } else {
      _hiddenPackages.add(packageName);
    }
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList('hidden', _hiddenPackages.toList());
    notifyListeners();
  }

  Future<void> toggleDistracting(String packageName) async {
    if (_distractingPackages.contains(packageName)) {
      _distractingPackages.remove(packageName);
    } else {
      _distractingPackages.add(packageName);
    }
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList('distracting', _distractingPackages.toList());
    notifyListeners();
  }

  Future<bool> launchApp(String packageName) {
    return _appsService.launchApp(packageName);
  }

  bool isPinned(String packageName) => _pinnedPackages.contains(packageName);
  bool isHidden(String packageName) => _hiddenPackages.contains(packageName);
  bool isDistracting(String packageName) => _distractingPackages.contains(packageName);

  @override
  void dispose() {
    _focusTimer?.cancel();
    super.dispose();
  }
}


class LauncherProvider extends ChangeNotifier {
  final AppsService _appsService = AppsService();

  List<ApplicationWithIcon> _allApps = [];
  List<String> _pinnedPackages = [];
  Set<String> _hiddenPackages = {};
  Set<String> _distractingPackages = {};
  LauncherMode _mode = LauncherMode.calm;
  bool _isLoading = true;
  String _searchQuery = '';

  // Deep Focus timer
  Timer? _focusTimer;
  int _focusMinutesRemaining = 0;
  bool _focusTimerActive = false;
  bool _showNudge = false;

  List<ApplicationWithIcon> get allApps {
    final query = _searchQuery.toLowerCase();
    final isDeepFocus = _mode == LauncherMode.deepFocus;
    return _allApps.where((app) {
      if (_hiddenPackages.contains(app.packageName)) return false;
      if (isDeepFocus && _distractingPackages.contains(app.packageName)) return false;
      if (query.isEmpty) return true;
      return app.appName.toLowerCase().contains(query);
    }).toList();
  }

  List<ApplicationWithIcon> get pinnedApps {
    final isDeepFocus = _mode == LauncherMode.deepFocus;
    return _pinnedPackages
        .map((pkg) {
          try {
            return _allApps.firstWhere((a) => a.packageName == pkg);
          } catch (_) {
            return null;
          }
        })
        .whereType<ApplicationWithIcon>()
        .where((app) => !isDeepFocus || !_distractingPackages.contains(app.packageName))
        .toList();
  }

  LauncherMode get mode => _mode;
  bool get isLoading => _isLoading;
  String get searchQuery => _searchQuery;
  Set<String> get hiddenPackages => _hiddenPackages;
  Set<String> get distractingPackages => _distractingPackages;
  int get focusMinutesRemaining => _focusMinutesRemaining;
  bool get focusTimerActive => _focusTimerActive;
  bool get showNudge => _showNudge;

  Future<void> init() async {
    _isLoading = true;
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    _pinnedPackages = prefs.getStringList('pinned') ?? [];
    _hiddenPackages = (prefs.getStringList('hidden') ?? []).toSet();
    _distractingPackages = (prefs.getStringList('distracting') ?? []).toSet();
    _mode = LauncherMode.values[prefs.getInt('mode') ?? 0];

    _allApps = await _appsService.getInstalledApps();
    _isLoading = false;
    notifyListeners();
  }

  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  void setMode(LauncherMode mode) async {
    if (_mode == LauncherMode.deepFocus && mode != LauncherMode.deepFocus) {
      _stopFocusTimer();
    }
    _mode = mode;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('mode', mode.index);
    notifyListeners();
  }

  void startFocusTimer(int minutes) {
    _stopFocusTimer();
    _focusMinutesRemaining = minutes;
    _focusTimerActive = true;
    _showNudge = false;
    notifyListeners();

    _focusTimer = Timer.periodic(const Duration(minutes: 1), (_) {
      if (_focusMinutesRemaining > 0) {
        _focusMinutesRemaining--;
        notifyListeners();
      } else {
        _stopFocusTimer();
        _showNudge = true;
        notifyListeners();
      }
    });
  }

  void dismissNudge() {
    _showNudge = false;
    notifyListeners();
  }

  void extendFocus(int minutes) {
    _showNudge = false;
    startFocusTimer(minutes);
  }

  void _stopFocusTimer() {
    _focusTimer?.cancel();
    _focusTimer = null;
    _focusTimerActive = false;
    _focusMinutesRemaining = 0;
  }

  Future<void> pinApp(String packageName) async {
    if (!_pinnedPackages.contains(packageName) && _pinnedPackages.length < 6) {
      _pinnedPackages.add(packageName);
      final prefs = await SharedPreferences.getInstance();
      await prefs.setStringList('pinned', _pinnedPackages);
      notifyListeners();
    }
  }

  Future<void> unpinApp(String packageName) async {
    _pinnedPackages.remove(packageName);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList('pinned', _pinnedPackages);
    notifyListeners();
  }

  Future<void> toggleHide(String packageName) async {
    if (_hiddenPackages.contains(packageName)) {
      _hiddenPackages.remove(packageName);
    } else {
      _hiddenPackages.add(packageName);
    }
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList('hidden', _hiddenPackages.toList());
    notifyListeners();
  }

  Future<void> toggleDistracting(String packageName) async {
    if (_distractingPackages.contains(packageName)) {
      _distractingPackages.remove(packageName);
    } else {
      _distractingPackages.add(packageName);
    }
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList('distracting', _distractingPackages.toList());
    notifyListeners();
  }

  Future<bool> launchApp(String packageName) {
    return _appsService.launchApp(packageName);
  }

  bool isPinned(String packageName) => _pinnedPackages.contains(packageName);
  bool isHidden(String packageName) => _hiddenPackages.contains(packageName);
  bool isDistracting(String packageName) => _distractingPackages.contains(packageName);

  @override
  void dispose() {
    _focusTimer?.cancel();
    super.dispose();
  }
}

