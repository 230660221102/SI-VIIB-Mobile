import 'package:flutter/material.dart';
import '../models/data_kehadiran_api.dart';
import '../services/service_integrasi_api.dart';

class HalamanIntegrasiApi extends StatefulWidget {
  const HalamanIntegrasiApi({super.key});

  @override
  State<HalamanIntegrasiApi> createState() => _HalamanIntegrasiApiState();
}

class _HalamanIntegrasiApiState extends State<HalamanIntegrasiApi> {
  List<KehadiranTerintegrasi> _semuaData = [];
  bool _sedangMemuat = true;
  String? _pesanError;
  StatusKehadiranApi? _filterStatus;

  @override
  void initState() {
    super.initState();
    _muatDataTerintegrasi();
  }

  Future<void> _muatDataTerintegrasi() async {
    setState(() {
      _sedangMemuat = true;
      _pesanError = null;
    });

    try {
      final hasil = await KehadiranIntegrasiService.ambilDataTerintegrasi();
      if (!mounted) return;
      setState(() {
        _semuaData = hasil;
        _sedangMemuat = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _pesanError = e.toString().replaceFirst('Exception: ', '');
        _sedangMemuat = false;
      });
    }
  }

  List<KehadiranTerintegrasi> get _dataTersaring {
    if (_filterStatus == null) return _semuaData;
    return _semuaData.where((item) => item.status == _filterStatus).toList();
  }

  Color _warnaStatus(StatusKehadiranApi status) {
    switch (status) {
      case StatusKehadiranApi.hadir:
        return Colors.teal.shade100;
      case StatusKehadiranApi.terlambat:
        return Colors.orange.shade100;
      case StatusKehadiranApi.izin:
        return Colors.blue.shade100;
    }
  }

  Color _warnaTeksStatus(StatusKehadiranApi status) {
    switch (status) {
      case StatusKehadiranApi.hadir:
        return Colors.teal.shade900;
      case StatusKehadiranApi.terlambat:
        return Colors.orange.shade900;
      case StatusKehadiranApi.izin:
        return Colors.blue.shade900;
    }
  }

  Widget _tampilkanError() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, color: Colors.red, size: 55),
            const SizedBox(height: 12),
            const Text(
              'Gagal Memuat Data Terintegrasi',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              _pesanError ?? 'Terjadi kesalahan.',
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: _muatDataTerintegrasi,
              icon: const Icon(Icons.refresh),
              label: const Text('Coba Lagi'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _tampilkanKosong() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.inbox_outlined, color: Colors.grey.shade600, size: 55),
            const SizedBox(height: 12),
            const Text(
              'Belum Ada Data Kehadiran',
              style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            const Text(
              'Tidak ditemukan catatan kehadiran pada filter atau server saat ini.',
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            OutlinedButton.icon(
              onPressed: () {
                if (_filterStatus != null) {
                  setState(() => _filterStatus = null);
                } else {
                  _muatDataTerintegrasi();
                }
              },
              icon: const Icon(Icons.refresh),
              label: Text(
                _filterStatus != null ? 'Tampilkan Semua' : 'Muat Ulang',
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _tampilkanDaftar() {
    final daftar = _dataTersaring;
    if (daftar.isEmpty) {
      return _tampilkanKosong();
    }

    return RefreshIndicator(
      onRefresh: _muatDataTerintegrasi,
      child: ListView.builder(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.only(bottom: 16),
        itemCount: daftar.length,
        itemBuilder: (context, index) {
          final item = daftar[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: Colors.teal.shade100,
                child: Text(
                  item.id?.toString() ?? '-',
                  style: const TextStyle(
                    color: Colors.teal,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              title: Text(
                '${item.namaKaryawan} • ${item.lokasi}',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(
                '${item.emailKaryawan}\n${item.keterangan}',
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
              ),
              isThreeLine: true,
              trailing: Chip(
                label: Text(
                  item.status.label,
                  style: TextStyle(
                    color: _warnaTeksStatus(item.status),
                    fontWeight: FontWeight.w600,
                  ),
                ),
                backgroundColor: _warnaStatus(item.status),
                side: BorderSide.none,
              ),
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: const Text('Mantra Attendance - Integrasi Data'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            onPressed: _sedangMemuat ? null : _muatDataTerintegrasi,
            icon: const Icon(Icons.refresh),
            tooltip: 'Muat ulang data',
          ),
        ],
      ),
      body: Column(
        children: [
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
            child: Row(
              children: [
                FilterChip(
                  label: const Text('Semua'),
                  selected: _filterStatus == null,
                  onSelected: (_) => setState(() => _filterStatus = null),
                ),
                const SizedBox(width: 8),
                ...StatusKehadiranApi.values.map(
                  (status) => Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: FilterChip(
                      label: Text(status.label),
                      selected: _filterStatus == status,
                      onSelected: (_) => setState(() => _filterStatus = status),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: _sedangMemuat
                ? const Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        CircularProgressIndicator(color: Colors.teal),
                        SizedBox(height: 12),
                        Text('Mengintegrasikan data karyawan & kehadiran...'),
                      ],
                    ),
                  )
                : _pesanError != null
                    ? _tampilkanError()
                    : _tampilkanDaftar(),
          ),
        ],
      ),
    );
  }
}