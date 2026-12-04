# Quiz Pertemuan 12 — Validasi dan Keamanan Praktis

- **Nama:** Jajang Komara
- **NIM:** 230660221102
- **Kelas:** SI-VIIB
- **Mata Kuliah:** Pemrograman Aplikasi Bergerak

## Soal 1 — Validasi Client dan Server
Validasi client berjalan pada aplikasi mobile untuk memberi umpan balik langsung kepada pengguna dan mencegah request yang jelas tidak sesuai sebelum dikirim, sedangkan validasi server adalah pemeriksaan otoritatif di backend sebelum data diproses atau disimpan ke basis data. Validasi pada form Flutter tidak cukup untuk melindungi aturan bisnis karena aplikasi client berada di lingkungan pengguna yang dapat dimodifikasi atau dilewati (misalnya request dikirim langsung ke endpoint API di luar form aplikasi).

## Soal 2 — HTTPS dan Token
Mengirim token melalui `http://api.example.com` (tanpa enkripsi TLS/HTTPS) berisiko mengekspos token dalam bentuk teks yang dapat disadap atau dimodifikasi selama transmisi jaringan (*man-in-the-middle* / *eavesdropping*), sehingga pihak yang tidak berwenang dapat menyalahgunakan token tersebut. Perbaikannya adalah menggunakan endpoint `https://` dengan sertifikat TLS yang valid, tidak mengirim token lewat query string URL, serta tidak mencetak token ke log.

## Soal 3 — Secure Storage
Token sebaiknya disimpan pada penyimpanan aman platform (seperti `flutter_secure_storage`) karena mekanisme tersebut memanfaatkan fasilitas keamanan sistem operasi (seperti Keystore/Keychain), bukan menuliskannya di source code atau log yang mudah terbaca di repositori, build artifact, atau konsol debug. Saat pengguna logout, token harus dihapus dari penyimpanan aman tersebut agar sesi tidak lagi dapat digunakan pada perangkat yang sama.

## Soal 4 — Permission
Meminta permission kamera saat aplikasi pertama kali dibuka melanggar prinsip *least privilege* dan menurunkan pengalaman pengguna karena izin diminta sebelum fitur benar-benar dibutuhkan, sehingga pengguna cenderung menolaknya atau merasa curiga. Alur yang lebih tepat adalah meminta izin hanya saat pengguna menekan tombol fitur foto, menjelaskan tujuan penggunaan izin secara jelas, serta menangani kondisi jika izin ditolak atau fitur dibatalkan.

## Soal 5 — Security Checklist
1. **Input wajib dan format dasar divalidasi pada client** — Bukti: `lib/validators/validator_kehadiran.dart` dan `lib/pages/halaman_form_aman.dart`.
2. **Token tidak ditulis pada source code** — Bukti: pemeriksaan berkas sumber di folder `tugas-12/lib/` tanpa hardcoded token/secret.
3. **Token tidak dicetak pada log** — Bukti: kode pada `lib/pages/halaman_form_aman.dart` tidak mencetak token atau data sensitif ke log.
4. **Permission sesuai fitur dan penolakan ditangani** — Bukti: pemanggilan `image_picker` di `_pilihLampiranFoto` dengan penanganan `PlatformException` dan pembatalan (`null`).
5. **Pesan error tidak membocorkan data** — Bukti: pesan error di `lib/pages/halaman_form_aman.dart` menggunakan pesan ramah pengguna tanpa stack trace atau detail internal.