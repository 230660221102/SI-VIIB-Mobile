/// Model data karyawan/pengguna dari endpoint `/users`.
class DataPengguna {
  final int id;
  final String nama;
  final String jabatan;
  final String email;

  const DataPengguna({
    required this.id,
    required this.nama,
    required this.jabatan,
    required this.email,
  });

  factory DataPengguna.fromJson(Map<String, dynamic> json) {
    final company = json['company'] as Map<String, dynamic>?;
    return DataPengguna(
      id: json['id'] as int? ?? 0,
      nama: (json['name'] as String?)?.trim().isNotEmpty == true
          ? (json['name'] as String).trim()
          : 'Karyawan Tidak Dikenal',
      jabatan: (company?['bs'] as String?)?.trim().isNotEmpty == true
          ? (company!['bs'] as String).trim()
          : 'Staf Operasional',
      email: (json['email'] as String?)?.trim().isNotEmpty == true
          ? (json['email'] as String).trim()
          : '-',
    );
  }
}