# Refleksi — Tugas 14

1. Risiko atau tantangan terpenting pada tahap integrasi project adalah ketidaksinkronan data dan status antarbagian antarmuka (daftar, filter, form, dan detail) serta potensi overflow tampilan saat lebar layar berubah.

2. Mitigasi yang dipilih adalah menyatukan model `CatatanKehadiran` dan `StatusKehadiran` berbasis `id`, menggunakan `LayoutBuilder` pada batas lebar `720` piksel agar tata letak menyesuaikan di layar sempit maupun lebar, menerapkan target sentuh minimal `48` piksel, serta memisahkan keadaan memuat, kosong, dan gagal.

3. Hal yang masih perlu diperbaiki adalah menghubungkan alur rilis kandidat (`1.0.0-rc.1`) ini ke penyimpanan atau backend persisten serta melengkapi verifikasi pada emulator Android setelah SDK siap di lingkungan pengembangan.

## Deklarasi Penggunaan AI

Deklarasi penggunaan AI: Gemini — membantu merancang integrasi alur, tata letak responsif `LayoutBuilder`, dan dokumen rilis Tugas 14; seluruh kode, perbaikan analyzer/test, hasil build, dan hasil pengujian diverifikasi oleh penulis.