# Checklist UI/UX — Tugas 14 (`Mantra Attendance`)

| No. | Pemeriksaan | Sebelum | Sesudah | Bukti |
|:---:|:------------|:--------|:--------|:------|
| 1 | Warna dan tipografi dari tema | Sebagian warna/gaya tersebar di widget | Menggunakan `Theme.of(context).colorScheme` dan `Theme.of(context).textTheme` | `lib/pages/halaman_utama_terintegrasi.dart` & `lib/main.dart` |
| 2 | Hierarki judul, informasi, dan aksi | Judul, status, dan form kurang terstruktur | Judul halaman, ringkasan, filter, form, dan daftar tersusun bertingkat | `lib/pages/halaman_utama_terintegrasi.dart` |
| 3 | Tata letak pada lebar 400 piksel | Risiko penuh pada satu kolom sempit | Tata letak 1 kolom (`ListView`) tanpa overflow pada lebar sempit | `LayoutBuilder` (`constraints.maxWidth < 720`) |
| 4 | Tata letak pada lebar 900 piksel | Konten melebar satu kolom | Tata letak 2 kolom (`Row` daftar + panel detail) pada lebar `>= 720` px | `LayoutBuilder` (`constraints.maxWidth >= 720`) |
| 5 | Keadaan memuat, kosong, dan gagal | Belum seluruhnya dipisahkan | Keadaan memuat, kosong (dengan reset filter), dan gagal (dengan coba lagi) dipisahkan | `_bangunKolomUtama` di `lib/pages/halaman_utama_terintegrasi.dart` |
| 6 | Target sentuh minimal 48 piksel | Beberapa tombol menggunakan tinggi bawaan | Tombol utama memakai `minimumSize` tinggi minimal `48` px | `FilledButton` / `OutlinedButton` di `lib/pages/halaman_utama_terintegrasi.dart` |
| 7 | Label ikon dan kontras teks | Beberapa ikon belum memiliki tooltip | `IconButton` dilengkapi `tooltip` dan warna teks mengacu pada `ColorScheme` | AppBar actions & `TextTheme` di `lib/pages/halaman_utama_terintegrasi.dart` |