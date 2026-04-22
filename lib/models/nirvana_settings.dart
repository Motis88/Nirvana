import 'launcher_mode.dart';

/// User-controlled settings for Nirvana.
class NirvanaSettings {
  final LauncherMode mode;
  final ThemeVariant theme;
  final TextSizeVariant textSize;
  final bool showMonochromeIcons;
  final Set<String> essentialPackages;
  final Set<String> hiddenPackages;
  final int focusDurationMinutes; // 0 = no timebox

  const NirvanaSettings({
    this.mode = LauncherMode.calm,
    this.theme = ThemeVariant.warm,
    this.textSize = TextSizeVariant.normal,
    this.showMonochromeIcons = false,
    this.essentialPackages = const {},
    this.hiddenPackages = const {},
    this.focusDurationMinutes = 25,
  });

  NirvanaSettings copyWith({
    LauncherMode? mode,
    ThemeVariant? theme,
    TextSizeVariant? textSize,
    bool? showMonochromeIcons,
    Set<String>? essentialPackages,
    Set<String>? hiddenPackages,
    int? focusDurationMinutes,
  }) {
    return NirvanaSettings(
      mode: mode ?? this.mode,
      theme: theme ?? this.theme,
      textSize: textSize ?? this.textSize,
      showMonochromeIcons: showMonochromeIcons ?? this.showMonochromeIcons,
      essentialPackages: essentialPackages ?? this.essentialPackages,
      hiddenPackages: hiddenPackages ?? this.hiddenPackages,
      focusDurationMinutes: focusDurationMinutes ?? this.focusDurationMinutes,
    );
  }
}

/// Light / Dark / Warm (sepia-toned light).
enum ThemeVariant { light, dark, warm }

/// Small / Normal / Large text scaling.
enum TextSizeVariant { small, normal, large }

extension TextSizeScale on TextSizeVariant {
  double get scale {
    switch (this) {
      case TextSizeVariant.small:
        return 0.85;
      case TextSizeVariant.normal:
        return 1.0;
      case TextSizeVariant.large:
        return 1.2;
    }
  }
}
