/// Kumpulan validator input sisi client untuk aplikasi Mantra Attendance.
class ValidatorKehadiran {
  static const int maxNamaKaryawan = 100;
  static const int maxLokasi = 120;
  static const int maxKeterangan = 250;
  static const int maxUkuranFileBytes = 2 * 1024 * 1024; // 2 MB

  /// Validator 1: Field wajib dan batas panjang teks (nama karyawan).
  static String? namaKaryawan(String? value) {
    final teks = value?.trim() ?? '';
    if (teks.isEmpty) {
      return 'Nama karyawan wajib diisi.';
    }
    if (teks.length < 2) {
      return 'Nama karyawan minimal 2 karakter.';
    }
    if (teks.length > maxNamaKaryawan) {
      return 'Nama karyawan maksimal $maxNamaKaryawan karakter.';
    }
    return null;
  }

  /// Validator 2: Format email (format standar nama@domain.tld).
  static String? emailKaryawan(String? value) {
    final teks = value?.trim() ?? '';
    if (teks.isEmpty) {
      return 'Email wajib diisi.';
    }
    final polaEmail = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
    if (!polaEmail.hasMatch(teks)) {
      return 'Format email tidak valid (contoh: nama@perusahaan.com).';
    }
    return null;
  }

  /// Validator lokasi kerja / unit (wajib & batas panjang).
  static String? lokasiKehadiran(String? value) {
    final teks = value?.trim() ?? '';
    if (teks.isEmpty) {
      return 'Lokasi kehadiran wajib diisi.';
    }
    if (teks.length < 3) {
      return 'Lokasi kehadiran minimal 3 karakter.';
    }
    if (teks.length > maxLokasi) {
      return 'Lokasi kehadiran maksimal $maxLokasi karakter.';
    }
    return null;
  }

  /// Validator 3: Format tanggal YYYY-MM-DD dan rentang tahun yang masuk akal.
  static String? tanggalKehadiran(String? value) {
    final teks = value?.trim() ?? '';
    if (teks.isEmpty) {
      return 'Tanggal kehadiran wajib diisi.';
    }
    final polaTanggal = RegExp(r'^\d{4}-\d{2}-\d{2}$');
    if (!polaTanggal.hasMatch(teks)) {
      return 'Format tanggal harus YYYY-MM-DD (contoh: 2026-12-04).';
    }

    final bagian = teks.split('-');
    final tahun = int.tryParse(bagian[0]) ?? 0;
    final bulan = int.tryParse(bagian[1]) ?? 0;
    final hari = int.tryParse(bagian[2]) ?? 0;

    final tanggalValid = DateTime.tryParse(teks);
    if (tanggalValid == null ||
        tanggalValid.year != tahun ||
        tanggalValid.month != bulan ||
        tanggalValid.day != hari) {
      return 'Tanggal kalender tidak valid.';
    }
    if (tahun < 2020 || tahun > 2035) {
      return 'Tahun harus berada dalam rentang 2020 hingga 2035.';
    }
    return null;
  }

  /// Validator batas panjang keterangan opsional/pendukung.
  static String? keteranganCatatan(String? value) {
    final teks = value?.trim() ?? '';
    if (teks.isEmpty) {
      return 'Keterangan kehadiran wajib diisi.';
    }
    if (teks.length > maxKeterangan) {
      return 'Keterangan maksimal $maxKeterangan karakter.';
    }
    return null;
  }

  /// Validasi ukuran berkas lampiran foto (mengembalikan pesan error jika > 2 MB).
  static String? cekUkuranLampiran(int ukuranBytes) {
    if (ukuranBytes <= 0) {
      return 'Berkas lampiran kosong atau tidak terbaca.';
    }
    if (ukuranBytes > maxUkuranFileBytes) {
      return 'Ukuran lampiran melebihi batas maksimal 2 MB.';
    }
    return null;
  }
}