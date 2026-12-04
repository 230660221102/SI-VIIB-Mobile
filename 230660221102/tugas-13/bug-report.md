# Bug Report — Tugas 13 (`Mantra Attendance`)

| Bagian | Isi |
|:-------|:----|
| ID bug | BUG-01 |
| Skenario reproduksi | Mengisi field nama, email valid, dan lokasi pada form lalu menekan tombol **Simpan** dua kali secara cepat saat proses asinkron sedang berlangsung |
| Expected result | Proses penyimpanan hanya dijalankan sekali dan menghasilkan satu catatan kehadiran pada daftar |
| Actual result | Sebelum perbaikan, tombol tetap merespons klik kedua sehingga berpotensi memicu pemrosesan ganda |
| Dugaan penyebab | Tombol simpan tidak memiliki status pemrosesan (`_sedangMenyimpan`) yang menonaktifkan `onPressed` selama `Future` berjalan |
| Perbaikan | Menambahkan flag state `_sedangMenyimpan` pada `_HalamanFormKehadiranState`, mengembalikan lebih awal bila `_sedangMenyimpan == true`, serta mengubah `onPressed` menjadi `null` saat proses berlangsung |
| Test regresi | TC-01, TC-02, TC-03, dan TC-06 pada `test/widget_test.dart` (`flutter test`) |