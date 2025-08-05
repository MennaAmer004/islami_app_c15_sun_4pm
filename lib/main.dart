import 'package:flutter/material.dart';
import 'package:islami_app/core/preference_manager.dart';

import 'core/color_manager.dart';
import 'modules/home/home_screen.dart';
import 'modules/splash/splash_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await PrefsManager.init();
  runApp(const IslamiApp());
}

class IslamiApp extends StatelessWidget {
  const IslamiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Islami',
      theme: ThemeData(scaffoldBackgroundColor: ColorManager.navBarColor),
      initialRoute: SplashView.routeName,
      routes: {
        SplashView.routeName: (context) => const SplashView(),
        HomeScreen.routeName: (context) => const HomeScreen(),
      },
    );
  }
}
