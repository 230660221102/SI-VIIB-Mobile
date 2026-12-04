import 'package:flutter/material.dart';
import '../validators/validator_kehadiran.dart';

class CatatanKehadiranItem {
  const CatatanKehadiranItem({
    required this.nama,
    required this.email,
    required this.lokasi,
  });

  final String nama;
  final String email;
  final String lokasi;
}

class HalamanFormKehadiran extends StatefulWidget {
  const HalamanFormKehadiran({
    super.key,
    this.initialItems = const [],
    this.simpanHandler,
  });

  final List<CatatanKehadiranItem> initialItems;
  final Future<void> Function(CatatanKehadiranItem item)? simpanHandler;

  @override
  State<HalamanFormKehadiran> createState() => _HalamanFormKehadiranState();
}

class _HalamanFormKehadiranState extends State<HalamanFormKehadiran> {
  final _formKey = GlobalKey<FormState>();
  final _namaController = TextEditingController();
  final _emailController = TextEditingController();
  final _lokasiController = TextEditingController();

  late List<CatatanKehadiranItem> _daftar;
  bool _sedangMenyimpan = false;
  String? _pesanError;

  @override
  void initState() {
    super.initState();
    _daftar = List<CatatanKehadiranItem>.from(widget.initialItems);
  }

  @override
  void dispose() {
    _namaController.dispose();
    _emailController.dispose();
    _lokasiController.dispose();
    super.dispose();
  }

  Future<void> _simpan() async {
    // Mencegah klik ganda saat request/proses sedang berjalan (perbaikan BUG-01).
    if (_sedangMenyimpan) return;

    if (!(_formKey.currentState?.validate() ?? false)) {
      return;
    }

    setState(() {
      _sedangMenyimpan = true;
      _pesanError = null;
    });

    final itemBaru = CatatanKehadiranItem(
      nama: _namaController.text.trim(),
      email: _emailController.text.trim(),
      lokasi: _lokasiController.text.trim(),
    );

    try {
      if (widget.simpanHandler != null) {
        await widget.simpanHandler!(itemBaru);
      } else {
        await Future<void>.delayed(const Duration(milliseconds: 300));
      }

      if (!mounted) return;
      setState(() {
        _daftar.insert(0, itemBaru);
        _sedangMenyimpan = false;
      });
      _namaController.clear();
      _emailController.clear();
      _lokasiController.clear();
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _sedangMenyimpan = false;
        _pesanError = 'Gagal menyimpan data kehadiran. Silakan coba lagi.';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mantra Attendance — Pengujian Form'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              key: const Key('field_nama'),
              controller: _namaController,
              decoration: const InputDecoration(
                labelText: 'Nama Karyawan',
                border: OutlineInputBorder(),
              ),
              validator: ValidatorKehadiran.nama,
            ),
            const SizedBox(height: 12),
            TextFormField(
              key: const Key('field_email'),
              controller: _emailController,
              decoration: const InputDecoration(
                labelText: 'Email Karyawan',
                border: OutlineInputBorder(),
              ),
              validator: ValidatorKehadiran.email,
            ),
            const SizedBox(height: 12),
            TextFormField(
              key: const Key('field_lokasi'),
              controller: _lokasiController,
              decoration: const InputDecoration(
                labelText: 'Lokasi Kehadiran',
                border: OutlineInputBorder(),
              ),
              validator: ValidatorKehadiran.lokasi,
            ),
            const SizedBox(height: 16),
            FilledButton(
              key: const Key('tombol_simpan'),
              onPressed: _sedangMenyimpan ? null : _simpan,
              child: Text(_sedangMenyimpan ? 'Menyimpan...' : 'Simpan'),
            ),
            if (_pesanError != null) ...[
              const SizedBox(height: 12),
              Text(
                _pesanError!,
                style: const TextStyle(color: Colors.red),
              ),
            ],
            const SizedBox(height: 20),
            const Text(
              'Daftar Kehadiran',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            if (_daftar.isEmpty)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 24),
                child: Center(child: Text('Belum ada data kehadiran.')),
              )
            else
              ..._daftar.map(
                (item) => Card(
                  child: ListTile(
                    title: Text('${item.nama} • ${item.lokasi}'),
                    subtitle: Text(item.email),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}