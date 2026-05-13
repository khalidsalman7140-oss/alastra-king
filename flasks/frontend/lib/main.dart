import 'package:flutter/material.dart';
import 'package:alostoura_app/screens/admin_login_screen.dart';
import 'package:alostoura_app/screens/chat_screen.dart';
import 'package:alostoura_app/screens/home_screen.dart';
import 'package:alostoura_app/screens/onboarding_video_screen.dart';
import 'package:alostoura_app/screens/splash_screen.dart';

void main() {
  runApp(const AlostouraApp());
}

class AlostouraApp extends StatelessWidget {
  const AlostouraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'الأسطورة للدعاية والإعلان',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.light,
        primarySwatch: Colors.deepPurple,
        fontFamily: 'Arial',
      ),
      initialRoute: SplashScreen.routeName,
      routes: {
        SplashScreen.routeName: (context) => const SplashScreen(),
        HomeScreen.routeName: (context) => const HomeScreen(),
        ChatScreen.routeName: (context) => const ChatScreen(),
        OnboardingVideoScreen.routeName: (context) => const OnboardingVideoScreen(),
        AdminLoginScreen.routeName: (context) => const AdminLoginScreen(),
      },
    );
  }
}
