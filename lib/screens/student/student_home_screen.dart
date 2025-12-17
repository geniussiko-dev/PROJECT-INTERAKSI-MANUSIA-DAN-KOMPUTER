import 'package:flutter/material.dart';
import 'package:aplikasi_absensi/theme.dart';
import 'package:aplikasi_absensi/dummy_data.dart'; // Import Data

class StudentHomeScreen extends StatefulWidget {
  const StudentHomeScreen({super.key});

  @override
  State<StudentHomeScreen> createState() => _StudentHomeScreenState();
}

class _StudentHomeScreenState extends State<StudentHomeScreen> {
  
  // Fungsi untuk refresh tampilan saat kembali dari halaman lain
  void _refreshData() {
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    // Filter: Sesi Tersedia adalah yang BELUM Selesai
    final List<Session> availableSessions = activeSessions.where((s) => !s.isFinished).toList();

    // Ambil 2 riwayat terakhir untuk ditampilkan di dashboard
    final List<Session> recentHistory = studentHistory.reversed.take(2).toList();

    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          // --- HEADER (DIPERBAIKI SEPERTI GURU) ---
          Container(
            height: size.height * 0.25,
            // Tambahkan batas tinggi minimal supaya header tidak gepeng di layar pendek
            constraints: const BoxConstraints(minHeight: 220), 
            child: Center(
              // PERBAIKAN: Bungkus Column dengan SingleChildScrollView
              // Ini mencegah error "Bottom Overflow" (garis kuning) di header
              child: SingleChildScrollView(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const SizedBox(height: 20), // Jarak aman
                    Text('APLIKASI', style: AppTheme.titleSmall.copyWith(fontSize: 22)),
                    const Text('ABSENSI', style: AppTheme.titleBig),
                    const SizedBox(height: 15),
                    Text(
                      'Selamat Datang', 
                      style: TextStyle(
                        fontSize: 22, 
                        color: Colors.grey[700], 
                        fontWeight: FontWeight.w500
                      )
                    ),
                    const Text(
                      'Siswa', 
                      style: TextStyle(
                        fontSize: 18, 
                        color: AppTheme.textGray
                      )
                    ),
                  ],
                ),
              ),
            ),
          ),

          // --- KONTEN ---
          Expanded(
            child: Container(
              width: double.infinity,
              decoration: const BoxDecoration(
                color: AppTheme.backgroundGray,
                borderRadius: BorderRadius.only(topLeft: Radius.circular(30), topRight: Radius.circular(30)),
              ),
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // --- BAGIAN 1: SESI TERSEDIA (Dinamis) ---
                    const Padding(
                      padding: EdgeInsets.only(left: 5, bottom: 10),
                      child: Text('Sesi Tersedia', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF555555))),
                    ),

                    if (availableSessions.isEmpty)
                      const Padding(
                        padding: EdgeInsets.all(20),
                        child: Center(child: Text("Tidak ada sesi kelas aktif saat ini.", style: TextStyle(color: Colors.grey))),
                      )
                    else
                      ...availableSessions.map((session) => _buildSessionCard(context, session)),

                    const SizedBox(height: 25),

                    // --- BAGIAN 2: RIWAYAT TERAKHIR (Dinamis) ---
                    GestureDetector(
                      onTap: () {
                          Navigator.pushNamed(context, '/student_history').then((_) => _refreshData());
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                        decoration: BoxDecoration(
                          color: AppTheme.primaryBlue,
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [BoxShadow(color: Colors.blue.withOpacity(0.3), blurRadius: 5, offset: const Offset(0, 3))],
                        ),
                        child: const Text('Riwayat Absensi', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14)),
                      ),
                    ),

                    const SizedBox(height: 15),

                    if (recentHistory.isEmpty)
                       const Padding(
                        padding: EdgeInsets.all(10),
                        child: Text("Belum ada riwayat absensi.", style: TextStyle(color: Colors.grey)),
                      )
                    else
                      ...recentHistory.map((session) => _buildHistoryCard(
                        subject: session.subject,
                        date: session.date,
                        time: session.time,
                        status: "HADIR",
                      )),
                      
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // --- Widget Helper 1: Kartu Sesi (Anti Overflow) ---
  Widget _buildSessionCard(BuildContext context, Session session) {
    bool isAttended = studentHistory.contains(session);

    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.blue.shade100),
        boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.1), blurRadius: 5, offset: const Offset(0, 2))],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // 1. TEKS (DIBUNGKUS EXPANDED BIAR GAK NABRAK TOMBOL)
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  session.subject, 
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Color(0xFF444444)),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis, // Tambah ini biar aman
                ),
                const SizedBox(height: 4),
                Text(session.time, style: const TextStyle(fontSize: 12, color: AppTheme.textGray)),
              ],
            ),
          ),
          
          const SizedBox(width: 8), // Jarak antara teks dan tombol

          // 2. Tombol Scan
          ElevatedButton(
            onPressed: isAttended 
              ? null 
              : () {
                  Navigator.pushNamed(context, '/student_scan_qr').then((_) => _refreshData());
                },
            style: ElevatedButton.styleFrom(
              backgroundColor: isAttended ? Colors.grey : AppTheme.primaryBlue,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              minimumSize: const Size(0, 35),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            ),
            child: Text(
              isAttended ? 'Sudah Hadir' : 'Pindai QR',
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }

  // --- Widget Helper 2: Kartu Riwayat (Anti Overflow) ---
  Widget _buildHistoryCard({required String subject, required String date, required String time, required String status}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.05), blurRadius: 3, offset: const Offset(0, 1))],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // TEKS (DIBUNGKUS EXPANDED)
          Expanded( 
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                RichText(
                  text: TextSpan(
                    style: const TextStyle(color: Colors.black87, fontSize: 14), 
                    children: [
                      TextSpan(text: subject, style: const TextStyle(fontWeight: FontWeight.bold)),
                      TextSpan(text: ' - $date', style: const TextStyle(color: AppTheme.textGray))
                    ]
                  ),
                  overflow: TextOverflow.ellipsis, 
                  maxLines: 2, 
                ),
                const SizedBox(height: 4),
                Text(time, style: const TextStyle(color: AppTheme.textGray, fontSize: 12)),
              ],
            ),
          ),
          
          const SizedBox(width: 10),
          
          Text(status, style: const TextStyle(color: AppTheme.primaryBlue, fontWeight: FontWeight.bold, fontSize: 14)),
        ],
      ),
    );
  }
}