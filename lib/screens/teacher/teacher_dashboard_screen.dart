import 'package:flutter/material.dart';
import 'package:aplikasi_absensi/theme.dart';
import 'package:aplikasi_absensi/dummy_data.dart'; // <--- Import Data

class TeacherDashboardScreen extends StatefulWidget {
  const TeacherDashboardScreen({super.key});

  @override
  State<TeacherDashboardScreen> createState() => _TeacherDashboardScreenState();
}

class _TeacherDashboardScreenState extends State<TeacherDashboardScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundGray,
      body: SafeArea(
        child: Column(
          children: [
            // --- HEADER ---
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 20),
              decoration: const BoxDecoration(
                color: Color.fromARGB(255, 183, 15, 93),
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
                      'DASHBOARD',
                      style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold, letterSpacing: 1),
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
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // --- Bagian Statistik ---
                    const Text('Ringkasan Absensi\nHari Ini', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 15),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // Hitung Total Sesi secara Dinamis
                        _buildStatCard(
                          title: 'Total Sesi', 
                          count: '${activeSessions.length}', // Data Real
                          icon: Icons.assignment, 
                          color: const Color.fromARGB(255, 219, 184, 70)
                        ),
                        _buildStatCard(title: 'Hadir', count: '0', icon: Icons.check_circle_outline, color: Colors.lightGreen.shade400),
                        _buildStatCard(title: 'Tidak Hadir', count: '0', icon: Icons.cancel_outlined, color: Colors.amber.shade300),
                      ],
                    ),
                    
                    const SizedBox(height: 30),
                    
                    // --- Bagian Sesi Aktif (LIST DINAMIS) ---
                    const Text('Sesi Aktif', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 15),

                    // LOGIKA: Jika Kosong tampilkan pesan, Jika ada tampilkan List
                    activeSessions.isEmpty
                    ? Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(color: const Color.fromARGB(255, 224, 171, 14), borderRadius: BorderRadius.circular(10)),
                        child: const Center(child: Text("Belum ada sesi aktif.\nSilakan 'Buat Sesi Baru' dulu.", textAlign: TextAlign.center, style: TextStyle(color: Colors.grey))),
                      )
                    : ListView.builder(
                        shrinkWrap: true, // Agar bisa di dalam SingleChildScrollView
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: activeSessions.length,
                        itemBuilder: (context, index) {
                          // Ambil data session per item
                          final session = activeSessions[index];
                          return _buildActiveSessionCard(
                            subject: session.subject,
                            time: session.time,
                            attendees: session.attendees,
                            totalStudents: session.totalStudents,
                          );
                        },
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

  // --- Widgets Helper (Tetap Sama) ---
  Widget _buildStatCard({required String title, required String count, required IconData icon, required Color color}) {
    return Container(
      width: 100, height: 140,
      padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 8),
      decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(15), boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.2), blurRadius: 5)]),
      child: Column(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text(title, textAlign: TextAlign.center, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13)), Text(count, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 28)), Icon(icon, color: Colors.white70, size: 28)]),
    );
  }

  Widget _buildActiveSessionCard({required String subject, required String time, required int attendees, required int totalStudents}) {
    double progress = totalStudents == 0 ? 0 : attendees / totalStudents;
    return Container(
      margin: const EdgeInsets.only(bottom: 15), padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(10), border: Border.all(color: AppTheme.primaryBlue.withOpacity(0.6)), boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.1), blurRadius: 4)]),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text(subject, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)), Text('$attendees/$totalStudents Siswa', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13))]), const SizedBox(height: 4), Text('Waktu : $time', style: const TextStyle(fontSize: 11, color: Colors.grey)), const SizedBox(height: 10), ClipRRect(borderRadius: BorderRadius.circular(10), child: LinearProgressIndicator(value: progress, minHeight: 6, backgroundColor: Colors.grey[300], valueColor: const AlwaysStoppedAnimation<Color>(AppTheme.primaryBlue)))]),
    );
  }
}