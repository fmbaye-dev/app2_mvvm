import 'package:app2_mvvm/app_state.dart';
import 'package:app2_mvvm/utils/routeur.dart';
import 'package:app2_mvvm/utils/theme_perso.dart';
import 'package:app2_mvvm/views/page_accueil.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => AppState(),
      child: MonApplication(),
    ),
  );
}

class MonApplication extends StatelessWidget {
  const MonApplication({super.key});

  @override
  Widget build(BuildContext context) {
    //! permet de s'abonner a la class AppState
    context.watch<AppState>();

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: Routeur.routeInitial,
      routes: Routeur.routes,
      onUnknownRoute: (settings) =>
          MaterialPageRoute(builder: (context) => PageAccueil()),

      locale: Locale('fr', 'FR'),
      supportedLocales: [Locale('fr', 'FR'), Locale('en', 'US')],
      localizationsDelegates: [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],

      theme: ThemePerso.modeClair,
      darkTheme: ThemePerso.modeSombre,
      themeMode: AppState().themeChoisi ?? ThemeMode.system,
    );
  }
}
