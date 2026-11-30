import 'package:flutter/material.dart';

import 'splash_screen.dart';

void main() {
  runApp(const EcoCityApp());
}

/// Root widget aplikasi EcoCity – Aplikasi Pelaporan Kebersihan Lingkungan.
class EcoCityApp extends StatelessWidget {
  const EcoCityApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'SmartHealth',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromARGB(255, 3, 77, 90)
        ),
        useMaterial3: true,
      ),
      home: const SplashScreen(),
    );
  }
}