import 'package:flutter/material.dart';
import 'package:news_appgetx/pages/splash_screen.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  // warna tema aplikasi
  static const Color soft = Color(0xFFB39DDB);
  static const Color purple = Color(0xFF9575CD);
  static const Color bckpurplr = Color(0xFFD1C4E9);

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'News App Ohyul',
      home: SplashScreenPage(),
    );
  }
}
