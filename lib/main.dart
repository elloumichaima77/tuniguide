import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() => runApp(const TuniGuideApp());

class TuniGuideApp extends StatelessWidget {
  const TuniGuideApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TuniGuide',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF0077B6)),
        scaffoldBackgroundColor: const Color(0xFFF5F8FB),
      ),
      home: const HomeScreen(),
    );
  }
}