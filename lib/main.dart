import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'providers/apps_provider.dart';
import 'providers/settings_provider.dart';
import 'services/apps_service.dart';
import 'app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialise Hebrew locale for date formatting.
  await initializeDateFormatting('he', null);

  final settingsProvider = SettingsProvider();
  await settingsProvider.load();

  final appsProvider = AppsProvider(AppsService());
  await appsProvider.load();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: settingsProvider),
        ChangeNotifierProvider.value(value: appsProvider),
      ],
      child: const NirvanaApp(),
    ),
  );
}
