# Skenario Uji Penerima — `1.0.0-rc.1`

| Langkah | Tindakan | Hasil yang diharapkan | Hasil aktual | Status |
|:--------|:---------|:----------------------|:-------------|:------:|
| 1 | Buka aplikasi | Halaman **Mantra Attendance — Candidate Release** tampil tanpa error | *(Isi hasil uji aktual)* | Menunggu Uji |
| 2 | Periksa daftar dan filter status | Daftar awal tampil dan chip filter (`Semua`, `Hadir`, `Terlambat`, `Izin`) menyaring item sesuai status | *(Isi hasil uji aktual)* | Menunggu Uji |
| 3 | Tambah data kehadiran baru melalui form | Setelah diisi dan ditekan **Simpan Kehadiran**, item baru muncul di daftar dan detail ikut terbarui | *(Isi hasil uji aktual)* | Menunggu Uji |
| 4 | Buka detail dan ubah status berdasarkan `id` | Detail menampilkan `id` dan data yang sama; mengubah status memperbarui label status pada daftar | *(Isi hasil uji aktual)* | Menunggu Uji |
| 5 | Uji keadaan kosong dan gagal | Filter tanpa hasil menampilkan pesan kosong + **Reset Filter**; simulasi gagal menampilkan pesan error + **Coba Lagi** | *(Isi hasil uji aktual)* | Menunggu Uji |
| 6 | Ubah lebar jendela (`~400 px` dan `>= 900 px`) | Tata letak menyesuaikan dari 1 kolom ke 2 kolom tanpa `RenderFlex overflow` | *(Isi hasil uji aktual)* | Menunggu Uji |