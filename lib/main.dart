import 'package:flutter/material.dart';
import 'package:test_coffee_app/app_widget/my_bottom_nav_bar.dart';
import 'package:test_coffee_app/splesh/my_splash_page.dart';
// import 'package:test_coffee_app/pages/splash_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SplashPage(),
    );
  }
}

