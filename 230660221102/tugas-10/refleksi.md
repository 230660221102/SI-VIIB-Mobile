# Refleksi & Deklarasi Penggunaan AI — Tugas 10

## 1. Bagian Integrasi Data yang Paling Sulit
Bagian yang paling menantang adalah memastikan pemetaan identifier `userId` dari data kehadiran tetap selaras dengan `id` dari endpoint pengguna serta menyiapkan fallback nilai default di `fromJson` agar tidak terjadi error ketika ada field JSON yang bernilai null atau kosong.

## 2. Cara Menangani Response Kosong atau Error
Aplikasi membedakan kondisi data kosong dan kondisi error secara terpisah. Ketika request berhasil namun daftar hasil penyaringan atau response kosong, halaman menampilkan tampilan informatif bahwa belum ada data kehadiran. Sebaliknya, jika terjadi gangguan jaringan, timeout, atau status HTTP gagal, blok `try-catch` menangkap pengecualian dan menampilkan pesan kesalahan beserta tombol **Coba Lagi** untuk mengulang request.

## 3. Alasan Pemisahan Service dan Widget
Pemisahan antara `KehadiranIntegrasiService` dan `HalamanIntegrasiApi` membuat kode lebih terstruktur karena logika HTTP, parsing JSON, penggabungan `userId`, dan aturan status tidak bercampur di dalam method `build`. Widget cukup fokus menampilkan state antarmuka dan menerima model `KehadiranTerintegrasi` yang siap disajikan.

## Deklarasi Penggunaan AI
Deklarasi penggunaan AI: Gemini — membantu menyelaraskan pengembangan kode dari Tugas 9 ke struktur integrasi dua endpoint dengan `Future.wait` pada Tugas 10; seluruh kode, pemetaan field, pengujian di Chrome, dan dokumentasi diverifikasi oleh penulis.