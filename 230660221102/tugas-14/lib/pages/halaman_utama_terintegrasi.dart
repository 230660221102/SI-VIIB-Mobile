import 'package:flutter/material.dart';
import '../models/catatan_kehadiran.dart';

class HalamanUtamaTerintegrasi extends StatefulWidget {
  const HalamanUtamaTerintegrasi({super.key});

  @override
  State<HalamanUtamaTerintegrasi> createState() =>
      _HalamanUtamaTerintegrasiState();
}

class _HalamanUtamaTerintegrasiState extends State<HalamanUtamaTerintegrasi> {
  final _formKey = GlobalKey<FormState>();
  final _namaController = TextEditingController();
  final _lokasiController = TextEditingController();
  final _tanggalController = TextEditingController(text: '2026-12-04');
  final _jamController = TextEditingController(text: '07:55');
  final _catatanController = TextEditingController();

  List<CatatanKehadiran> _daftar = [];
  StatusKehadiran _statusForm = StatusKehadiran.hadir;
  StatusKehadiran? _filterStatus;
  String? _idTerpilih;

  bool _sedangMemuat = true;
  bool _sedangMenyimpan = false;
  String? _pesanError;

  @override
  void initState() {
    super.initState();
    _muatDataAwal();
  }

  @override
  void dispose() {
    _namaController.dispose();
    _lokasiController.dispose();
    _tanggalController.dispose();
    _jamController.dispose();
    _catatanController.dispose();
    super.dispose();
  }

  Future<void> _muatDataAwal({bool simulasiGagal = false}) async {
    setState(() {
      _sedangMemuat = true;
      _pesanError = null;
    });

    await Future<void>.delayed(const Duration(milliseconds: 250));
    if (!mounted) return;

    if (simulasiGagal) {
      setState(() {
        _sedangMemuat = false;
        _pesanError = 'Gagal memuat data kehadiran. Periksa koneksi lalu coba lagi.';
      });
      return;
    }

    const awal = [
      CatatanKehadiran(
        id: 'hdr-101',
        namaKaryawan: 'Jajang Komara',
        tanggal: '2026-12-04',
        lokasi: 'Kantor Pusat',
        jamMasuk: '07:52',
        status: StatusKehadiran.hadir,
        catatan: 'Check-in pagi tepat waktu.',
      ),
      CatatanKehadiran(
        id: 'hdr-102',
        namaKaryawan: 'Raka Pratama',
        tanggal: '2026-12-04',
        lokasi: 'Site Buahdua',
        jamMasuk: '08:18',
        status: StatusKehadiran.terlambat,
        catatan: 'Kendala perjalanan operasional.',
      ),
      CatatanKehadiran(
        id: 'hdr-103',
        namaKaryawan: 'Nida Fauziah',
        tanggal: '2026-12-04',
        lokasi: 'Kantor Pusat',
        jamMasuk: '-',
        status: StatusKehadiran.izin,
        catatan: 'Izin keperluan administrasi.',
      ),
    ];

    setState(() {
      _daftar = awal;
      _idTerpilih ??= awal.first.id;
      _sedangMemuat = false;
    });
  }

  List<CatatanKehadiran> get _daftarTersaring {
    if (_filterStatus == null) return _daftar;
    return _daftar.where((item) => item.status == _filterStatus).toList();
  }

  CatatanKehadiran? get _itemTerpilih {
    if (_idTerpilih == null) return null;
    for (final item in _daftar) {
      if (item.id == _idTerpilih) return item;
    }
    return null;
  }

