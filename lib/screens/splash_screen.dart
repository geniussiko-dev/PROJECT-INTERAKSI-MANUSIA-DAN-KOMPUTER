import 'dart:async';
import 'package:flutter/material.dart';
import '../theme.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    // Timer untuk pindah ke halaman login setelah 3 detik
    Timer(const Duration(seconds: 3), () {
      // Menggunakan pushReplacement agar user tidak bisa kembali ke splash screen
      Navigator.pushReplacementNamed(context, '/login');
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'APLIKASI',
              style: AppTheme.titleSmall.copyWith(fontSize: 28),
            ),
            const Text(
              'ABSENSI',
              style: AppTheme.titleBig,
            ),
            const SizedBox(height: 16),
            const Text(
              'Kelola kehadiran dengan mudah',
              style: TextStyle(
                fontSize: 14,
                color: AppTheme.textGray,
              ),
            ),
          ],
        ),
      ),
    );
  }
}