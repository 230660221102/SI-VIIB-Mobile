# Skenario Pengujian — Fitur Lampiran Foto (`Mantra Attendance`)

| Skenario | Expected result | Actual result |
|:---------|:----------------|:--------------|
| Fitur berhasil digunakan | Indikator loading muncul saat memilih gambar, lalu preview gambar, nama file, dan ukuran tampil di halaman. | *(Isi hasil uji aktual saat menjalankan aplikasi di Chrome/perangkat)* |
| Pengguna membatalkan aksi | `XFile?` bernilai `null`, tidak muncul pesan error, dan lampiran sebelumnya tetap dipertahankan. | *(Isi hasil uji aktual saat menutup dialog/membatalkan pemilihan)* |
| Permission ditolak | Aplikasi menampilkan pesan bahwa izin perangkat ditolak beserta tombol **Coba Lagi**. | *(Isi hasil uji aktual saat izin kamera/galeri ditolak)* |
| Package atau perangkat menghasilkan error | Aplikasi menangkap exception melalui `LampiranFotoService` dan menampilkan pesan error informatif tanpa stack trace. | *(Isi hasil uji aktual saat terjadi gangguan/error package)* |