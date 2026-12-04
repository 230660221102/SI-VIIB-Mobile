/// Validator input untuk formulir kehadiran Mantra Attendance.
class ValidatorKehadiran {
  static const int maxNama = 100;
  static const int maxLokasi = 120;

  static String? nama(String? value) {
    final teks = value?.trim() ?? '';
    if (teks.isEmpty) {
      return 'Nama karyawan wajib diisi.';
    }
    if (teks.length > maxNama) {
      return 'Nama karyawan maksimal $maxNama karakter.';
    }
    return null;
  }

  static String? email(String? value) {
    final teks = value?.trim() ?? '';
    if (teks.isEmpty) {
      return 'Email wajib diisi.';
    }
    final valid = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(teks);
    if (!valid) {
      return 'Format email tidak valid.';
    }
    return null;
  }

  static String? lokasi(String? value) {
    final teks = value?.trim() ?? '';
    if (teks.isEmpty) {
      return 'Lokasi kehadiran wajib diisi.';
    }
    if (teks.length > maxLokasi) {
      return 'Lokasi kehadiran maksimal $maxLokasi karakter.';
    }
    return null;
  }
}