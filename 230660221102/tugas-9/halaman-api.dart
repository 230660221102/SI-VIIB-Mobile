
import 'package:flutter/material.dart';
import 'service-api.dart';

class HalamanApi extends StatefulWidget {
  const HalamanApi({super.key});

  @override
  State<HalamanApi> createState() => _HalamanApiState();
}

class _HalamanApiState extends State<HalamanApi> {
  List<DataKehadiranApi> daftarKehadiran = [];

  bool sedangMemuat = false;
  bool sedangMengirim = false;

  String? pesanError;

  final TextEditingController lokasiController =
      TextEditingController();

  final TextEditingController keteranganController =
      TextEditingController();

  @override
  void initState() {
    super.initState();

    // Mengambil data ketika halaman pertama kali dibuka.
    muatData();
  }

  @override
  void dispose() {
    lokasiController.dispose();
    keteranganController.dispose();

    super.dispose();
  }

  /// Mengambil data dari REST API.
  Future<void> muatData() async {
    setState(() {
      sedangMemuat = true;
      pesanError = null;
    });

    try {
      final hasil = await KehadiranService.ambilDaftar();

      if (!mounted) return;

      setState(() {
        daftarKehadiran = hasil;
        sedangMemuat = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        pesanError = e.toString();
        sedangMemuat = false;
      });
    }
  }

  /// Mengirim data ke REST API.
  Future<void> kirimData() async {
    final lokasi = lokasiController.text.trim();
    final keterangan = keteranganController.text.trim();

    if (lokasi.isEmpty || keterangan.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Semua kolom harus diisi.'),
        ),
      );
      return;
    }

    setState(() {
      sedangMengirim = true;
    });

    try {
      final hasil = await KehadiranService.kirimData(
        lokasi: lokasi,
        keterangan: keterangan,
      );

      if (!mounted) return;

      setState(() {
        // Menambahkan hasil POST ke tampilan lokal.
        daftarKehadiran.insert(0, hasil);
        sedangMengirim = false;
      });

      lokasiController.clear();
      keteranganController.clear();

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Data berhasil dikirim ke API.'),
          backgroundColor: Colors.green,
        ),
      );
    } catch (e) {
      if (!mounted) return;

      setState(() {
        sedangMengirim = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Gagal mengirim data: $e'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  /// Tampilan ketika data berhasil diambil.
  Widget tampilkanDaftar() {
    if (daftarKehadiran.isEmpty) {
      return const Center(
        child: Text('Belum ada data yang ditampilkan.'),
      );
    }

    return RefreshIndicator(
      onRefresh: muatData,
      child: ListView.builder(
        physics: const AlwaysScrollableScrollPhysics(),
        itemCount: daftarKehadiran.length,
        itemBuilder: (context, index) {
          final data = daftarKehadiran[index];

          return Card(
            margin: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 6,
            ),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: Colors.teal.shade100,
                child: Text(
                  data.id?.toString() ?? '-',
                  style: const TextStyle(
                    color: Colors.teal,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              title: Text(
                data.lokasi,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
              subtitle: Text(
                data.keterangan,
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
              ),
              trailing: const Icon(
                Icons.cloud_done,
                color: Colors.teal,
              ),
            ),
          );
        },
      ),
    );
  }

  /// Tampilan ketika terjadi kesalahan.
  Widget tampilkanError() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.error_outline,
              color: Colors.red,
              size: 55,
            ),
            const SizedBox(height: 12),
            const Text(
              'Gagal Memuat Data',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              pesanError ?? 'Terjadi kesalahan.',
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: muatData,
              icon: const Icon(Icons.refresh),
              label: const Text('Coba Lagi'),
            ),
          ],
        ),
      ),
    );
  }

  /// Form untuk mengirim data baru.
  Widget formKirimData() {
    return Card(
      margin: const EdgeInsets.all(16),
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Kirim Data Kehadiran',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),

            TextField(
              controller: lokasiController,
              decoration: const InputDecoration(
                labelText: 'Lokasi Kehadiran',
                hintText: 'Contoh: Kantor Pusat',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.location_on),
              ),
            ),

            const SizedBox(height: 12),

            TextField(
              controller: keteranganController,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: 'Keterangan',
                hintText: 'Masukkan keterangan kehadiran',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.description),
                alignLabelWithHint: true,
              ),
            ),

            const SizedBox(height: 16),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: sedangMengirim ? null : kirimData,
                icon: sedangMengirim
                    ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : const Icon(Icons.cloud_upload),
                label: Text(
                  sedangMengirim
                      ? 'Mengirim Data...'
                      : 'Kirim Data ke API',
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.teal,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    vertical: 14,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: const Text('Mantra Attendance - REST API'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            onPressed: sedangMemuat ? null : muatData,
            icon: const Icon(Icons.refresh),
            tooltip: 'Muat ulang data',
          ),
        ],
      ),

      body: Column(
        children: [
          // Form pengiriman data.
          formKirimData(),

          // Judul daftar data.
          const Padding(
            padding: EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 8,
            ),
            child: Row(
              children: [
                Icon(Icons.cloud_download, color: Colors.teal),
                SizedBox(width: 8),
                Text(
                  'Daftar Data dari REST API',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),

          // Bagian daftar data.
          Expanded(
            child: sedangMemuat
                ? const Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        CircularProgressIndicator(
                          color: Colors.teal,
                        ),
                        SizedBox(height: 12),
                        Text('Mengambil data dari server...'),
                      ],
                    ),
                  )
                : pesanError != null
                    ? tampilkanError()
                    : tampilkanDaftar(),
          ),
        ],
      ),
    );
  }
}
