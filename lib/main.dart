import 'package:flutter/material.dart';
import 'package:intl/date_symbol_data_local.dart'; // Biar format tanggal 'id_ID' jalan
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'package:aplikasi_absensi/theme.dart';

// --- BAGIAN INI YANG HILANG DI SCREENSHOT KAMU (Pastikan Ter-copy) ---
import 'screens/splash_screen.dart';
import 'screens/login_screen.dart';

// Import Guru
import 'screens/teacher/teacher_main_screen.dart';
import 'screens/teacher/teacher_dashboard_screen.dart';
import 'screens/teacher/teacher_create_session_screen.dart'; // Ini yang bikin error merah
import 'screens/teacher/teacher_qr_generator_screen.dart';  // Ini juga
import 'screens/teacher/teacher_report_screen.dart';

// Import Siswa
import 'screens/student/student_main_screen.dart';
import 'screens/student/student_scan_qr_screen.dart';
import 'screens/student/student_history_screen.dart';
// ---------------------------------------------------------------------

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  // Siapkan format teks Indonesia (Senin, Selasa, dst)
  await initializeDateFormatting('id_ID', null); 

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'five check',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      
      

      initialRoute: '/',
      routes: {
        '/': (context) => const SplashScreen(),
        '/login': (context) => const LoginScreen(),

        // Rute Guru
        '/teacher_dashboard': (context) => const TeacherMainScreen(),
        '/teacher_create_session': (context) => const TeacherCreateSessionScreen(),
        '/teacher_qr_generator': (context) => const TeacherQrGeneratorScreen(),
        '/teacher_stats': (context) => const TeacherDashboardScreen(),
        '/teacher_report': (context) => const TeacherReportScreen(),

        // Rute Siswa
        '/student_dashboard': (context) => const StudentMainScreen(),
        '/student_scan_qr': (context) => const StudentScanQrScreen(),
        '/student_history': (context) => const StudentHistoryScreen(),
      },
    );
  }
}