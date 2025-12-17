import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:aplikasi_absensi/theme.dart';
import 'package:aplikasi_absensi/dummy_data.dart'; // Ambil data dari sini

class TeacherQrGeneratorScreen extends StatelessWidget {
  const TeacherQrGeneratorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Cek Data
    if (activeSessions.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: const Text("Error")),
        body: const Center(child: Text("Belum ada sesi yang dibuat.")),
      );
    }

    // Ambil Sesi Terakhir
    final Session currentSession = activeSessions.last;
    final String qrData = "${currentSession.subject}-${currentSession.date}-${currentSession.time}";

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('SCAN ABSENSI', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(30),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                currentSession.subject,
                style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppTheme.textBlack),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 10),
              Text(
                "${currentSession.date} • ${currentSession.time}",
                style: const TextStyle(fontSize: 16, color: AppTheme.textGray),
              ),
              
              const SizedBox(height: 40),
              
              // --- GAMBAR QR ---
              QrImageView(
                data: qrData,
                version: QrVersions.auto,
                size: 280.0,
              ),
              
              const SizedBox(height: 20),
              const Text("Silakan Scan", style: TextStyle(color: Colors.grey)),

              const SizedBox(height: 50),

              // --- TOMBOL TUTUP SESI (YANG DIMINTA) ---
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton.icon(
                  onPressed: () {
                    // Kembali ke Dashboard Guru
                    Navigator.popUntil(context, ModalRoute.withName('/teacher_dashboard'));
                  },
                  icon: const Icon(Icons.check_circle, color: Colors.white),
                  label: const Text(
                    "TUTUP SESI", 
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white)
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.redAccent, // Warna Merah biar kelihatan tombol keluar
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                    elevation: 2,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}