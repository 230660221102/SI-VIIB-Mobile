# Refleksi — Tugas 12

1. Risiko keamanan paling penting pada project adalah pengiriman data kehadiran yang tidak tervalidasi serta potensi kebocoran kredensial atau token apabila komunikasi dan autentikasi backend belum terlindungi secara menyeluruh.
2. Mitigasi yang dipilih adalah menerapkan validasi input sisi client melalui `Form` dan `ValidatorKehadiran`, membatasi ukuran berkas lampiran maksimal 2 MB, meminta izin `image_picker` hanya saat fitur digunakan, serta menampilkan pesan kendala yang aman tanpa membocorkan detail teknis internal.
3. Hal yang masih perlu diperbaiki adalah melengkapi validasi otoritatif di sisi server serta mengimplementasikan mekanisme penyimpanan token yang aman (`flutter_secure_storage`) beserta penghapusan token saat pengguna melakukan logout.

## Deklarasi Penggunaan AI

Deklarasi penggunaan AI: Gemini — membantu merancang struktur `ValidatorKehadiran`, menyusun tabel security checklist dan validasi input, serta merumuskan refleksi Tugas 12; seluruh kode, pengujian validasi di browser, dan verifikasi pemeriksaan dilakukan oleh penulis.