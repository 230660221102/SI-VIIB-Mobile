# Test Case — Tugas 13 (`Mantra Attendance`)

| ID | Skenario | Kondisi awal | Langkah | Expected result | Actual result | Status |
|:---|:---------|:-------------|:--------|:----------------|:--------------|:------:|
| TC-01 | Data kehadiran valid tersimpan | Form terbuka, daftar kosong | Isi nama, email valid, dan lokasi lalu tekan **Simpan** | Item baru muncul satu kali pada daftar kehadiran | Item muncul satu kali pada daftar kehadiran (`test/widget_test.dart` lulus) | Lulus |
| TC-02 | Field wajib kosong ditolak | Form terbuka, seluruh field kosong | Tekan **Simpan** tanpa mengisi field | Pesan validasi field wajib tampil dan data tidak masuk ke daftar | Pesan validasi nama dan lokasi tampil; daftar tetap kosong | Lulus |
| TC-03 | Format email salah ditolak | Form terbuka | Isi email tidak lengkap (`salah@`) lalu tekan **Simpan** | Pesan `"Format email tidak valid."` tampil | Pesan `"Format email tidak valid."` tampil dan data tidak tersimpan | Lulus |
| TC-04 | Batas panjang nama melebihi maksimum | Form terbuka | Isi nama lebih dari 100 karakter lalu tekan **Simpan** | Pesan batas maksimal karakter tampil | Pesan validasi maksimal 100 karakter tampil | Lulus |
| TC-05 | Kondisi daftar kosong | Halaman baru dibuka tanpa data awal | Buka halaman form kehadiran | Teks `"Belum ada data kehadiran."` tampil | Teks `"Belum ada data kehadiran."` tampil | Lulus |
| TC-06 | Klik ganda tombol Simpan saat proses | Form valid terisi | Tekan **Simpan** dua kali berturut-turut saat proses berjalan | Tombol nonaktif saat proses; hanya satu item masuk ke daftar | Tombol menampilkan `"Menyimpan..."` dan hanya satu item masuk | Lulus |
| TC-07 | Kegagalan proses/jaringan saat simpan | Form valid terisi, handler melempar error | Tekan **Simpan** saat proses gagal | Pesan error ramah pengguna tampil tanpa stack trace | Pesan `"Gagal menyimpan data kehadiran. Silakan coba lagi."` tampil | Lulus |
| TC-08 | Static analysis kode project | Source code dan test tersedia di `tugas-13/` | Jalankan `flutter analyze` | Tidak ada error baru pada analyzer | `flutter analyze` berjalan bersih tanpa error | Lulus |