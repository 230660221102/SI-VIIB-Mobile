# Tugas 14 — Integrasi Project dan Candidate Release

## Identitas
- **Nama:** Jajang Komara
- **NIM:** 230660221102
- **Kelas:** SI-VIIB
- **Mata Kuliah:** Pemrograman Aplikasi Bergerak
- **Nama Project:** Mantra Attendance (`1.0.0-rc.1`)

## Struktur Berkas
- `lib/main.dart` & `lib/pages/halaman_utama_terintegrasi.dart`
- `lib/models/catatan_kehadiran.dart`
- `ringkasan-integrasi.md`, `checklist-uiux.md`, `catatan-rilis.md`, `skenario-uji-penerima.md`, `refleksi.md`, dan `bukti-build/`

## Cara Menjalankan & Verifikasi

```bash
flutter pub get
flutter analyze
flutter test
flutter run -d chrome