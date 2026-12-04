/// Aturan status proses bisnis kehadiran pada aplikasi Mantra Attendance.
enum StatusKehadiranApi {
  hadir('Hadir'),
  terlambat('Terlambat'),
  izin('Izin');

  const StatusKehadiranApi(this.label);
  final String label;

  /// Menentukan status berdasarkan field JSON atau kata kunci pada keterangan.
  static StatusKehadiranApi tentukanStatus({
    String? statusJson,
    required String keterangan,
    required int idRecord,
  }) {
    final raw = (statusJson ?? '').trim().toLowerCase();
    if (raw == 'terlambat') return StatusKehadiranApi.terlambat;
    if (raw == 'izin') return StatusKehadiranApi.izin;
    if (raw == 'hadir') return StatusKehadiranApi.hadir;

    final teks = keterangan.toLowerCase();
    if (teks.contains('terlambat') || teks.contains('telat')) {
      return StatusKehadiranApi.terlambat;
    }
    if (teks.contains('izin') || teks.contains('cuti')) {
      return StatusKehadiranApi.izin;
    }

    // Simulasi variasi status proses untuk data awal dari JSONPlaceholder
    if (idRecord % 4 == 0) return StatusKehadiranApi.terlambat;
    if (idRecord % 5 == 0) return StatusKehadiranApi.izin;
    return StatusKehadiranApi.hadir;
  }
}

/// Model kehadiran dari endpoint `/posts` (kelanjutan Tugas 9).
class DataKehadiranApi {
  final int? id;
  final int userId;
  final String lokasi;
  final String keterangan;
  final StatusKehadiranApi status;

  const DataKehadiranApi({
    this.id,
    required this.userId,
    required this.lokasi,
    required this.keterangan,
    required this.status,
  });

  factory DataKehadiranApi.fromJson(Map<String, dynamic> json) {
    final idVal = json['id'] as int? ?? 0;
    final lokasiVal = (json['title'] as String?)?.trim().isNotEmpty == true
        ? (json['title'] as String).trim()
        : 'Kantor Pusat';
    final keteranganVal = (json['body'] as String?)?.trim().isNotEmpty == true
        ? (json['body'] as String).trim()
        : 'Check-in tercatat melalui sistem.';

    return DataKehadiranApi(
      id: json['id'] as int?,
      userId: json['userId'] as int? ?? 1,
      lokasi: lokasiVal,
      keterangan: keteranganVal,
      status: StatusKehadiranApi.tentukanStatus(
        statusJson: json['status'] as String?,
        keterangan: keteranganVal,
        idRecord: idVal,
      ),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'userId': userId,
      'title': lokasi,
      'body': keterangan,
      'status': status.label,
    };
  }
}

/// ViewModel ringkas hasil penggabungan DataPengguna + DataKehadiranApi.
class KehadiranTerintegrasi {
  final int? id;
  final int userId;
  final String namaKaryawan;
  final String emailKaryawan;
  final String lokasi;
  final String keterangan;
  final StatusKehadiranApi status;

  const KehadiranTerintegrasi({
    this.id,
    required this.userId,
    required this.namaKaryawan,
    required this.emailKaryawan,
    required this.lokasi,
    required this.keterangan,
    required this.status,
  });
}