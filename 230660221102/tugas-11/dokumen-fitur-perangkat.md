# Dokumen Analisis Kebutuhan Fitur Perangkat — Mantra Attendance

## Identitas
- **Nama:** Jajang Komara
- **NIM:** 230660221102
- **Kelas:** SI-VIIB
- **Mata Kuliah:** Pemrograman Aplikasi Bergerak
- **Nama Project:** Mantra Attendance

## 1. Fitur Perangkat yang Dipilih
Pemilihan dan pengambilan foto bukti kehadiran menggunakan package `image_picker` (`ImageSource.gallery` dan `ImageSource.camera`).

## 2. Analisis Kebutuhan Fitur
- **Aktor yang menggunakan fitur:** Karyawan / pengguna aplikasi **Mantra Attendance** saat melampirkan bukti pendukung kehadiran.
- **Tujuan fitur pada proses bisnis:** Menyediakan bukti visual pendukung pencatatan kehadiran (misalnya saat bekerja di lokasi/lapangan atau verifikasi tambahan) sebelum data diproses pada alur kehadiran.
- **Data keluaran fitur:** Objek `XFile` (beserta metadata nama file `name`, `path`, dan ukuran byte) yang dipakai untuk menampilkan preview lampiran dan informasi berkas pada halaman.
- **Permission yang diperlukan:** Izin akses galeri/media atau kamera sesuai platform target (`flutter run -d chrome` atau perangkat mobile).
- **Target platform yang digunakan:** Flutter Web (`flutter run -d chrome`) sebagai target verifikasi utama.
- **Konsekuensi ketika permission ditolak atau pengguna membatalkan aksi:**
  - Jika pengguna **membatalkan** (`XFile? == null`), lampiran/state sebelumnya tetap dipertahankan dan tidak ditampilkan sebagai error.
  - Jika **permission ditolak**, aplikasi menampilkan informasi alasan izin dan menyediakan tombol **Coba Lagi** setelah izin diperbaiki.

## 3. Siklus State & Lifecycle Fitur
- **Loading:** Menampilkan `CircularProgressIndicator` dan pesan proses saat fitur perangkat sedang dipanggil.
- **Berhasil:** Menyimpan `XFile` ke state, menampilkan preview gambar, nama file, dan ukuran file.
- **Dibatalkan:** Menangani `null` secara wajar tanpa memunculkan pesan error serta mempertahankan state lampiran sebelumnya.
- **Permission ditolak:** Menampilkan pesan izin ditolak secara informatif dan memberi opsi coba lagi.
- **Error:** Menangkap kesalahan package/perangkat pada service layer dan menampilkan pesan error ramah pengguna tanpa stack trace.

## 4. Batasan Pengujian
Pada target web (`flutter run -d chrome`), ketersediaan kamera bergantung pada dukungan browser dan izin situs, sedangkan `path` pada `XFile` berupa blob URL sementara selama sesi browser berlangsung.