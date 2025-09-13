import 'package:flutter/material.dart';
import 'package:islami_app/features/main_layout/main_layout.dart';
import 'package:islami_app/features/splash_screens/splash_screen.dart';
import 'package:islami_app/features/sura_details/sura_details.dart';
import '../../features/splash_screens/intro_screens.dart';

class RoutesManager{
  static const String splash = '/splash';
  static const String onBoarding = '/onBoarding';
  static const String mainLayout = '/mainLayout';
  static const String suraDetails = '/suraDetails';
  static const String introScreens = '/introScreens';

  static Map<String, WidgetBuilder> routs = {
    splash : (context)=> SplashScreen(),
    mainLayout : (context)=> MainLayout(),
    suraDetails : (context)=> SuraDetails(),
    onBoarding: (context) => OnboardingScreen(),
  };
}