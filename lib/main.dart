import 'package:flutter/material.dart';
import 'package:tasbeehcountt/view/splashScreen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Tasbeeh & 99 Names',
      home: const SplashScreen(),
    );
  }
}
