import 'package:flutter/material.dart';
import 'package:aplikasi_absensi/theme.dart';
import 'package:aplikasi_absensi/dummy_data.dart'; // Import Data

class TeacherReportScreen extends StatefulWidget {
  const TeacherReportScreen({super.key});

  @override
  State<TeacherReportScreen> createState() => _TeacherReportScreenState();
}

class _TeacherReportScreenState extends State<TeacherReportScreen> {
  // State Tab (Per Sesi / Per Matkul) - Logic filter sederhana
  bool isPerSesi = true; 

  @override
  Widget build(BuildContext context) {
    // Kita pakai data asli sekarang!
    final List<Session> dataLaporan = activeSessions; // Ambil dari dummy_data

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
                      'LAPORAN & ANALISIS',
                      style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
            ),

            // --- 2. KONTEN UTAMA ---
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    // A. Tab Pilihan
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Row(
                        children: [
                          _buildTabButton("SEMUA LAPORAN", isPerSesi, () => setState(() => isPerSesi = true)),
                          _buildTabButton("RINGKASAN", !isPerSesi, () => setState(() => isPerSesi = false)),
                        ],
                      ),
                    ),

                    const SizedBox(height: 20),

                    // B. Logic Tampilan Data
                    if (dataLaporan.isEmpty) ...[
                      // TAMPILAN JIKA BELUM ADA DATA
                      const SizedBox(height: 50),
                      Icon(Icons.folder_off, size: 80, color: Colors.grey[300]),
                      const SizedBox(height: 20),
                      const Text(
                        "Belum ada data laporan.\nBuat Sesi dulu di menu Home.",
                        textAlign: TextAlign.center,
                        style: TextStyle(color: Colors.grey),
                      ),
                    ] else ...[
                      // TAMPILAN JIKA ADA DATA (Looping dataLaporan)
                      // Kita balik urutannya (reversed) biar yang terbaru muncul paling atas
                      ...dataLaporan.reversed.map((session) {
                        return _buildReportCard(
                          subject: session.subject,
                          date: session.date,
                          time: session.time,
                          hadir: session.attendees,
                          totalStudents: session.totalStudents,
                          status: session.isFinished ? "Selesai" : "Aktif", // Tampilkan status
                        );
                      }),
                    ],
                    
                    const SizedBox(height: 20), 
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
  Widget _buildTabButton(String text, bool isActive, VoidCallback onTap) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: isActive ? AppTheme.primaryBlue : Colors.white,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Text(
            text,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: isActive ? Colors.white : AppTheme.primaryBlue,
              fontWeight: FontWeight.bold,
              fontSize: 13,
            ),
          ),
        ),
      ),
    );
  }

  // Widget Helper Kartu Laporan
  Widget _buildReportCard({
    required String subject,
    required String date,
    required String time,
    required int hadir,
    required int totalStudents,
    required String status,
  }) {
    int tidakHadir = totalStudents - hadir;

    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          // Kalau status Aktif warnanya Biru, kalau Selesai warnanya Abu/Hijau
          color: status == "Aktif" ? AppTheme.primaryBlue : Colors.grey, 
          width: 1
        ),
        boxShadow: [
          BoxShadow(color: Colors.grey.withOpacity(0.1), blurRadius: 5, offset: const Offset(0, 2)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(subject, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF444444))),
              // Badge Status Kecil
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: status == "Aktif" ? Colors.blue[50] : Colors.grey[200],
                  borderRadius: BorderRadius.circular(5),
                ),
                child: Text(status, style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: status == "Aktif" ? Colors.blue : Colors.grey)),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text('Tanggal : $date', style: const TextStyle(color: Colors.grey, fontSize: 12)),
          Text('Waktu : $time', style: const TextStyle(color: Colors.grey, fontSize: 12)),
          
          const SizedBox(height: 20),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildStatItem('Total Siswa', '$totalStudents'),
              _buildStatItem('Hadir', '$hadir'),
              _buildStatItem('Tidak Hadir', '$tidakHadir'),
            ],
          ),

          const SizedBox(height: 20),

          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text("Mengunduh Laporan $subject...")),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.primaryBlue,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                padding: const EdgeInsets.symmetric(vertical: 12),
              ),
              child: const Text('UNDUH PDF LAPORAN', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
            ),
          )
        ],
      ),
    );
  }

  Widget _buildStatItem(String label, String value) {
    return Column(
      children: [
        Text(label, style: const TextStyle(color: Colors.grey, fontSize: 12)),
        const SizedBox(height: 4),
        Text(value, style: const TextStyle(color: Colors.grey, fontWeight: FontWeight.bold, fontSize: 14)),
      ],
    );
  }
}