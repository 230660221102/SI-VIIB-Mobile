# Quiz Pertemuan 13 — Testing, Debugging, dan Perbaikan

- **Nama:** Jajang Komara
- **NIM:** 230660221102
- **Kelas:** SI-VIIB
- **Mata Kuliah:** Pemrograman Aplikasi Bergerak

## Soal 1 — Test Case
Komponen utama test case meliputi **ID**, **skenario**, **kondisi awal**, **langkah pengujian**, **input**, **expected result**, **actual result**, dan **status** (`Lulus`/`Gagal`)[cite: 24, 25]. **Expected result** adalah hasil keluaran atau perilaku sistem yang diharapkan berdasarkan spesifikasi sebelum pengujian dijalankan, sedangkan **actual result** adalah perilaku atau hasil nyata yang benar-benar terjadi saat test dieksekusi.

## Soal 2 — Jenis Testing
- **Static analysis:** memeriksa sintaks, tipe data, dan aturan lint tanpa menjalankan aplikasi (misalnya `flutter analyze`).
- **Unit test:** menguji fungsi, validator, atau class kecil secara terisolasi dari dependensi UI atau jaringan[cite: 25].
- **Widget test:** menguji tampilan, state, dan interaksi widget menggunakan `flutter_test` dalam lingkungan uji tanpa perangkat fisik[cite: 25].
- **Integration test:** menguji alur menyeluruh beberapa komponen atau halaman pada target aplikasi[cite: 25].
- **Manual functional test:** menguji skenario pengguna secara langsung pada target web/perangkat, terutama untuk fitur perangkat atau permission[cite: 25].

## Soal 3 — Widget Test
- **`pumpWidget()`:** memasang widget root atau widget yang diuji ke dalam lingkungan widget test[cite: 25].
- **`find`:** mencari widget pada tree berdasarkan teks, key, atau tipe (seperti `find.text(...)` atau `find.byType(...)`)[cite: 25].
- **`tap()`:** menyimulasikan ketukan/klik pengguna pada widget yang ditemukan[cite: 25].
- **`pump()`:** memicu pembangunan ulang frame/widget setelah perubahan state atau interaksi[cite: 25].
- **`expect()`:** memverifikasi apakah hasil aktual sesuai dengan matcher/ekspektasi yang ditetapkan[cite: 25].

## Soal 4 — Debugging
1. Reproduksi bug dengan langkah yang jelas (menekan tombol simpan dua kali dengan cepat) dan catat input serta actual result (muncul dua entri identik)[cite: 25].
2. Periksa pesan analyzer/log dan telusuri method handler tombol simpan beserta flag state proses yang aktif[cite: 25].
3. Susun hipotesis penyebab (tombol tetap aktif/`onPressed` tidak `null` selama proses penyimpanan berlangsung)[cite: 25].
4. Lakukan perbaikan terfokus pada sumber masalah (tambahkan flag `_sedangMenyimpan` dan nonaktifkan tombol saat proses berjalan)[cite: 25].
5. Jalankan ulang test pada skenario tersebut serta test terkait untuk memastikan bug teratasi dan tidak menimbulkan regresi[cite: 25].

## Soal 5 — Regresi
Test yang sudah lulus perlu dijalankan kembali setelah bug diperbaiki untuk memastikan perbaikan tersebut tidak merusak perilaku lain yang sebelumnya sudah bekerja dengan benar (*regression*)[cite: 25]. Misalnya, saat memperbaiki tombol simpan pada form kehadiran agar tidak mengirim data ganda, test untuk validasi field wajib kosong dan pengiriman data valid tetap dijalankan agar alur form tetap utuh[cite: 25].

## Soal 6 — Integritas Testing
Menghapus assertion atau mengubah expected result agar test lulus merupakan praktik yang salah karena menyembunyikan bug asli di bawah ekspektasi yang dipaksakan, sehingga pengujian kehilangan fungsinya sebagai alat verifikasi kualitas[cite: 25]. Jika ekspektasi diubah tanpa alasan kebutuhan yang sah, aplikasi bisa lolos test namun tetap gagal atau merugikan pengguna saat dijalankan pada skenario nyata[cite: 25].