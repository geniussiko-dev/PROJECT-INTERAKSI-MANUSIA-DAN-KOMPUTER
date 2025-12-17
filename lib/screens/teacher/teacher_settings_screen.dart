import 'package:flutter/material.dart';
import 'package:aplikasi_absensi/theme.dart';

class TeacherSettingsScreen extends StatefulWidget {
  const TeacherSettingsScreen({super.key});

  @override
  State<TeacherSettingsScreen> createState() => _TeacherSettingsScreenState();
}

class _TeacherSettingsScreenState extends State<TeacherSettingsScreen> {
  // State untuk Switch (Simulasi Pilihan)
  bool _notifAbsensi = true;
  bool _notifSistem = false;
  bool _biometricLogin = true;
  bool _darkMode = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundGray,
      body: SafeArea(
        child: Column(
          children: [
            // --- 1. HEADER ---
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 20),
              decoration: const BoxDecoration(
                color: AppTheme.primaryBlue,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(20),
                  bottomRight: Radius.circular(20),
                ),
              ),
              child: const Center(
                child: Text(
                  'PENGATURAN',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1,
                  ),
                ),
              ),
            ),

            // --- 2. LIST PENGATURAN ---
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // KELOMPOK 1: UMUM
                    _buildSectionTitle('Umum'),
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Column(
                        children: [
                          _buildSwitchTile(
                            title: 'Notifikasi Absensi',
                            subtitle: 'Dapatkan info saat siswa absen',
                            value: _notifAbsensi,
                            onChanged: (val) => setState(() => _notifAbsensi = val),
                          ),
                          const Divider(height: 1, indent: 20, endIndent: 20),
                          _buildSwitchTile(
                            title: 'Suara & Getar',
                            subtitle: 'Bunyi saat notifikasi masuk',
                            value: _notifSistem,
                            onChanged: (val) => setState(() => _notifSistem = val),
                          ),
                          
                          // --- TAMBAHAN BARU (Biar _darkMode kepakai) ---
                          const Divider(height: 1, indent: 20, endIndent: 20),
                          _buildSwitchTile(
                            title: 'Mode Gelap',
                            subtitle: 'Ubah tampilan jadi gelap',
                            value: _darkMode, // Nah, sekarang variabelnya kepakai!
                            onChanged: (val) => setState(() => _darkMode = val),
                          ),
                          // ----------------------------------------------
                          
                        ],
                      ),
                    ),

                    const SizedBox(height: 25),

                    // KELOMPOK 2: KEAMANAN
                    _buildSectionTitle('Keamanan'),
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Column(
                        children: [
                          _buildSwitchTile(
                            title: 'Login Biometrik',
                            subtitle: 'Masuk dengan sidik jari/wajah',
                            value: _biometricLogin,
                            onChanged: (val) => setState(() => _biometricLogin = val),
                          ),
                          const Divider(height: 1, indent: 20, endIndent: 20),
                          _buildNavTile(
                            title: 'Ubah Kata Sandi',
                            icon: Icons.lock_outline,
                            onTap: () {
                              // Navigasi ke ubah password
                            },
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 25),

                    // KELOMPOK 3: LAINNYA
                    _buildSectionTitle('Lainnya'),
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Column(
                        children: [
                          _buildNavTile(
                            title: 'Kebijakan Privasi',
                            icon: Icons.privacy_tip_outlined,
                            onTap: () {},
                          ),
                          const Divider(height: 1, indent: 20, endIndent: 20),
                          _buildNavTile(
                            title: 'Syarat & Ketentuan',
                            icon: Icons.description_outlined,
                            onTap: () {},
                          ),
                          const Divider(height: 1, indent: 20, endIndent: 20),
                          _buildNavTile(
                            title: 'Tentang Aplikasi',
                            icon: Icons.info_outline,
                            onTap: () {
                              showAboutDialog(
                                context: context,
                                applicationName: 'Aplikasi Absensi',
                                applicationVersion: '1.0.0',
                                applicationLegalese: '© 2025 Universitas',
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                    
                    const SizedBox(height: 30),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // --- Widget Helper: Judul Bagian ---
  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 10, bottom: 10),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.bold,
          color: Colors.grey,
        ),
      ),
    );
  }

  // --- Widget Helper: Item dengan Switch (On/Off) ---
  Widget _buildSwitchTile({
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15)),
      subtitle: Text(subtitle, style: const TextStyle(fontSize: 12, color: Colors.grey)),
      trailing: Switch(
        value: value,
        onChanged: onChanged,
        activeColor: AppTheme.primaryBlue,
      ),
    );
  }

  // --- Widget Helper: Item dengan Panah Navigasi ---
  Widget _buildNavTile({
    required String title,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
      leading: Icon(icon, color: AppTheme.primaryBlue, size: 22),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15)),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
      onTap: onTap,
    );
  }
}