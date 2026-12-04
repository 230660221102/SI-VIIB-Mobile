import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import '../validators/validator_kehadiran.dart';

class HalamanFormAman extends StatefulWidget {
  const HalamanFormAman({super.key});

  @override
  State<HalamanFormAman> createState() => _HalamanFormAmanState();
}

class _HalamanFormAmanState extends State<HalamanFormAman> {
  final _formKey = GlobalKey<FormState>();
  final _namaController = TextEditingController();
  final _emailController = TextEditingController();
  final _lokasiController = TextEditingController();
  final _tanggalController = TextEditingController(text: '2026-12-04');
  final _keteranganController = TextEditingController();

  final ImagePicker _picker = ImagePicker();
  XFile? _lampiranFoto;
  String? _infoLampiran;
  String? _pesanKendala;
  bool _sedangMemproses = false;

  @override
  void dispose() {
    _namaController.dispose();
    _emailController.dispose();
    _lokasiController.dispose();
    _tanggalController.dispose();
    _keteranganController.dispose();
    super.dispose();
  }

  Future<void> _pilihLampiranFoto() async {
    if (_sedangMemproses) return;

    setState(() {
      _sedangMemproses = true;
      _pesanKendala = null;
    });

    try {
      final XFile? file = await _picker.pickImage(
        source: ImageSource.gallery,
        maxWidth: 1600,
        imageQuality: 85,
      );

      if (!mounted) return;

      // Pembatalan pengguna (null) bukan error; pertahankan state sebelumnya.
      if (file == null) {
        setState(() {
          _sedangMemproses = false;
          _infoLampiran =
              'Pemilihan lampiran dibatalkan; status lampiran sebelumnya dipertahankan.';
        });
        return;
      }

      final ukuran = await file.length();
      final errorUkuran = ValidatorKehadiran.cekUkuranLampiran(ukuran);
      if (!mounted) return;

      if (errorUkuran != null) {
        setState(() {
          _sedangMemproses = false;
          _pesanKendala = errorUkuran;
        });
        return;
      }

      setState(() {
        _lampiranFoto = file;
        _sedangMemproses = false;
        _infoLampiran =
            'Lampiran "${file.name}" (${(ukuran / 1024).toStringAsFixed(1)} KB) siap dilampirkan.';
      });
    } on PlatformException {
      if (!mounted) return;
      setState(() {
        _sedangMemproses = false;
        _pesanKendala =
            'Akses galeri ditolak atau tidak tersedia pada perangkat saat ini.';
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _sedangMemproses = false;
        _pesanKendala =
            'Tidak dapat memuat berkas lampiran. Silakan coba kembali.';
      });
    }
  }

  void _kirimPengajuanAman() {
    final valid = _formKey.currentState?.validate() ?? false;
    if (!valid) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Periksa kembali isian formulir sebelum mengirim.'),
        ),
      );
      return;
    }

    final namaAman = _namaController.text.trim();
    final lokasiAman = _lokasiController.text.trim();
    final tanggalAman = _tanggalController.text.trim();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Data kehadiran $namaAman ($tanggalAman — $lokasiAman) lolos validasi client.',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Mantra Attendance — Validasi & Keamanan'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              controller: _namaController,
              decoration: const InputDecoration(
                labelText: 'Nama Karyawan',
                border: OutlineInputBorder(),
              ),
              validator: ValidatorKehadiran.namaKaryawan,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _emailController,
              keyboardType: TextInputType.emailAddress,
              decoration: const InputDecoration(
                labelText: 'Email Kantor',
                hintText: 'nama@perusahaan.com',
                border: OutlineInputBorder(),
              ),
              validator: ValidatorKehadiran.emailKaryawan,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _tanggalController,
              decoration: const InputDecoration(
                labelText: 'Tanggal Kehadiran (YYYY-MM-DD)',
                border: OutlineInputBorder(),
              ),
              validator: ValidatorKehadiran.tanggalKehadiran,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _lokasiController,
              decoration: const InputDecoration(
                labelText: 'Lokasi Kerja / Unit',
                border: OutlineInputBorder(),
              ),
              validator: ValidatorKehadiran.lokasiKehadiran,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _keteranganController,
              maxLines: 2,
              decoration: const InputDecoration(
                labelText: 'Keterangan',
                border: OutlineInputBorder(),
              ),
              validator: ValidatorKehadiran.keteranganCatatan,
            ),
            const SizedBox(height: 14),
            OutlinedButton.icon(
              onPressed: _sedangMemproses ? null : _pilihLampiranFoto,
              icon: const Icon(Icons.attach_file),
              label: Text(
                _sedangMemproses
                    ? 'Memeriksa lampiran...'
                    : 'Pilih Foto Pendukung (Opsional)',
              ),
            ),
            if (_infoLampiran != null) ...[
              const SizedBox(height: 8),
              Text(
                _infoLampiran!,
                style: TextStyle(color: Colors.grey.shade700),
              ),
            ],
            if (_pesanKendala != null) ...[
              const SizedBox(height: 8),
              Text(
                _pesanKendala!,
                style: TextStyle(color: scheme.error),
              ),
            ],
            if (_lampiranFoto != null) ...[
              const SizedBox(height: 8),
              Text('Berkas terpilih: ${_lampiranFoto!.name}'),
            ],
            const SizedBox(height: 20),
            FilledButton.icon(
              onPressed: _kirimPengajuanAman,
              icon: const Icon(Icons.verified_user),
              label: const Text('Validasi & Kirim Data'),
              style: FilledButton.styleFrom(
                backgroundColor: Colors.teal,
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
            ),
          ],
        ),
      ),
    );
  }
}