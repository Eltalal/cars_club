// ignore_for_file: use_key_in_widget_constructors

import 'package:car_app/core/resources/RoutesManager.dart';
import 'package:car_app/ui/Parts/screen/parts_Screen.dart';
import 'package:car_app/ui/buy/screen/buy_screen.dart';
import 'package:car_app/ui/login/screen/createAcc.dart';
import 'package:car_app/ui/login/screen/login_screen.dart';
import 'package:car_app/ui/navigation/screen/nav_Screen.dart';
import 'package:car_app/ui/onboarding/screens/onboarding_screen.dart';
import 'package:car_app/ui/splach/screen/splach_screen.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: RoutesManager.navScreen,
      routes: {
        RoutesManager.onboarding: (_) => const OnboardingScreen(),
        RoutesManager.login: (_) => LoginScreen(),
        RoutesManager.createAcc: (_) => const CreateAccount(),
        RoutesManager.splach: (_) => const SplachScreen(),
        RoutesManager.navScreen: (_) => const NavScreen(),
        RoutesManager.buy: (_) => const BuyScreen(),
        RoutesManager.partScreen: (_) => const PartScreen(),
      },
    );
  }
}
