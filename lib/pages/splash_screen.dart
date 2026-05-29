import 'package:flutter/material.dart';
import 'package:news_appgetx/main.dart';
import 'package:news_appgetx/pages/home_page.dart';

class SplashScreenPage extends StatefulWidget {
  const SplashScreenPage({super.key});

  @override
  State<SplashScreenPage> createState() => _SplashScreenPageState();
}

class _SplashScreenPageState extends State<SplashScreenPage> {
  static const Duration splashDuration = Duration(seconds: 5);

  Future<void> _Next() async{
    await Future<void>.delayed(splashDuration);
    // mounted itu adalah pengecekan apakah kita masih di widget tersebut atau enggak
    if (!mounted) return;

    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(builder: (context) => HomePageScreen())
    );
  }

  // initState itu adalah sesuatu yang pertama kali dijalankan ketika page dibuka atau diakses. Dan cuma dijalankan sekali saja.
  @override
  void initState() {
    super.initState();
    _Next();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MainApp.soft,
      // safeArea buat page yang gapake appbar supaya ui nya ngga keganggu sama statusbar navigationbar, atau notch di hp
      body: SafeArea(
        child: Center(
          // ini buat bikin gambar kita jadi bulet
          child: ClipRRect(
            borderRadius: BorderRadius.circular(24),
            child: Image.asset('assets/images/❤️.jpg',
              width: 160,
              height: 160,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  width: 160,
                  height: 160,
                  decoration: BoxDecoration(
                    color: MainApp.purple.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(24)
                  ),
                  child: Icon(
                    Icons.newspaper_rounded,
                    size: 65,
                    color: MainApp.purple,
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}