  Future<void> _simpanItemBaru() async {
    if (_sedangMenyimpan) return;
    if (!(_formKey.currentState?.validate() ?? false)) return;

    setState(() => _sedangMenyimpan = true);
    await Future<void>.delayed(const Duration(milliseconds: 200));
    if (!mounted) return;

    final baru = CatatanKehadiran(
      id: 'hdr-${DateTime.now().millisecondsSinceEpoch}',
      namaKaryawan: _namaController.text.trim(),
      tanggal: _tanggalController.text.trim(),
      lokasi: _lokasiController.text.trim(),
      jamMasuk: _jamController.text.trim(),
      status: _statusForm,
      catatan: _catatanController.text.trim().isEmpty
          ? 'Tercatat melalui form terintegrasi.'
          : _catatanController.text.trim(),
    );

    setState(() {
      _daftar.insert(0, baru);
      _idTerpilih = baru.id;
      _sedangMenyimpan = false;
    });

    _namaController.clear();
    _lokasiController.clear();
    _catatanController.clear();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Kehadiran ${baru.namaKaryawan} ditambahkan.')),
    );
  }

  void _ubahStatusBerdasarkanId(String id, StatusKehadiran statusBaru) {
    setState(() {
      _daftar = _daftar
          .map((item) => item.id == id ? item.salinDenganStatus(statusBaru) : item)
          .toList();
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Status diperbarui menjadi ${statusBaru.label}.')),
    );
  }

  void _bukaDetail(CatatanKehadiran item, bool duaKolom) {
    setState(() => _idTerpilih = item.id);
    if (duaKolom) return;

    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => _HalamanDetailKehadiran(
          itemId: item.id,
          ambilDataTerbaru: () => _daftar.firstWhere(
            (d) => d.id == item.id,
            orElse: () => item,
          ),
          onUbahStatus: (statusBaru) =>
              _ubahStatusBerdasarkanId(item.id, statusBaru),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Mantra Attendance — Candidate Release'),
        actions: [
          IconButton(
            tooltip: 'Simulasi gagal muat',
            onPressed: _sedangMemuat ? null : () => _muatDataAwal(simulasiGagal: true),
            icon: const Icon(Icons.wifi_off),
          ),
          IconButton(
            tooltip: 'Muat ulang data',
            onPressed: _sedangMemuat ? null : () => _muatDataAwal(),
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final duaKolom = constraints.maxWidth >= 720;
          final kolomKiri = _bangunKolomUtama(scheme, textTheme, duaKolom);

          if (!duaKolom) {
            return kolomKiri;
          }

          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(flex: 3, child: kolomKiri),
              const VerticalDivider(width: 1),
              Expanded(
                flex: 2,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: _bangunPanelDetail(scheme, textTheme, _itemTerpilih),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _bangunKolomUtama(
    ColorScheme scheme,
    TextTheme textTheme,
    bool duaKolom,
  ) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(
          'Integrasi Kehadiran Karyawan',
          style: textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 4),
        Text(
          'Total data: ${_daftar.length} • Ditampilkan: ${_daftarTersaring.length}',
          style: textTheme.bodyMedium?.copyWith(color: scheme.onSurfaceVariant),
        ),
        const SizedBox(height: 12),

        // Filter status
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            ChoiceChip(
              label: const Text('Semua'),
              selected: _filterStatus == null,
              onSelected: (_) => setState(() => _filterStatus = null),
            ),
            ...StatusKehadiran.values.map(
              (s) => ChoiceChip(
                label: Text(s.label),
                selected: _filterStatus == s,
                onSelected: (_) => setState(() => _filterStatus = s),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),

        // Form tambah data
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Catat Kehadiran Baru', style: textTheme.titleMedium),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _namaController,
                    decoration: const InputDecoration(
                      labelText: 'Nama Karyawan',
                      border: OutlineInputBorder(),
                    ),
                    validator: (v) =>
                        (v == null || v.trim().isEmpty) ? 'Nama wajib diisi' : null,
                  ),
                  const SizedBox(height: 10),
                  TextFormField(
                    controller: _lokasiController,
                    decoration: const InputDecoration(
                      labelText: 'Lokasi Kerja',
                      border: OutlineInputBorder(),
                    ),
                    validator: (v) => (v == null || v.trim().isEmpty)
                        ? 'Lokasi wajib diisi'
                        : null,
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: TextFormField(
                          controller: _tanggalController,
                          decoration: const InputDecoration(
                            labelText: 'Tanggal',
                            border: OutlineInputBorder(),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: TextFormField(
                          controller: _jamController,
                          decoration: const InputDecoration(
                            labelText: 'Jam Masuk',
                            border: OutlineInputBorder(),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  DropdownButtonFormField<StatusKehadiran>(
                    value: _statusForm,
                    decoration: const InputDecoration(
                      labelText: 'Status',
                      border: OutlineInputBorder(),
                    ),
                    items: StatusKehadiran.values
                        .map(
                          (s) => DropdownMenuItem(value: s, child: Text(s.label)),
                        )
                        .toList(),
                    onChanged: _sedangMenyimpan
                        ? null
                        : (v) {
                            if (v != null) setState(() => _statusForm = v);
                          },
                  ),
                  const SizedBox(height: 10),
                  TextFormField(
                    controller: _catatanController,
                    decoration: const InputDecoration(
                      labelText: 'Catatan (Opsional)',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 14),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton.icon(
                      style: FilledButton.styleFrom(
                        minimumSize: const Size.fromHeight(48),
                      ),
                      onPressed: _sedangMenyimpan ? null : _simpanItemBaru,
                      icon: const Icon(Icons.check_circle_outline),
                      label: Text(
                        _sedangMenyimpan ? 'Menyimpan...' : 'Simpan Kehadiran',
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(height: 16),

        // Keadaan Memuat, Gagal, Kosong, dan Berhasil
        if (_sedangMemuat)
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 32),
            child: Center(child: CircularProgressIndicator()),
          )
        else if (_pesanError != null)
          Card(
            color: scheme.errorContainer,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  Text(
                    _pesanError!,
                    style: TextStyle(color: scheme.onErrorContainer),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 12),
                  FilledButton(
                    style: FilledButton.styleFrom(minimumSize: const Size(120, 48)),
                    onPressed: () => _muatDataAwal(),
                    child: const Text('Coba Lagi'),
                  ),
                ],
              ),
            ),
          )
        else if (_daftarTersaring.isEmpty)
          Card(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  const Text('Tidak ada data kehadiran untuk filter ini.'),
                  const SizedBox(height: 12),
                  OutlinedButton(
                    style: OutlinedButton.styleFrom(minimumSize: const Size(120, 48)),
                    onPressed: () => setState(() => _filterStatus = null),
                    child: const Text('Reset Filter'),
                  ),
                ],
              ),
            ),
          )
        else
          ..._daftarTersaring.map(
            (item) => Card(
              margin: const EdgeInsets.only(bottom: 10),
              child: ListTile(
                minVerticalPadding: 12,
                selected: duaKolom && item.id == _idTerpilih,
                title: Text(
                  '${item.namaKaryawan} • ${item.status.label}',
                  style: textTheme.titleMedium,
                ),
                subtitle: Text(
                  '${item.tanggal} (${item.jamMasuk}) — ${item.lokasi}',
                  style: textTheme.bodyMedium?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => _bukaDetail(item, duaKolom),
              ),
            ),
          ),
      ],
    );
  }

  Widget _bangunPanelDetail(
    ColorScheme scheme,
    TextTheme textTheme,
    CatatanKehadiran? item,
  ) {
    if (item == null) {
      return const Card(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Center(child: Text('Pilih item kehadiran untuk melihat detail.')),
        ),
      );
    }

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Detail Kehadiran', style: textTheme.titleLarge),
            const SizedBox(height: 8),
            Text('ID: ${item.id}', style: textTheme.bodySmall),
            const Divider(height: 20),
            Text('Karyawan: ${item.namaKaryawan}', style: textTheme.titleMedium),
            const SizedBox(height: 6),
            Text('Lokasi: ${item.lokasi}'),
            const SizedBox(height: 6),
            Text('Tanggal & Jam: ${item.tanggal} (${item.jamMasuk})'),
            const SizedBox(height: 6),
            Text('Status Saat Ini: ${item.status.label}'),
            const SizedBox(height: 6),
            Text('Catatan: ${item.catatan}'),
            const SizedBox(height: 16),
            Text('Ubah Status:', style: textTheme.titleSmall),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: StatusKehadiran.values
                  .map(
                    (s) => OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        minimumSize: const Size(96, 48),
                      ),
                      onPressed: () => _ubahStatusBerdasarkanId(item.id, s),
                      child: Text(s.label),
                    ),
                  )
                  .toList(),
            ),
          ],
        ),
      ),
    );
  }
}

