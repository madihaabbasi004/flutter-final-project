import 'package:flutter/material.dart';
import 'package:flutter_final_project_12/pages/home_page/screens/homev2.dart';
import 'package:flutter_final_project_12/pages/onboarding/login.dart';
import 'package:flutter_final_project_12/pages/splash_screen/get_started.dart';
import 'package:flutter_final_project_12/pages/splash_screen/splash_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Final Project',
      theme: ThemeData(primarySwatch: Colors.green),
      initialRoute: '/',
      routes: {
        '/': (context) => const SplashScreen(),
        '/getstarted': (context) => const GetStartedScreen(),
        '/login': (context) => const LoginScreen(),
        '/home': (context) => const HomeScreen(),
      },
    );
  }
}
