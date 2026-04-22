/// The three launcher operating modes.
enum LauncherMode {
  /// Default — clean home, 4–6 apps, one widget.
  calm,

  /// Deep Focus — distracting apps hidden, optional timebox.
  deepFocus,

  /// Weekend — softer configuration (camera, music instead of work apps).
  weekend;

  String get label {
    switch (this) {
      case LauncherMode.calm:
        return 'Calm';
      case LauncherMode.deepFocus:
        return 'Deep Focus';
      case LauncherMode.weekend:
        return 'Weekend';
    }
  }

  String get labelHe {
    switch (this) {
      case LauncherMode.calm:
        return 'רגוע';
      case LauncherMode.deepFocus:
        return 'פוקוס עמוק';
      case LauncherMode.weekend:
        return 'סוף שבוע';
    }
  }
}
