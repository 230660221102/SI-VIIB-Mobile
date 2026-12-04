# Security Checklist — Tugas 12 (`Mantra Attendance`)

| No. | Risiko atau pemeriksaan | Status | Bukti |
|:---:|:------------------------|:------:|:------|
| 1 | Input wajib divalidasi | Selesai | `lib/validators/validator_kehadiran.dart` & `lib/pages/halaman_form_aman.dart` |
| 2 | Format input diperiksa | Selesai | Validator `emailKaryawan` dan `tanggalKehadiran` pada `lib/validators/validator_kehadiran.dart` |
| 3 | HTTPS digunakan untuk data sensitif | Sebagian | Endpoint simulasi menggunakan skema `https://jsonplaceholder.typicode.com`; backend autentikasi produksi belum terpasang |
| 4 | Token tidak ditulis pada source code | Selesai | Pemeriksaan seluruh berkas di `tugas-12/lib/` memastikan tidak ada hardcoded token/secret |
| 5 | Token tidak dicetak pada log | Selesai | Tidak ada `print()` atau logging token/kredensial di `lib/pages/halaman_form_aman.dart` |
| 6 | Token dihapus saat logout | Belum | Alur login/logout dan `flutter_secure_storage` belum diimplementasikan pada tahap simulasi |
| 7 | Permission sesuai fitur | Selesai | `image_picker` dipanggil hanya saat tombol lampiran foto ditekan (`_pilihLampiranFoto`) |
| 8 | Permission ditolak ditangani | Selesai | Blok `on PlatformException` pada `lib/pages/halaman_form_aman.dart` menampilkan pesan ramah pengguna |
| 9 | Pesan error tidak membocorkan data | Selesai | Pesan error pada `lib/pages/halaman_form_aman.dart` hanya menampilkan informasi umum tanpa stack trace/secret |
| 10 | Dependency dan batasan didokumentasikan | Selesai | `pubspec.yaml`, `README.md`, `validasi-input.md`, dan `refleksi.md` |