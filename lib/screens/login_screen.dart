import 'package:flutter/material.dart';
import '../theme.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  // State: true = Guru, false = Siswa
  bool isGuruSelected = true;

  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  // --- FUNGSI LOGIKA LOGIN (UPDATE BARU) ---
  void _handleLogin() {
    // 1. Ambil teks dari input dan buang spasi kosong (trim)
    String username = _usernameController.text.trim();
    String password = _passwordController.text.trim();

    // 2. Validasi Input Kosong
    if (username.isEmpty || password.isEmpty) {
      _showErrorSnackBar("Username dan Kata Sandi tidak boleh kosong!");
      return;
    }

    // 3. Logika Pengecekan Akun
    if (isGuruSelected) {
      // --- CEK AKUN GURU ---
      if (username == 'guru' && password == '123') {
        // Login Sukses Guru
        _showSuccessSnackBar("Selamat datang, Bapak/Ibu Guru!");
        Navigator.pushReplacementNamed(context, '/teacher_dashboard');
      } else {
        // Gagal
        _showErrorSnackBar("Login Gagal! Username atau Password Guru salah.");
      }
    } else {
      // --- CEK AKUN SISWA ---
      if (username == 'siswa' && password == '123') {
        // Login Sukses Siswa
        _showSuccessSnackBar("Selamat datang, Siswa!");
        Navigator.pushReplacementNamed(context, '/student_dashboard');
      } else {
        // Gagal
        _showErrorSnackBar("Login Gagal! Username atau Password Siswa salah.");
      }
    }
  }

  // Helper untuk menampilkan pesan Error (Merah)
  void _showErrorSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.error_outline, color: Colors.white),
            const SizedBox(width: 10),
            Expanded(child: Text(message)),
          ],
        ),
        backgroundColor: Colors.red,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  // Helper untuk menampilkan pesan Sukses (Hijau)
  void _showSuccessSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.check_circle_outline, color: Colors.white),
            const SizedBox(width: 10),
            Expanded(child: Text(message)),
          ],
        ),
        backgroundColor: Colors.green,
        duration: const Duration(seconds: 1), // Muncul sebentar saja
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          // --- Bagian Atas (Logo) ---
          SizedBox(
            height: size.height * 0.35,
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('APLIKASI', style: AppTheme.titleSmall.copyWith(fontSize: 26)),
                  const Text('ABSENSI', style: AppTheme.titleBig),
                ],
              ),
            ),
          ),

          // --- Bagian Bawah (Form) ---
          Expanded(
            child: Container(
              width: double.infinity,
              decoration: const BoxDecoration(
                color: AppTheme.backgroundGray,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(40),
                  topRight: Radius.circular(40),
                ),
              ),
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(30, 50, 30, 30),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // 1. Toggle Guru/Siswa
                    _buildRoleToggle(),
                    const SizedBox(height: 40),

                    // 2. Input Username
                    _buildCustomTextField(
                      controller: _usernameController,
                      hintText: 'Username',
                      icon: Icons.person_outline,
                      isObscure: false,
                    ),
                    const SizedBox(height: 20),

                    // 3. Input Password
                    _buildCustomTextField(
                      controller: _passwordController,
                      hintText: 'Kata sandi',
                      icon: Icons.lock_outline,
                      isObscure: true,
                    ),
                    const SizedBox(height: 50),

                    // 4. Tombol Masuk
                    ElevatedButton(
                      onPressed: _handleLogin, // Panggil fungsi logika di atas
                      child: const Text('Masuk'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // --- Widget Helper UI ---

  Widget _buildRoleToggle() {
    return Container(
      height: 55,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Row(
        children: [
          Expanded(
            child: GestureDetector(
              onTap: () => setState(() => isGuruSelected = true),
              child: Container(
                decoration: BoxDecoration(
                  color: isGuruSelected ? AppTheme.primaryBlue : Colors.transparent,
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Center(
                  child: Text(
                    'Guru',
                    style: TextStyle(
                      color: isGuruSelected ? Colors.white : AppTheme.primaryBlue,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                ),
              ),
            ),
          ),
          Expanded(
            child: GestureDetector(
              onTap: () => setState(() => isGuruSelected = false),
              child: Container(
                decoration: BoxDecoration(
                  color: !isGuruSelected ? AppTheme.primaryBlue : Colors.transparent,
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Center(
                  child: Text(
                    'Siswa',
                    style: TextStyle(
                      color: !isGuruSelected ? Colors.white : AppTheme.primaryBlue,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCustomTextField({
    required TextEditingController controller,
    required String hintText,
    required IconData icon,
    required bool isObscure,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: Colors.grey.shade400),
      ),
      child: TextField(
        controller: controller,
        obscureText: isObscure,
        decoration: InputDecoration(
          prefixIcon: Icon(icon, color: AppTheme.textGray), // Tambah Ikon biar cantik
          hintText: hintText,
          hintStyle: const TextStyle(color: AppTheme.textGray),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        ),
      ),
    );
  }
}