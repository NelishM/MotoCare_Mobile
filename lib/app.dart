import 'package:flutter/material.dart';
import 'package:moto_care/Pages/splash_page.dart';
import 'package:moto_care/Pages/onboarding_page.dart';
import 'package:moto_care/Pages/login_page.dart';
import 'package:moto_care/Pages/signup_page.dart';
import 'package:moto_care/Pages/dashboard_page.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => const SplashPage(),
        '/onboarding': (context) => const OnboardingPage(),
        '/login': (context) => const LoginPage(),
        '/signup': (context) => const SignupPage(),
        '/dashboard': (context) => const DashboardPage(),
      },
    );
  }
}
