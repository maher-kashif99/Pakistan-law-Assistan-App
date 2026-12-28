import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'core/theme/app_theme.dart';
import 'core/router/app_router.dart';
import 'core/services/firebase_service.dart';
import 'core/services/local_db.dart';
import 'providers/app_providers.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize SharedPreferences for theme persistence
  final prefs = await SharedPreferences.getInstance();

  // Initialize the local offline database
  await LocalDatabase().init();

  // Firebase (Auth + Firestore). Guarded: without google-services.json the
  // app runs in local/demo mode instead of crashing.
  await FirebaseService.init();

  runApp(
    ProviderScope(
      overrides: [
        sharedPrefsProvider.overrideWithValue(prefs),
      ],
      child: const PakistanLawAssistant(),
    ),
  );
}

class PakistanLawAssistant extends ConsumerWidget {
  const PakistanLawAssistant({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(routerProvider);
    // Screens are designed on light surfaces with dark text. Forcing the
    // light theme prevents white-on-white invisible text in dark mode.
    const themeMode = ThemeMode.light;

    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'Pakistan Law Assistant',
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.lightTheme,
      themeMode: themeMode,
      routerConfig: router,
    );
  }
}
