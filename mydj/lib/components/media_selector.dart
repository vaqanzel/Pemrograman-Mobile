import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'video_preview.dart'; // <--- Pastikan file ini sudah dibuat di folder yang sama

enum MediaType {
  photo,
  video,
}

class MediaSelector extends StatefulWidget {
  final MediaType mediaType;
  final Function(File?)? onMediaChanged; // Callback untuk mengirim file ke parent

  const MediaSelector({
    super.key,
    this.mediaType = MediaType.photo,
    this.onMediaChanged,
  });

  @override
  State<MediaSelector> createState() => _MediaSelectorState();
}

class _MediaSelectorState extends State<MediaSelector> {
  String _mediaPath = '';

  // Fungsi untuk mengambil file media
  Future<XFile?> _retrieveMedia(ImageSource source) async {
    final picker = ImagePicker();
    XFile? media;

    try {
      if (widget.mediaType == MediaType.photo) {
        media = await picker.pickImage(source: source, imageQuality: 50);
      } else {
        // Batasi durasi video agar aplikasi tidak berat
        media = await picker.pickVideo(
            source: source,
            maxDuration: const Duration(minutes: 2)
        );
      }
    } catch (e) {
      debugPrint("Gagal mengambil media: $e");
    }
    return media;
  }

  // Handler saat media berhasil dipilih
  void _handleMediaSelection(XFile? media) {
    if (media != null) {
      setState(() {
        _mediaPath = media.path;
      });
      // Kirim data ke file induk (BuatJurnalPage)
      if (widget.onMediaChanged != null) {
        widget.onMediaChanged!(File(media.path));
      }
    }
  }

  void _selectFromCamera() async {
    XFile? media = await _retrieveMedia(ImageSource.camera);
    _handleMediaSelection(media);
  }

  void _selectFromGallery() async {
    XFile? media = await _retrieveMedia(ImageSource.gallery);
    _handleMediaSelection(media);
  }

  void _deleteSelected() {
    setState(() {
      _mediaPath = '';
    });
    if (widget.onMediaChanged != null) {
      widget.onMediaChanged!(null);
    }
  }

  // Widget logika tampilan: Foto vs Video
  Widget _mediaPlaceholder() {
    Icon icon;
    String caption = '';
    Widget placeholderWidget;

    if (widget.mediaType == MediaType.photo) {
      // LOGIKA FOTO
      icon = const Icon(Icons.image_not_supported, color: Colors.grey);
      caption = 'No photo';

      placeholderWidget = _mediaPath.isNotEmpty
          ? Image.file(
        File(_mediaPath),
        width: double.infinity,
        fit: BoxFit.cover,
      )
          : const SizedBox();
    } else {
      // LOGIKA VIDEO
      icon = const Icon(Icons.videocam_off, color: Colors.grey);
      caption = 'No video';

      // Memanggil widget VideoPreview dari file video_preview.dart
      placeholderWidget = _mediaPath.isNotEmpty
          ? VideoPreview(path: _mediaPath)
          : const SizedBox();
    }

    // Jika kosong, tampilkan ikon abu-abu
    if (_mediaPath.isEmpty) {
      return SizedBox(
        height: 150,
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              icon,
              const SizedBox(height: 8),
              Text(caption, style: const TextStyle(color: Colors.grey)),
            ],
          ),
        ),
      );
    } else {
      // Jika ada isi, tampilkan preview
      return Container(
        constraints: const BoxConstraints(maxHeight: 300),
        width: double.infinity,
        child: placeholderWidget,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    // Warna Pink Tua (sesuai tema aplikasi kamu)
    final Color buttonColor = const Color(0xFFD81B60);

    return Column(
      children: [
        Container(
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey.shade400),
            borderRadius: BorderRadius.circular(12),
            color: Colors.white,
          ),
          child: Column(
            children: [
              // 1. Area Preview (Foto/Video)
              _mediaPlaceholder(),

              // 2. Area Tombol (Kamera, Galeri, Hapus)
              Container(
                padding: const EdgeInsets.all(12),
                color: Colors.pink.shade50, // Background pink muda
                child: Row(
                  children: [
                    Expanded(
                      child: _buildActionButton(
                        icon: Icons.camera_alt,
                        onPressed: _selectFromCamera,
                        color: buttonColor,
                        tooltip: "Kamera",
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _buildActionButton(
                        icon: Icons.photo_library,
                        onPressed: _selectFromGallery,
                        color: buttonColor,
                        tooltip: "Galeri",
                      ),
                    ),
                    if (_mediaPath.isNotEmpty) ...[
                      const SizedBox(width: 12),
                      Expanded(
                        child: _buildActionButton(
                          icon: Icons.delete,
                          onPressed: _deleteSelected,
                          color: Colors.red.shade700,
                          tooltip: "Hapus",
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // Helper kecil untuk tombol agar kodingan rapi
  Widget _buildActionButton({
    required IconData icon,
    required VoidCallback onPressed,
    required Color color,
    required String tooltip,
  }) {
    return Material(
      color: color,
      borderRadius: BorderRadius.circular(8),
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(8),
        child: Tooltip(
          message: tooltip,
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 10),
            alignment: Alignment.center,
            child: Icon(icon, color: Colors.white, size: 20),
          ),
        ),
      ),
    );
  }
}