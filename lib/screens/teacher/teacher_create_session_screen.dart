import 'package:flutter/material.dart';
import 'package:aplikasi_absensi/theme.dart';
import 'package:intl/intl.dart';
import 'package:aplikasi_absensi/dummy_data.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class TeacherCreateSessionScreen extends StatefulWidget {
  const TeacherCreateSessionScreen({super.key});

  @override
  State<TeacherCreateSessionScreen> createState() => _TeacherCreateSessionScreenState();
}

class _TeacherCreateSessionScreenState extends State<TeacherCreateSessionScreen> {
  final TextEditingController _subjectController = TextEditingController();
  DateTime _selectedDate = DateTime.now();
  TimeOfDay _selectedTime = TimeOfDay.now();
  bool _isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: AppTheme.textBlack),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text('BUAT SESI BARU', style: AppTheme.titleSmall),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(25),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Mata Kuliah", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            const SizedBox(height: 10),
            TextField(
              controller: _subjectController,
              decoration: InputDecoration(
                hintText: "Contoh: Pemrograman Mobile",
                filled: true,
                fillColor: AppTheme.backgroundGray,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
              ),
            ),
            
            const SizedBox(height: 25),

            const Text("Tanggal", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            const SizedBox(height: 10),
            GestureDetector(
              onTap: _pickDate,
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(color: AppTheme.backgroundGray, borderRadius: BorderRadius.circular(12)),
                child: Row(
                  children: [
                    const Icon(Icons.calendar_today, color: AppTheme.primaryBlue),
                    const SizedBox(width: 15),
                    // Teks Tetap Bahasa Indonesia (Aman)
                    Text(
                      DateFormat('EEEE, d MMMM yyyy', 'id_ID').format(_selectedDate), 
                      style: const TextStyle(fontSize: 16)
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 25),

            const Text("Jam Mulai", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            const SizedBox(height: 10),
            GestureDetector(
              onTap: _pickTime,
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(color: AppTheme.backgroundGray, borderRadius: BorderRadius.circular(12)),
                child: Row(
                  children: [
                    const Icon(Icons.access_time, color: AppTheme.primaryBlue),
                    const SizedBox(width: 15),
                    Text("${_selectedTime.format(context)} Wita", style: const TextStyle(fontSize: 16)),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 50),

            // --- PERBAIKAN TOMBOL (Full Width & Tinggi) ---
            SizedBox(
              width: double.infinity, // Lebar Penuh
              height: 55,             // Tinggi tombol
              child: ElevatedButton(
                onPressed: _isLoading ? null : _handleCreateSession,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.primaryBlue,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                  elevation: 2,
                ),
                child: _isLoading 
                  ? const SizedBox(
                      height: 25, width: 25, 
                      child: CircularProgressIndicator(color: Colors.white, strokeWidth: 3)
                    )
                  : const Text(
                      "BUAT QR CODE", 
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white)
                    ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _pickDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
      // Locale dihapus agar tidak crash (tetap aman)
    );
    if (picked != null && picked != _selectedDate) {
      setState(() => _selectedDate = picked);
    }
  }

  Future<void> _pickTime() async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: _selectedTime,
    );
    if (picked != null && picked != _selectedTime) {
      setState(() => _selectedTime = picked);
    }
  }

  Future<void> _handleCreateSession() async {
    if (_subjectController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Nama Mata Kuliah wajib diisi!"), backgroundColor: Colors.red));
      return;
    }

    setState(() => _isLoading = true);

    String dateString = DateFormat('dd/MM/yyyy').format(_selectedDate);
    String timeString = "${_selectedTime.format(context)}";

    try {
      // 1. Kirim ke Firebase
      await FirebaseFirestore.instance.collection('sessions').add({
        'subject': _subjectController.text,
        'date': dateString,
        'time': timeString,
        'createdAt': FieldValue.serverTimestamp(),
        'isFinished': false,
        'attendees_count': 0,
      });

      // 2. Simpan ke Dummy Lokal (Untuk QR Generator)
      activeSessions.add(Session(
        subject: _subjectController.text,
        date: dateString,
        time: timeString,
      ));

      if (!mounted) return;
      // 3. Pindah ke Halaman QR
      Navigator.pushNamed(context, '/teacher_qr_generator');

    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Gagal: $e"), backgroundColor: Colors.red));
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }
}