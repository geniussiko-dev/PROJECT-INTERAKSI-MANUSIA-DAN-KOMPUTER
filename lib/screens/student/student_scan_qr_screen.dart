import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart'; // 1. Import Library Scanner
import 'package:aplikasi_absensi/theme.dart';
import 'package:aplikasi_absensi/dummy_data.dart';

class StudentScanQrScreen extends StatefulWidget {
  const StudentScanQrScreen({super.key});

  @override
  State<StudentScanQrScreen> createState() => _StudentScanQrScreenState();
}

class _StudentScanQrScreenState extends State<StudentScanQrScreen> {
  // Controller untuk mengatur kamera (Flash, Start, Stop)
  MobileScannerController cameraController = MobileScannerController(
    detectionSpeed: DetectionSpeed.noDuplicates, // Biar gak scan berkali-kali dalam 1 detik
  );

  bool isScanCompleted = false; // Supaya tidak muncul dialog dobel

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black, // Background hitam biar fokus ke kamera
      body: Stack(
        children: [
          // --- 1. LAYAR KAMERA (FULL SCREEN) ---
          MobileScanner(
            controller: cameraController,
            onDetect: (capture) {
              // Logic saat QR ditemukan
              if (!isScanCompleted) {
                final List<Barcode> barcodes = capture.barcodes;
                if (barcodes.isNotEmpty) {
                  // QR Ditemukan!
                  setState(() {
                    isScanCompleted = true; // Kunci biar gak scan lagi
                  });
                  
                  // Ambil data text dari QR (Opsional, untuk validasi nanti)
                  // String code = barcodes.first.rawValue ?? "---";
                  // print("QR Code Found: $code");

                  // Jalankan Logika Absen
                  _processAttendance(context);
                }
              }
            },
          ),

          // --- 2. OVERLAY TAMPILAN (Back Button & Bingkai) ---
          SafeArea(
            child: Column(
              children: [
                // Header Transparan
                Padding(
                  padding: const EdgeInsets.all(20),
                  child: Row(
                    children: [
                      CircleAvatar(
                        backgroundColor: Colors.white,
                        child: IconButton(
                          icon: const Icon(Icons.arrow_back_ios, color: AppTheme.textBlack, size: 20),
                          onPressed: () => Navigator.pop(context),
                        ),
                      ),
                      const Expanded(
                        child: Text(
                          'PINDAI QR CODE',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w900,
                            fontSize: 20,
                            shadows: [Shadow(color: Colors.black, blurRadius: 10)],
                          ),
                        ),
                      ),
                      const SizedBox(width: 40),
                    ],
                  ),
                ),

                const Spacer(),

                // Bingkai Fokus (Supaya user mengarahkan ke tengah)
                Center(
                  child: Container(
                    height: 280,
                    width: 280,
                    decoration: BoxDecoration(
                      color: Colors.transparent,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: AppTheme.primaryBlue,
                        width: 4, // Border lebih tebal
                      ),
                    ),
                    child: Stack(
                      children: [
                        // Hiasan Pojok (Opsional, biar keren)
                        _buildCornerBrackets(),
                        // Garis Scan Animasi (Opsional)
                        Center(child: Container(height: 1, color: Colors.red.withOpacity(0.5))),
                      ],
                    ),
                  ),
                ),
                
                const SizedBox(height: 20),
                
                const Text(
                  'Arahkan kamera ke QR code',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white, 
                    fontSize: 16, 
                    fontWeight: FontWeight.w500,
                    shadows: [Shadow(color: Colors.black, blurRadius: 5)],
                  ),
                ),

                const Spacer(),

                // Tombol Flash & Switch Camera
                Padding(
                  padding: const EdgeInsets.only(bottom: 30),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Tombol Flash
                      IconButton(
                        onPressed: () => cameraController.toggleTorch(),
                        icon: const Icon(Icons.flash_on, color: Colors.white, size: 30),
                      ),
                      const SizedBox(width: 40),
                      // Tombol Putar Kamera (Depan/Belakang)
                      IconButton(
                        onPressed: () => cameraController.switchCamera(),
                        icon: const Icon(Icons.cameraswitch, color: Colors.white, size: 30),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // --- LOGIKA PROSES ABSENSI (SAMA SEPERTI SEBELUMNYA) ---
  void _processAttendance(BuildContext context) {
    if (activeSessions.isEmpty) {
      _showErrorResult("Tidak ada kelas yang sedang berlangsung.");
      return;
    }

    Session targetSession = activeSessions.last;

    if (targetSession.isFinished) {
      _showErrorResult("Sesi kelas sudah DITUTUP oleh Guru.");
      return;
    }

    if (studentHistory.contains(targetSession)) {
      _showErrorResult("Anda sudah melakukan presensi di kelas ini!");
      return;
    }

    // SUKSES
    setState(() {
      targetSession.attendees++;
      studentHistory.add(targetSession);
    });

    _showSuccessDialog(targetSession);
  }

  void _showErrorResult(String message) {
    // Matikan scanner sebentar lalu nyalakan lagi setelah user baca error
    // Atau langsung back
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => AlertDialog(
        title: const Icon(Icons.error, color: Colors.red, size: 50),
        content: Text(message, textAlign: TextAlign.center),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(ctx);
              Navigator.pop(context); // Kembali ke dashboard
            },
            child: const Text("Tutup"),
          )
        ],
      ),
    );
  }

  void _showSuccessDialog(Session session) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        title: const Column(
          children: [
            Icon(Icons.check_circle, color: Colors.green, size: 60),
            SizedBox(height: 10),
            Text("Berhasil Hadir!", style: TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
        content: Text(
          "Kehadiran tercatat di:\n${session.subject}",
          textAlign: TextAlign.center,
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(ctx);
              Navigator.pop(context); // Kembali ke Dashboard
            },
            child: const Text("OK"),
          )
        ],
      ),
    );
  }

  Widget _buildCornerBrackets() {
    // (Widget hiasan sama seperti sebelumnya)
    double bracketLength = 30; double thickness = 5; Color color = AppTheme.primaryBlue;
    return SizedBox(
      height: double.infinity, width: double.infinity, 
      child: Stack(children: [
         Positioned(top: 10, left: 10, child: Container(height: thickness, width: bracketLength, color: color)), Positioned(top: 10, left: 10, child: Container(height: bracketLength, width: thickness, color: color)),
         Positioned(top: 10, right: 10, child: Container(height: thickness, width: bracketLength, color: color)), Positioned(top: 10, right: 10, child: Container(height: bracketLength, width: thickness, color: color)),
         Positioned(bottom: 10, left: 10, child: Container(height: thickness, width: bracketLength, color: color)), Positioned(bottom: 10, left: 10, child: Container(height: bracketLength, width: thickness, color: color)),
         Positioned(bottom: 10, right: 10, child: Container(height: thickness, width: bracketLength, color: color)), Positioned(bottom: 10, right: 10, child: Container(height: bracketLength, width: thickness, color: color)),
      ]));
  }
}