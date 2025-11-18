  import 'package:flutter/material.dart';
  // Hapus import dart:io dan services karena tidak lagi menutup aplikasi secara paksa
  // import 'dart:io';
  // import 'package:flutter/services.dart';
  import 'package:mydj/components/password_field.dart';
  import 'login_page.dart'; // Pastikan mengimpor halaman login

  class AkunPage extends StatefulWidget {
    const AkunPage({super.key, required this.title});

    final String title;

    @override
    State<AkunPage> createState() => _AkunPageState();
  }

  class _AkunPageState extends State<AkunPage> {
    // Controller untuk setiap field password
    final TextEditingController _currentPasswordController = TextEditingController();
    final TextEditingController _newPasswordController = TextEditingController();
    final TextEditingController _confirmPasswordController = TextEditingController();

    final _formKey = GlobalKey<FormState>();

    // Warna Pink Tua (Sama dengan tombol Login)
    final Color _buttonColor = const Color(0xFFD81B60);

    // 🔹 Fungsi menyimpan password
    void _savePassword() {
      if (_formKey.currentState!.validate()) {
        if (_newPasswordController.text != _confirmPasswordController.text) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Sandi baru dan konfirmasi tidak cocok!'),
              backgroundColor: Colors.red,
            ),
          );
          return;
        }

        // Proses penyimpanan bisa diganti sesuai kebutuhan
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Sandi berhasil diubah!'),
            backgroundColor: Colors.green,
          ),
        );

        // Kosongkan field
        _currentPasswordController.clear();
        _newPasswordController.clear();
        _confirmPasswordController.clear();
      }
    }

    // 🔹 Fungsi Log Out (Kembali ke Login)
    void _handleLogout() {
      // Navigasi ke LoginPage dan hapus semua rute sebelumnya (user tidak bisa back)
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => const LoginPage()),
            (route) => false,
      );
    }

    @override
    void dispose() {
      _currentPasswordController.dispose();
      _newPasswordController.dispose();
      _confirmPasswordController.dispose();
      super.dispose();
    }

    @override
    Widget build(BuildContext context) {
      return Scaffold(
        appBar: AppBar(
          // Mengubah warna AppBar agar sedikit bernuansa pink muda/inverse
          backgroundColor: const Color(0xFFF48FB1),
          title: Text(
            widget.title,
            style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
          iconTheme: const IconThemeData(color: Colors.white),
        ),
        body: Padding(
          padding: const EdgeInsets.all(20),
          child: SingleChildScrollView(
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Ganti Sandi',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Divider(thickness: 2),
                  const SizedBox(height: 20),

                  // Sandi saat ini
                  const Text('Sandi saat ini'),
                  const SizedBox(height: 10),
                  PasswordField(
                    controller: _currentPasswordController,
                    validator: (value) =>
                    value == null || value.isEmpty ? 'Masukkan sandi saat ini' : null,
                  ),

                  const SizedBox(height: 20),

                  // Sandi baru
                  const Text('Sandi baru'),
                  const SizedBox(height: 10),
                  PasswordField(
                    controller: _newPasswordController,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Masukkan sandi baru';
                      }
                      if (value.length < 6) {
                        return 'Sandi minimal 6 karakter';
                      }
                      return null;
                    },
                  ),

                  const SizedBox(height: 20),

                  // Konfirmasi sandi baru
                  const Text('Konfirmasi Sandi Baru'),
                  const SizedBox(height: 10),
                  PasswordField(
                    controller: _confirmPasswordController,
                    validator: (value) =>
                    value == null || value.isEmpty ? 'Masukkan konfirmasi sandi baru' : null,
                  ),

                  const SizedBox(height: 30),

                  // Tombol Simpan
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      onPressed: _savePassword,
                      style: FilledButton.styleFrom(
                        backgroundColor: _buttonColor, // Warna Pink
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(50),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 15),
                      ),
                      child: const Text(
                        'Simpan',
                        style: TextStyle(fontSize: 16, color: Colors.white),
                      ),
                    ),
                  ),

                  const SizedBox(height: 40),

                  // Section Keluar
                  const Text(
                    'Keluar',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Divider(thickness: 1),
                  const SizedBox(height: 20),

                  // Tombol Logout
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      onPressed: _handleLogout, // Panggil fungsi logout
                      style: FilledButton.styleFrom(
                        backgroundColor: _buttonColor, // Warna Pink
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(50),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 15),
                      ),
                      child: const Text(
                        'Logout',
                        style: TextStyle(fontSize: 16, color: Colors.white),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    }
  }