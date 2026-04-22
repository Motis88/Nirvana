import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/nirvana_settings.dart';
import '../models/launcher_mode.dart';

/// Persists and exposes [NirvanaSettings].
class SettingsProvider extends ChangeNotifier {
  static const _keyMode = 'mode';
  static const _keyTheme = 'theme';
  static const _keyTextSize = 'textSize';
  static const _keyMonochrome = 'monochrome';
  static const _keyEssential = 'essential';
  static const _keyHidden = 'hidden';
  static const _keyFocusDuration = 'focusDuration';

  NirvanaSettings _settings = const NirvanaSettings();
  NirvanaSettings get settings => _settings;

  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    _settings = NirvanaSettings(
      mode: LauncherMode.values[prefs.getInt(_keyMode) ?? 0],
      theme: ThemeVariant.values[prefs.getInt(_keyTheme) ?? 2],
      textSize: TextSizeVariant.values[prefs.getInt(_keyTextSize) ?? 1],
      showMonochromeIcons: prefs.getBool(_keyMonochrome) ?? false,
      essentialPackages: Set<String>.from(
        jsonDecode(prefs.getString(_keyEssential) ?? '[]') as List,
      ),
      hiddenPackages: Set<String>.from(
        jsonDecode(prefs.getString(_keyHidden) ?? '[]') as List,
      ),
      focusDurationMinutes: prefs.getInt(_keyFocusDuration) ?? 25,
    );
    notifyListeners();
  }

  Future<void> _save() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_keyMode, _settings.mode.index);
    await prefs.setInt(_keyTheme, _settings.theme.index);
    await prefs.setInt(_keyTextSize, _settings.textSize.index);
    await prefs.setBool(_keyMonochrome, _settings.showMonochromeIcons);
    await prefs.setString(
      _keyEssential,
      jsonEncode(_settings.essentialPackages.toList()),
    );
    await prefs.setString(
      _keyHidden,
      jsonEncode(_settings.hiddenPackages.toList()),
    );
    await prefs.setInt(_keyFocusDuration, _settings.focusDurationMinutes);
  }

  void _update(NirvanaSettings updated) {
    _settings = updated;
    notifyListeners();
    _save();
  }

  void setMode(LauncherMode mode) => _update(_settings.copyWith(mode: mode));
  void setTheme(ThemeVariant theme) => _update(_settings.copyWith(theme: theme));
  void setTextSize(TextSizeVariant size) => _update(_settings.copyWith(textSize: size));
  void setMonochrome(bool value) => _update(_settings.copyWith(showMonochromeIcons: value));
  void setFocusDuration(int minutes) =>
      _update(_settings.copyWith(focusDurationMinutes: minutes));
}
