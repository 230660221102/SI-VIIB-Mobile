# Quiz Pertemuan 11 — Fitur Perangkat Sesuai Kebutuhan

- **Nama:** Jajang Komara
- **NIM:** 230660221102
- **Kelas:** SI-VIIB
- **Mata Kuliah:** Pemrograman Aplikasi Bergerak

## Soal 1 — Pemilihan Fitur
Pemilihan fitur perangkat harus didasarkan pada kebutuhan nyata pengguna dan proses bisnis, bukan sekadar menambah fitur karena package-nya tersedia. Fitur hanya dipilih apabila memiliki aktor yang jelas, menghasilkan data keluaran yang berguna bagi alur aplikasi, serta dapat diuji dan ditangani kegagalannya.

Pada aplikasi **Mantra Attendance**, fitur pemilihan/pengambilan foto bukti kehadiran (`image_picker`) dipilih karena memberikan bukti visual pendukung saat karyawan melakukan pencatatan kehadiran atau melampirkan keterangan pendukung di lapangan.

## Soal 2 — Permission
Fitur perangkat memerlukan permission karena akses ke perangkat keras atau data sensitif (kamera, galeri, lokasi, file, notifikasi) dikontrol sistem operasi untuk melindungi privasi pengguna, keamanan data, dan stabilitas perangkat.

Kondisi permission yang harus ditangani aplikasi meliputi:
- **Permission diminta:** Menunggu keputusan dialog izin sistem operasi tanpa membekukan UI thread.
- **Permission ditolak:** Menampilkan penjelasan alasan kebutuhan izin secara ramah pengguna dan mengarahkan ke pengaturan jika izin ditolak/diblokir.
- **Permission atau fitur tidak tersedia:** Memberi tahu pengguna bahwa fitur tidak tersedia pada perangkat atau target saat ini tanpa menampilkan stack trace mentah.

## Soal 3 — Pembatalan Pemilihan
Pada `image_picker`, nilai `XFile?` yang bernilai `null` saat pengguna memilih gambar berarti aksi pemilihan **dibatalkan oleh pengguna** (misalnya menutup pemilih galeri atau batal mengambil foto), bukan otomatis berarti terjadi error pada package.

Aplikasi harus merespons `null` dengan **mempertahankan state/lampiran yang sudah ada sebelumnya** dan menampilkan informasi netral (misalnya *"Pemilihan foto dibatalkan"*), bukan menampilkannya sebagai pesan error atau menghapus lampiran lama.

## Soal 4 — Service Layer
Service layer pada fitur perangkat bertugas membungkus pemanggilan package (`ImagePicker`), menangani operasi asynchronous (`Future`), membedakan hasil valid (`XFile`), pembatalan (`null`), dan error package, serta mengembalikan hasil terstruktur kepada pemanggil tanpa menampilkan widget secara langsung.

Pemanggilan package dan penanganan permission sebaiknya tidak ditulis langsung di dalam widget agar method `build` tetap bersih, logika teknis tidak tercampur dengan tampilan, serta memudahkan perawatan dan pengujian.

## Soal 5 — State Fitur Perangkat
State minimal yang perlu ditangani saat menggunakan fitur perangkat adalah **loading**, **berhasil**, **dibatalkan**, **permission ditolak**, dan **error**.

Perbedaan perlakuan ketiganya pada antarmuka adalah:
- **Berhasil:** Menyimpan hasil (`XFile`) ke state, menampilkan preview/detail berkas, dan memungkinkan pengguna melanjutkan proses.
- **Dibatalkan:** Tidak memunculkan pesan error serta mempertahankan state/lampiran sebelumnya pada halaman.
- **Permission ditolak:** Menampilkan informasi alasan perizinan yang jelas dan menyediakan tindakan/tombol untuk mencoba kembali setelah izin diberikan.