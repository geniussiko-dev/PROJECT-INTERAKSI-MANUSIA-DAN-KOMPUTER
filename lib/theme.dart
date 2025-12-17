import 'package:flutter/material.dart';

class AppTheme {
  // Warna yang diambil dari desain
  static const Color primaryBlue = Color.fromARGB(255, 151, 153, 156); // Biru tua pada tombol/toggle aktif
  static const Color backgroundGray = Color(0xFFF2F2F2); // Abu-abu latar belakang bawah login
  static const Color textBlack = Color(0xFF000000); // Warna teks judul
  static const Color textGray = Color(0xFF8E8E93);  // Warna teks subtitle/hint

  static ThemeData lightTheme = ThemeData(
    primaryColor: primaryBlue,
    scaffoldBackgroundColor: Colors.white,
    fontFamily: 'Poppins', // Saya asumsikan pakai Poppins, jika tidak ada bisa dihapus
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: primaryBlue,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(30),
        ),
        padding: const EdgeInsets.symmetric(vertical: 16),
        textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
      ),
    ),
  );

  // Gaya Teks Judul Besar
  static const TextStyle titleBig = TextStyle(
    fontSize: 32,
    fontWeight: FontWeight.w900,
    color: textBlack,
    height: 1.0, // Merapatkan jarak antar baris APLIKASI dan ABSENSI
  );

  // Gaya Teks Judul Kecil
  static const TextStyle titleSmall = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.w500,
    color: textBlack,
    letterSpacing: 1.2,
  );
}