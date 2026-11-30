import 'package:flutter/material.dart';

/// Halaman Tentang yang menampilkan informasi mengenai aplikasi EcoCity.
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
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
            const SizedBox(height: 20),
            const Text(
              'SmartHealth',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1B7A37),
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Lingkungan Bersih, Kota Sehat',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: Color(0xFF1B7A37),
              ),
            ),
          ],
        ),
      ),
    );
  }
}