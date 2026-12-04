# Tugas 11 — Integrasi Fitur Perangkat

## Identitas
- **Nama:** Jajang Komara
- **NIM:** 230660221102
- **Kelas:** SI-VIIB
- **Mata Kuliah:** Pemrograman Aplikasi Bergerak
- **Nama Project:** Mantra Attendance

## Dependency pada `pubspec.yaml`
- `flutter` (`sdk: flutter`)
- `image_picker: ^1.1.2`

## Konfigurasi Permission Platform
- **Target Verifikasi Utama:** Flutter Web (`flutter run -d chrome`) untuk pengujian antarmuka dan alur pemilihan berkas gambar.
- **Catatan Android / iOS:** Pada target Android/iOS, akses galeri dan kamera mengikuti mekanisme izin runtime/sistem operasi (`READ_MEDIA_IMAGES` / izin penyimpanan lama di Android dan `NSCameraUsageDescription` / `NSPhotoLibraryUsageDescription` pada iOS bila diuji di perangkat fisik).

## Langkah Menjalankan Aplikasi

```bash
flutter pub get
flutter analyze
flutter run -d chrome