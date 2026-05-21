import 'package:flutter/material.dart';
import 'package:lahjah_app/app/routes.dart';

import '../features/auth/presentation/screens/splash_screen.dart';
import 'app_theme.dart';
class LahjahApp extends StatefulWidget {
  const LahjahApp({super.key});

  @override
  State<LahjahApp> createState() => _LahjahAppState();
}

class _LahjahAppState extends State<LahjahApp> {
  @override
  Widget build(BuildContext context) {
    return Builder(
      builder: (context) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Lahjah App',
          //navigatorKey: navigatorKey,
          initialRoute: SplashScreen.name,
          onGenerateRoute: Routes.onGenerateRoute,
          theme: AppTheme.lightTheme,
          // darkTheme: AppTheme.darkTheme,
          // localizationsDelegates: [
          //   AppLocalizations.delegate,
          //   GlobalMaterialLocalizations.delegate,
          //   GlobalWidgetsLocalizations.delegate,
          //   GlobalCupertinoLocalizations.delegate,
          // ],
          // supportedLocales: localizationProvider.supportedLocales,
          // locale: localizationProvider.locale,
        );
      }
    );
  }
}
