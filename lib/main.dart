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
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      home: const HomeScreen(),
    );
  }
}