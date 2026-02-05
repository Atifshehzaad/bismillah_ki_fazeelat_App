import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';

import 'constants/app_theme.dart';
import 'constants/app_colors.dart';
import 'screens/splash_screen.dart';
import 'screens/welcome_screen.dart';
import 'providers/settings_provider.dart';
import 'providers/bookmark_provider.dart';

void main() async { // Make main async
  WidgetsFlutterBinding.ensureInitialized();
  
  // Create and initialize SettingsProvider
  final settingsProvider = SettingsProvider();
  await settingsProvider.loadSettings();

  try {
    runApp(
      MultiProvider(
        providers: [
          ChangeNotifierProvider.value(value: settingsProvider), // Use .value constructor
          ChangeNotifierProvider(create: (_) => BookmarkProvider()),
        ],
        child: const MyApp(),
      ),
    );
  } catch (e, stackTrace) {
    debugPrint('Error initializing app: $e');
    debugPrint('Stack trace: $stackTrace');
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<SettingsProvider>(
      builder: (context, settings, child) {
        return MaterialApp(
          title: 'Bismillah ki Fazeelat',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.lightTheme(settings.fontFamily),
          darkTheme: AppTheme.darkTheme(settings.fontFamily),
          themeMode: ThemeMode.system, // Later sync with settings provider if manual toggle implemented
      
      // Localization for RTL (Urdu)
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [
        Locale('ur', 'PK'), // Urdu
        Locale('en', 'US'), // English (fallback)
      ],
      locale: const Locale('ur', 'PK'), // Force Urdu for now as content is Urdu

      home: IslamicSplashScreen(
        themeColor: AppColors.goldAccent,
        logoAssetPath: 'assets/images/logo.png',
        nextScreen: const WelcomeScreen(),
      ),
    );
      },
    );
  }
}
