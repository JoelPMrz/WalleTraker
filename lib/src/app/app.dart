import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:walletracker/src/core/utils/localization_extensions.dart';
import 'package:walletracker/src/core/themes/app_theme.dart';
import 'package:beamer/beamer.dart';
import 'package:walletracker/src/routes/routes_manager.dart';
import '../../l10n/app_localizations.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {

    return MaterialApp.router(

      // --- BEAMER  ---
      routeInformationParser:  BeamerParser(),
      routerDelegate: RouteManager.delegate,
      backButtonDispatcher:  BeamerBackButtonDispatcher(delegate: RouteManager.delegate),

      // --- THEME  ---
      theme: lightTheme,
      darkTheme: darkTheme,
      themeMode: ThemeMode.system,

      // --- LANGUAGES ---
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [
        Locale('en', ''),
        Locale('es', ''),
      ],

      onGenerateTitle: (context) => context.loc.appTitle,

    );
  }
}