import 'package:flutter/material.dart';
import 'package:islami_app/config/theme/theme.dart';
import 'package:islami_app/core/routes_manager/routes_manager.dart';
import 'package:islami_app/features/splash_screens/splash_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeManager.light,
      themeMode: ThemeMode.light,
      home: SplashScreen(),
      routes: RoutesManager.routs,
      initialRoute: RoutesManager.splash,
    );
  }
}
