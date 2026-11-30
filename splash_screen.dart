import 'package:flutter/material.dart';

import 'HomePage.dart';

/// Halaman pembuka (Splash Screen) aplikasi EcoCity.
/// Menampilkan ikon lingkungan, nama aplikasi, slogan, indikator loading,
/// lalu berpindah otomatis ke halaman utama setelah 3 detik.
/// 
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _navigateToHome();
  }

  Future<void> _navigateToHome() async {
    await Future.delayed(const Duration(seconds: 3));
    if (!mounted) return;

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const HomePage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: const Color(0xFFEAF7EE),
                  borderRadius: BorderRadius.circular(24),
                ),
                child: const Icon(
                  Icons.eco,
                  size: 72,
                  color: Color(0xFF1B7A37),
                ),
              ),
              const SizedBox(height: 24),
              const Text(
                'SmartHealth',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1B7A37),
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Pelayanan Mudah, Masyarakat Sehat',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.black54,
                ),
              ),
              const SizedBox(height: 32),
              const CircularProgressIndicator(
                color: Color(0xFF1B7A37),
              ),
            ],
          ),
        ),
      ),
    );
  }
}