# Tugas 10 — Integrasi Data dan Proses Bisnis Sistem Informasi

## Identitas
- **Nama:** Jajang Komara
- **NIM:** 230660221102
- **Kelas:** SI-VIIB
- **Mata Kuliah:** Pemrograman Aplikasi Bergerak
- **Nama Project:** Mantra Attendance

## Deskripsi
Melanjutkan integrasi REST API pada Tugas 9 (yang menampilkan data kehadiran dari satu endpoint), Tugas 10 mengembangkan **Mantra Attendance** agar menggabungkan data karyawan dan catatan kehadiran dari dua endpoint berbeda secara paralel menggunakan `Future.wait`, serta menerapkan status proses bisnis (`Hadir`, `Terlambat`, `Izin`).

## 1. Endpoint dan Metode HTTP

| Tujuan Data | Metode HTTP | Endpoint | Keterangan |
|:------------|:-----------:|:---------|:-----------|
| Data karyawan/pemohon | `GET` | `https://jsonplaceholder.typicode.com/users` | Menyediakan `id`, `name`, `email`, dan `company.bs` |
| Data catatan kehadiran | `GET` | `https://jsonplaceholder.typicode.com/posts` | Menyediakan `id`, `userId`, `title` (lokasi), dan `body` (keterangan) |

## 2. Identifier Penghubung Data
Penggabungan data dilakukan di lapisan service (`KehadiranIntegrasiService.ambilDataTerintegrasi()`) menggunakan **`userId`** pada `DataKehadiranApi` yang dicocokkan dengan **`id`** pada `DataPengguna` melalui `Map<int, DataPengguna>`.

## 3. Pemetaan Field JSON ke Model Dart

### Model `DataPengguna`
| Field Dart | Tipe Dart | Key JSON | Nilai Default Bila Null/Kosong |
|:-----------|:----------|:---------|:-------------------------------|
| `id` | `int` | `"id"` | `0` |
| `nama` | `String` | `"name"` | `"Karyawan Tidak Dikenal"` |
| `jabatan` | `String` | `"company.bs"` | `"Staf Operasional"` |
| `email` | `String` | `"email"` | `"-"` |

### Model `DataKehadiranApi`
| Field Dart | Tipe Dart | Key JSON | Nilai Default Bila Null/Kosong |
|:-----------|:----------|:---------|:-------------------------------|
| `id` | `int?` | `"id"` | `null` |
| `userId` | `int` | `"userId"` | `1` |
| `lokasi` | `String` | `"title"` | `"Kantor Pusat"` |
| `keterangan` | `String` | `"body"` | `"Check-in tercatat melalui sistem."` |
| `status` | `StatusKehadiranApi` | `"status"` / kata kunci `"body"` | `StatusKehadiranApi.hadir` (atau simulasi berbasis `id`) |

## 4. Alasan Penggunaan `Future.wait`
Permintaan ke endpoint `/users` dan `/posts` tidak saling bergantung karena keduanya dapat dipanggil langsung tanpa menunggu hasil dari request lainnya. Penggunaan `Future.wait` membuat kedua request berjalan secara asynchronous bersamaan sehingga waktu pemuatan lebih efisien sebelum proses pencocokan `userId` dijalankan.

## 5. Cara Menjalankan Aplikasi

```bash
flutter pub get
flutter analyze
flutter run -d chrome