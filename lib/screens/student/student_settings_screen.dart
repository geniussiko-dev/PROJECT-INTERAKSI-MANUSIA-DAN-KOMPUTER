import 'package:flutter/material.dart';
import 'package:aplikasi_absensi/theme.dart';

class StudentSettingsScreen extends StatefulWidget {
  const StudentSettingsScreen({super.key});

  @override
  State<StudentSettingsScreen> createState() => _StudentSettingsScreenState();
}

class _StudentSettingsScreenState extends State<StudentSettingsScreen> {
  // State Switch
  bool _notifAbsensi = true;
  bool _notifJadwal = true;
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
                    // KELOMPOK 1: NOTIFIKASI
                    _buildSectionTitle('Notifikasi'),
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Column(
                        children: [
                          _buildSwitchTile(
                            title: 'Pengingat Absensi',
                            subtitle: 'Ingatkan saya 15 menit sebelum kelas',
                            value: _notifAbsensi,
                            onChanged: (val) => setState(() => _notifAbsensi = val),
                          ),
                          const Divider(height: 1, indent: 20, endIndent: 20),
                          _buildSwitchTile(
                            title: 'Info Jadwal',
                            subtitle: 'Notifikasi perubahan jadwal kuliah',
                            value: _notifJadwal,
                            onChanged: (val) => setState(() => _notifJadwal = val),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 25),

                    // KELOMPOK 2: TAMPILAN
                    _buildSectionTitle('Tampilan'),
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Column(
                        children: [
                          _buildSwitchTile(
                            title: 'Mode Gelap',
                            subtitle: 'Ganti tema aplikasi jadi gelap',
                            value: _darkMode,
                            onChanged: (val) => setState(() => _darkMode = val),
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
                            title: 'Pusat Bantuan',
                            icon: Icons.help_outline,
                            onTap: () {},
                          ),
                          const Divider(height: 1, indent: 20, endIndent: 20),
                          _buildNavTile(
                            title: 'Tentang Aplikasi',
                            icon: Icons.info_outline,
                            onTap: () {
                               showAboutDialog(
                                context: context,
                                applicationName: 'Aplikasi Absensi Siswa',
                                applicationVersion: '1.0.0',
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // --- Widget Helper ---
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