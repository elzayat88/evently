import 'package:_04_evently/firebase_options.dart';
import 'package:_04_evently/provider/app_language_provider.dart';
import 'package:_04_evently/provider/app_theme_provider.dart';
import 'package:_04_evently/provider/event_list_provider.dart';
import 'package:_04_evently/screens/add_event/add_event.dart';
import 'package:_04_evently/screens/auth/login/login_screen.dart';
import 'package:_04_evently/screens/auth/register/register_screen.dart';
import 'package:_04_evently/screens/home/home.dart';
import 'package:_04_evently/screens/onboarding/onboarding.dart';
import 'package:_04_evently/screens/setup_screen.dart';
import 'package:_04_evently/utiles/app_routes.dart';
import 'package:_04_evently/utiles/app_theme.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'l10n/app_localizations.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await FirebaseFirestore.instance.disableNetwork(); 
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => AppLanguageProvider()),
        ChangeNotifierProvider(create: (context) => AppThemeProvider()),
        ChangeNotifierProvider(create: (context) => EventListProvider()),
      ],
      child: Evently(),
    ),
  );
}

class Evently extends StatelessWidget {
  const Evently({super.key});

  @override
  Widget build(BuildContext context) {
    var languageProvider = Provider.of<AppLanguageProvider>(context);
    var themeProvider = Provider.of<AppThemeProvider>(context);
    return MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,

      supportedLocales: AppLocalizations.supportedLocales,

      debugShowCheckedModeBanner: false,
      initialRoute: AppRoutes.homeRoute,
      routes: {
        AppRoutes.setupRoute: (_) => SetupScreen(),
        AppRoutes.homeRoute: (_) => Home(),
        AppRoutes.loginScreenRoute: (_) => LoginScreen(),
        AppRoutes.registerScreenRoute: (_) => RegisterScreen(),
        AppRoutes.onboardinScreenRoute: (_) => IntroScreen(),
        AppRoutes.addEventScreenRoute: (_) => AddEvent(),
      },

      locale: Locale(languageProvider.appLanguage),
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: themeProvider.themeMode,
    );
  }
}