class _HalamanDetailKehadiran extends StatefulWidget {
  const _HalamanDetailKehadiran({
    required this.itemId,
    required this.ambilDataTerbaru,
    required this.onUbahStatus,
  });

  final String itemId;
  final CatatanKehadiran Function() ambilDataTerbaru;
  final void Function(StatusKehadiran statusBaru) onUbahStatus;

  @override
  State<_HalamanDetailKehadiran> createState() => _HalamanDetailKehadiranState();
}

class _HalamanDetailKehadiranState extends State<_HalamanDetailKehadiran> {
  @override
  Widget build(BuildContext context) {
    final item = widget.ambilDataTerbaru();
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: Text('Detail (${widget.itemId})')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(item.namaKaryawan, style: textTheme.headlineSmall),
                const SizedBox(height: 8),
                Text('ID Record: ${item.id}'),
                Text('Lokasi: ${item.lokasi}'),
                Text('Tanggal: ${item.tanggal} • Jam: ${item.jamMasuk}'),
                Text(
                  'Status: ${item.status.label}',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: scheme.primary,
                  ),
                ),
                const SizedBox(height: 8),
                Text('Catatan: ${item.catatan}'),
                const SizedBox(height: 16),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: StatusKehadiran.values
                      .map(
                        (s) => FilledButton(
                          style: FilledButton.styleFrom(
                            minimumSize: const Size(100, 48),
                          ),
                          onPressed: () {
                            widget.onUbahStatus(s);
                            setState(() {});
                          },
                          child: Text(s.label),
                        ),
                      )
                      .toList(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}