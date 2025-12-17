// File: lib/dummy_data.dart

class Session {
  final String subject;
  final String time;
  final String date;
  final int totalStudents;
  int attendees;
  bool isFinished; // <--- PASTIKAN BARIS INI ADA

  Session({
    required this.subject,
    required this.time,
    required this.date,
    this.totalStudents = 45,
    this.attendees = 0,
    this.isFinished = false, // <--- DAN INI ADA
  });
}

// DATABASE SEMENTARA

// 1. Data Semua Sesi (Milik Guru/Global)
List<Session> activeSessions = [];

// 2. Data Riwayat Pribadi Siswa (TAMBAHAN BARU)
// Isinya adalah sesi-sesi yang berhasil di-scan oleh siswa
List<Session> studentHistory = [];