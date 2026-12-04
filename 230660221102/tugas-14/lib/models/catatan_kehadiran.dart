enum StatusKehadiran {
  hadir('Hadir'),
  terlambat('Terlambat'),
  izin('Izin');

  const StatusKehadiran(this.label);
  final String label;
}

class CatatanKehadiran {
  const CatatanKehadiran({
    required this.id,
    required this.namaKaryawan,
    required this.tanggal,
    required this.lokasi,
    required this.jamMasuk,
    required this.status,
    required this.catatan,
  });

  final String id;
  final String namaKaryawan;
  final String tanggal;
  final String lokasi;
  final String jamMasuk;
  final StatusKehadiran status;
  final String catatan;

  CatatanKehadiran salinDenganStatus(StatusKehadiran statusBaru) {
    return CatatanKehadiran(
      id: id,
      namaKaryawan: namaKaryawan,
      tanggal: tanggal,
      lokasi: lokasi,
      jamMasuk: jamMasuk,
      status: statusBaru,
      catatan: catatan,
    );
  }
}