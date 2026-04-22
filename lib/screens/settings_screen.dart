import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/nirvana_settings.dart';
import '../providers/settings_provider.dart';
import '../theme/theme.dart';

/// Settings screen — theme, text size, monochrome icons, focus timer.
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final sp = context.watch<SettingsProvider>();
    final s = sp.settings;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        elevation: 0,
        title: Text('הגדרות', style: Theme.of(context).textTheme.headlineMedium),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(NirvanaSpacing.block),
        children: [
          _SectionTitle('ערכת נושא'),
          _ChoiceSetting<ThemeVariant>(
            label: 'מראה',
            value: s.theme,
            options: const {
              ThemeVariant.warm: 'חם (ברירת מחדל)',
              ThemeVariant.light: 'בהיר',
              ThemeVariant.dark: 'כהה',
            },
            onChanged: sp.setTheme,
          ),
          _SectionTitle('טיפוגרפיה'),
          _ChoiceSetting<TextSizeVariant>(
            label: 'גודל טקסט',
            value: s.textSize,
            options: const {
              TextSizeVariant.small: 'קטן',
              TextSizeVariant.normal: 'רגיל',
              TextSizeVariant.large: 'גדול',
            },
            onChanged: sp.setTextSize,
          ),
          _SectionTitle('תצוגה'),
          SwitchListTile(
            title: Text(
              'אייקונים מונוכרומטיים (טקסט בלבד)',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            value: s.showMonochromeIcons,
            onChanged: sp.setMonochrome,
          ),
          _SectionTitle('Deep Focus'),
          ListTile(
            title: Text('משך פוקוס (דקות)', style: Theme.of(context).textTheme.titleMedium),
            trailing: DropdownButton<int>(
              value: s.focusDurationMinutes,
              items: [10, 15, 20, 25, 30, 45, 60]
                  .map((m) => DropdownMenuItem(value: m, child: Text('$m')))
                  .toList(),
              onChanged: (v) {
                if (v != null) sp.setFocusDuration(v);
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String text;
  const _SectionTitle(this.text);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: NirvanaSpacing.block, bottom: NirvanaSpacing.unit),
      child: Text(
        text,
        style: Theme.of(context).textTheme.bodySmall?.copyWith(
              fontWeight: FontWeight.w600,
              letterSpacing: 0.8,
            ),
      ),
    );
  }
}

class _ChoiceSetting<T> extends StatelessWidget {
  final String label;
  final T value;
  final Map<T, String> options;
  final void Function(T) onChanged;

  const _ChoiceSetting({
    required this.label,
    required this.value,
    required this.options,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(label, style: Theme.of(context).textTheme.titleMedium),
      trailing: DropdownButton<T>(
        value: value,
        items: options.entries
            .map((e) => DropdownMenuItem<T>(value: e.key, child: Text(e.value)))
            .toList(),
        onChanged: (v) {
          if (v != null) onChanged(v);
        },
      ),
    );
  }
}
