import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../services/lampiran_foto_service.dart';

class HalamanLampiranKehadiran extends StatefulWidget {
  const HalamanLampiranKehadiran({super.key});

  @override
  State<HalamanLampiranKehadiran> createState() =>
      _HalamanLampiranKehadiranState();
}

class _HalamanLampiranKehadiranState extends State<HalamanLampiranKehadiran> {
  final LampiranFotoService _lampiranService = LampiranFotoService();

  bool _sedangMemproses = false;
  XFile? _fotoTerpilih;
  int? _ukuranByte;
  String? _pesanInfo;
  String? _pesanError;
  bool _izinDitolak = false;
  ImageSource? _sumberTerakhir;

  Future<void> _prosesPilihFoto(ImageSource sumber) async {
    if (_sedangMemproses) return;

    setState(() {
      _sedangMemproses = true;
      _pesanError = null;
      _pesanInfo = null;
      _izinDitolak = false;
      _sumberTerakhir = sumber;
    });

    final hasil = sumber == ImageSource.camera
        ? await _lampiranService.ambilDariKamera()
        : await _lampiranService.pilihDariGaleri();

    if (!mounted) return;

    switch (hasil.status) {
      case StatusHasilLampiran.berhasil:
        final file = hasil.file!;
        final bytes = await file.length();
        if (!mounted) return;
        setState(() {
          _fotoTerpilih = file;
          _ukuranByte = bytes;
          _sedangMemproses = false;
          _pesanInfo = 'Lampiran "${file.name}" berhasil dipilih.';
        });
      case StatusHasilLampiran.dibatalkan:
        // Pertahankan _fotoTerpilih sebelumnya tanpa menampilkannya sebagai error.
        setState(() {
          _sedangMemproses = false;
          _pesanInfo =
              hasil.pesan ?? 'Pemilihan foto dibatalkan; lampiran sebelumnya dipertahankan.';
        });
      case StatusHasilLampiran.permissionDitolak:
        setState(() {
          _sedangMemproses = false;
          _izinDitolak = true;
          _pesanError = hasil.pesan;
        });
      case StatusHasilLampiran.error:
        setState(() {
          _sedangMemproses = false;
          _izinDitolak = false;
          _pesanError = hasil.pesan;
        });
    }
  }

  void _hapusLampiran() {
    setState(() {
      _fotoTerpilih = null;
      _ukuranByte = null;
      _pesanError = null;
      _pesanInfo = 'Lampiran foto dihapus.';
    });
  }

  String _formatUkuran(int? bytes) {
    if (bytes == null) return '-';
    final kb = (bytes / 1024).toStringAsFixed(1);
    return '$kb KB';
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: const Text('Mantra Attendance - Lampiran Foto'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Bukti Pendukung Kehadiran',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'Pilih foto dari galeri atau ambil foto langsung untuk melengkapi catatan kehadiran.',
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: _sedangMemproses
                              ? null
                              : () => _prosesPilihFoto(ImageSource.gallery),
                          icon: const Icon(Icons.photo_library),
                          label: const Text('Pilih Galeri'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.teal,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 12),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: _sedangMemproses
                              ? null
                              : () => _prosesPilihFoto(ImageSource.camera),
                          icon: const Icon(Icons.camera_alt),
                          label: const Text('Kamera'),
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 12),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),

          // State Loading
          if (_sedangMemproses)
            const Card(
              child: Padding(
                padding: EdgeInsets.all(24),
                child: Column(
                  children: [
                    CircularProgressIndicator(color: Colors.teal),
                    SizedBox(height: 12),
                    Text('Memproses fitur perangkat...'),
                  ],
                ),
              ),
            ),

          // State Permission Ditolak / Error + Tombol Coba Lagi
          if (!_sedangMemproses && _pesanError != null)
            Card(
              color: scheme.errorContainer.withValues(alpha: 0.35),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          _izinDitolak ? Icons.lock_outline : Icons.error_outline,
                          color: scheme.error,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          _izinDitolak
                              ? 'Izin Perangkat Ditolak'
                              : 'Terjadi Kendala Perangkat',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: scheme.error,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(_pesanError!),
                    const SizedBox(height: 12),
                    ElevatedButton.icon(
                      onPressed: () => _prosesPilihFoto(
                        _sumberTerakhir ?? ImageSource.gallery,
                      ),
                      icon: const Icon(Icons.refresh),
                      label: const Text('Coba Lagi'),
                    ),
                  ],
                ),
              ),
            ),

          // Informasi netral (termasuk saat pemilihan dibatalkan)
          if (!_sedangMemproses && _pesanError == null && _pesanInfo != null)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Text(
                _pesanInfo!,
                style: TextStyle(color: Colors.grey.shade700),
              ),
            ),

          // State Berhasil: Preview Gambar (kompatibel Web & Mobile via Image.network)
          if (_fotoTerpilih != null)
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Preview Lampiran Terpilih',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        IconButton(
                          onPressed: _hapusLampiran,
                          icon: const Icon(Icons.delete_outline),
                          tooltip: 'Hapus lampiran',
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.network(
                        _fotoTerpilih!.path,
                        height: 220,
                        width: double.infinity,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => Container(
                          height: 140,
                          alignment: Alignment.center,
                          color: Colors.grey.shade200,
                          child: const Text(
                            'File terpilih siap dilampirkan.',
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text('Nama file: ${_fotoTerpilih!.name}'),
                    Text('Ukuran: ${_formatUkuran(_ukuranByte)}'),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}