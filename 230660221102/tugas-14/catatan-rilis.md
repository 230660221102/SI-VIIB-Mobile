# Catatan Rilis — Candidate Release (`Mantra Attendance`)

| Bagian | Isi |
|:-------|:----|
| Versi | `1.0.0-rc.1` |
| Tanggal build | 4 Desember 2026 |
| Target | Web (`flutter run -d chrome` / `flutter build web --release`) dan emulator Android (sesuai kesiapan SDK lokal) |
| Fitur utama | Daftar kehadiran, filter berdasarkan status, form tambah kehadiran, dan detail/ubah status berbasis `id` |
| Perbaikan pada versi ini | Penyatuan model `CatatanKehadiran`, tata letak responsif 1/2 kolom via `LayoutBuilder`, pemisahan state kosong vs gagal, dan target sentuh `>= 48` px |
| Batasan pengujian | Verifikasi dijalankan pada target web/lokal; pengujian emulator Android dan `flutter build apk --release` hanya dicatat jika Android SDK/emulator aktif di mesin |
| Cara menjalankan | `flutter pub get`, `flutter analyze`, lalu `flutter run -d chrome` |
| Versi Flutter dan Dart | Sesuai hasil `flutter --version` pada lingkungan pengembangan lokal |