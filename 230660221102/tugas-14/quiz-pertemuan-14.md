# Quiz Pertemuan 14 — Integrasi Project dan Penyempurnaan UI/UX

- **Nama:** Jajang Komara
- **NIM:** 230660221102
- **Kelas:** SI-VIIB
- **Mata Kuliah:** Pemrograman Aplikasi Bergerak

## Soal 1 — Integrasi Fitur
Integrasi fitur memerlukan satu model data yang dipakai bersama agar seluruh halaman membaca dan memperbarui struktur field, kunci identitas (`id`), serta tipe status yang sama tanpa konversi yang berulang[cite: 28, 29]. Jika setiap halaman memiliki model sendiri, berisiko terjadi ketidakcocokan nama field, perbedaan tipe data status (misalnya `String` di satu layar dan `enum` di layar lain), serta perubahan status di halaman detail yang tidak sinkron dengan daftar[cite: 28, 29].

## Soal 2 — Sumber Data
Satu sumber data berarti pengambilan, penyimpanan, dan pembaruan data utama dipusatkan pada satu service/repository yang konsisten, sehingga halaman tidak membaca data secara terpisah dari sumber yang saling bertentangan[cite: 28, 29]. Dalam alur Flutter, **service** mengelola data dan operasi perubahan, **state halaman** menampung kondisi tampilan aktif (daftar, filter, loading, error), dan **widget** merender UI serta meneruskan aksi pengguna[cite: 28, 29].

## Soal 3 — Tata Letak Responsif
`LayoutBuilder` lebih tepat digunakan daripada `MediaQuery.sizeOf` ketika tata letak harus menyesuaikan ruang (`BoxConstraints`) yang tersedia dari widget induknya, bukan sekadar ukuran jendela secara keseluruhan[cite: 28, 29]. Contohnya pada halaman daftar dan detail: saat lebar ruang induk `>= 720` piksel (`LayoutBuilder`), daftar dan panel detail/filter dapat disusun berdampingan (dua kolom), sedangkan pada lebar sempit `< 720` piksel disusun vertikal satu kolom[cite: 28, 29].

## Soal 4 — Keadaan Antarmuka
Keadaan memuat, keadaan kosong, dan keadaan gagal perlu dibedakan karena masing-masing memiliki arti dan tindak lanjut pengguna yang berbeda: proses sedang berjalan, data memang belum ada (HTTP sukses namun list kosong), atau terjadi gangguan/kesalahan yang membutuhkan aksi coba lagi[cite: 28, 29]. Jika ketiganya disamakan, pengguna bisa mengira aplikasi error padahal datanya memang kosong, atau mengira data kosong padahal koneksi sedang gagal[cite: 28, 29].

## Soal 5 — Aksesibilitas
1. **Target sentuh:** minimal `48 x 48` piksel agar tombol atau kontrol mudah ditekan tanpa salah klik (diterapkan lewat `minimumSize` atau ukuran tombol/ikon standar)[cite: 28, 29].
2. **Kontras teks:** minimal rasio `4.5:1` untuk teks normal (diterapkan dengan mengambil warna pasangan yang selaras dari `ColorScheme` tema, bukan warna abu pudar di atas latar terang)[cite: 28, 29].
3. **Label dan makna status:** setiap `IconButton` memiliki `tooltip` yang jelas dan status tidak hanya mengandalkan warna saja, melainkan menyertakan label teks yang terbaca[cite: 28, 29].

## Soal 6 — Candidate Release
Catatan rilis candidate release mencakup versi (`1.0.0-rc.1`), tanggal build, target platform, fitur utama, perbaikan pada versi ini, batasan pengujian, cara menjalankan, serta versi Flutter/Dart[cite: 27, 28, 29]. Penanda `rc` (*release candidate*) menunjukkan versi kandidat yang sudah dapat diuji oleh pihak lain sebelum dinyatakan final sehingga bug atau kendala tata letak/build dapat ditemukan dan diperbaiki lebih awal[cite: 27, 28, 29].