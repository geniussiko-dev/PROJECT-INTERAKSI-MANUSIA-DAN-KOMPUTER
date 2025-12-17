import 'package:flutter/material.dart';
import 'package:aplikasi_absensi/theme.dart';

class TeacherHomeScreen extends StatelessWidget {
  const TeacherHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          // --- HEADER ANTI ERROR ---
          Container(
            height: size.height * 0.30,
            constraints: const BoxConstraints(minHeight: 250), 
            child: Center(
              // INI OBATNYA: SingleChildScrollView
              child: SingleChildScrollView(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const SizedBox(height: 20),
                    Text('FIVE', style: AppTheme.titleSmall.copyWith(fontSize: 26)),
                    const Text('CHEKCK', style: AppTheme.titleBig),
                    const SizedBox(height: 20),
                    Text('Selamat Datang', style: TextStyle(fontSize: 24, color: Colors.grey[700], fontWeight: FontWeight.w500)),
                    const Text('Bapak/Ibu Guru', style: TextStyle(fontSize: 18, color: AppTheme.textGray)),
                    const SizedBox(height: 10),
                  ],
                ),
              ),
            ),
          ),

          // --- KONTEN BAWAH ---
          Expanded(
            child: Container(
              width: double.infinity,
              decoration: const BoxDecoration(
                color: AppTheme.backgroundGray,
                borderRadius: BorderRadius.only(topLeft: Radius.circular(30), topRight: Radius.circular(30)),
              ),
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 50),
                child: Column(
                  children: [
                    _buildMenuButton(context, label: 'BUAT SESI BARU', icon: Icons.qr_code_scanner, onTap: () => Navigator.pushNamed(context, '/teacher_create_session')),
                    const SizedBox(height: 25),
                    _buildMenuButton(context, label: 'LIHAT RIWAYAT ABSENSI', icon: Icons.access_time_filled, onTap: () => Navigator.pushNamed(context, '/teacher_stats')),
                    const SizedBox(height: 25),
                    _buildMenuButton(context, label: 'LAPORAN & ANALISIS', icon: Icons.bar_chart, onTap: () => Navigator.pushNamed(context, '/teacher_report')),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuButton(BuildContext context, {required String label, required IconData icon, required VoidCallback onTap}) {
    return SizedBox(
      width: double.infinity, height: 60,
      child: ElevatedButton(
        onPressed: onTap,
        style: ElevatedButton.styleFrom(backgroundColor: AppTheme.primaryBlue, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)), elevation: 5),
        child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [Icon(icon, color: Colors.white, size: 28), const SizedBox(width: 15), Text(label, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14))]),
      ),
    );
  }
}