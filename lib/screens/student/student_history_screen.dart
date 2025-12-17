import 'package:flutter/material.dart';
import 'package:aplikasi_absensi/theme.dart';
import 'package:aplikasi_absensi/dummy_data.dart'; // 1. Import Data

class StudentHistoryScreen extends StatefulWidget {
  const StudentHistoryScreen({super.key});

  @override
  State<StudentHistoryScreen> createState() => _StudentHistoryScreenState();
}

class _StudentHistoryScreenState extends State<StudentHistoryScreen> {
  // State Filter (Per Tanggal / Per Matkul)
  // Untuk MVP ini, kita tampilkan list yang sama dulu, tapi logic UI-nya jalan.
  bool isPerTanggal = true;

  @override
  Widget build(BuildContext context) {
    // 2. Ambil data asli dari riwayat siswa (dibalik biar yang baru di atas)
    final List<Session> myHistory = studentHistory.reversed.toList();

    return Scaffold(
      backgroundColor: AppTheme.backgroundGray,
      body: SafeArea(
        child: Column(
          children: [
            // --- HEADER ---
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 25),
              decoration: const BoxDecoration(
                color: AppTheme.primaryBlue,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(20),
                  bottomRight: Radius.circular(20),
                ),
              ),
              child: Stack(
                children: [
                  Positioned(
                    left: 10, top: 0, bottom: 0,
                    child: IconButton(
                      icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ),
                  const Center(
                    child: Text(
                      'RIWAYAT ABSENSI',
                      style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
            ),

            // --- KONTEN ---
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    // Toggle Button
                    Container(
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(10), boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.1), blurRadius: 5)]),
                      child: Row(
                        children: [
                          _buildTabButton(text: 'PER TANGGAL', isActive: isPerTanggal, onTap: () => setState(() => isPerTanggal = true)),
                          _buildTabButton(text: 'PER MATA KULIAH', isActive: !isPerTanggal, onTap: () => setState(() => isPerTanggal = false)),
                        ],
                      ),
                    ),

                    const SizedBox(height: 20),

                    // Filter Bar (Hiasan UI)
                    Container(
                      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
                      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(10), border: Border.all(color: Colors.grey.shade300)),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Icon(Icons.arrow_back_ios, size: 16, color: AppTheme.primaryBlue),
                          Text(isPerTanggal ? "Bulan Ini" : "Semua Mapel", style: const TextStyle(fontWeight: FontWeight.bold, color: AppTheme.primaryBlue)),
                          const Icon(Icons.arrow_forward_ios, size: 16, color: AppTheme.primaryBlue),
                        ],
                      ),
                    ),

                    const SizedBox(height: 20),

                    // LIST RIWAYAT DINAMIS
                    if (myHistory.isEmpty) ...[
                      const SizedBox(height: 50),
                      Icon(Icons.history_toggle_off, size: 80, color: Colors.grey[300]),
                      const SizedBox(height: 15),
                      const Text("Belum ada riwayat absensi.", style: TextStyle(color: Colors.grey)),
                    ] else ...[
                      // Looping data asli
                      ...myHistory.map((session) {
                        return _buildHistoryCard(
                          subject: session.subject,
                          date: session.date,
                          time: session.time,
                          status: "HADIR",
                        );
                      }),
                    ],
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Widget Helper Tab
  Widget _buildTabButton({required String text, required bool isActive, required VoidCallback onTap}) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(color: isActive ? AppTheme.primaryBlue : Colors.white, borderRadius: BorderRadius.circular(8)),
          child: Text(text, textAlign: TextAlign.center, style: TextStyle(color: isActive ? Colors.white : AppTheme.primaryBlue, fontWeight: FontWeight.bold, fontSize: 13)),
        ),
      ),
    );
  }

  // Widget Helper Kartu
  Widget _buildHistoryCard({required String subject, required String date, required String time, required String status}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppTheme.primaryBlue.withOpacity(0.5)),
        boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.05), blurRadius: 5, offset: const Offset(0, 2))],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(subject, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: Color(0xFF555555))),
              const SizedBox(height: 4),
              Text(date, style: const TextStyle(fontSize: 12, color: Colors.grey)),
              const SizedBox(height: 2),
              Text("Waktu : $time", style: const TextStyle(fontSize: 12, color: Colors.grey)),
            ],
          ),
          Text(status, style: const TextStyle(color: AppTheme.primaryBlue, fontWeight: FontWeight.bold, fontSize: 15)),
        ],
      ),
    );
  }
}