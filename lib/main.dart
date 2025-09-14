import 'package:blu_app/config/routes/app_router.dart';
import 'package:blu_app/config/theme/themes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Blu Bank',
      debugShowCheckedModeBanner: false,
      routerConfig: appRouter,
      theme: lightTheme(),
      darkTheme: darkTheme(),
      supportedLocales: const [
        Locale('fa'), 
        Locale('en'), 
      ],
      locale: const Locale('fa','IR'),
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
    );
  }
}
