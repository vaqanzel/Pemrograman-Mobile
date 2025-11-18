import 'dart:io';
import '../lib/image_grabber.dart';

void main() async {
  print("Selamat datang di Dart Image Grabber!");

  // Input URL halaman web dari pengguna
  stdout.write("Inputkan halaman web: ");
  String? url = stdin.readLineSync();

  // Input folder tujuan dari pengguna
  stdout.write("Masukkan folder tujuan: ");
  String? outputFolder = stdin.readLineSync();

  // Validasi input
  if (url == null || url.trim().isEmpty) {
    print("URL tidak boleh kosong!");
    return;
  }

  if (outputFolder == null || outputFolder.trim().isEmpty) {
    print("Folder tujuan tidak boleh kosong!");
    return;
  }

  // Membuat instance ImageGrabber dan menjalankan proses
  final grabber = ImageGrabber(url.trim(), outputFolder.trim());
  await grabber.run();
}