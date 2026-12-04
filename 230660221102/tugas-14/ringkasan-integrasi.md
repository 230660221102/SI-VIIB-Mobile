# Ringkasan Integrasi — Tugas 14 (`Mantra Attendance`)

| Bagian | Isi |
|:-------|:----|
| Nama alur | Alur Integrasi Daftar, Filter, Tambah, dan Detail Kehadiran |
| Halaman yang terlibat | `HalamanUtamaTerintegrasi` (daftar, filter, form, dan panel detail di layar lebar) serta `_HalamanDetailKehadiran` (detail di layar sempit) |
| Model data yang dipakai | `CatatanKehadiran` dan `StatusKehadiran` (`hadir`, `terlambat`, `izin`) |
| Status yang dipakai | `Hadir`, `Terlambat`, `Izin` (serta state UI: memuat, kosong, gagal, menyimpan) |
| Fitur yang terintegrasi | Daftar kehadiran, penyaringan status, pencatatan data baru via form, dan pembaruan status berdasarkan `id` |
| Batasan yang masih ada | Penyimpanan data masih pada state in-memory di sesi aplikasi; belum terhubung ke backend produksi atau emulator Android jika SDK belum terpasang |

## Diagram Alur & Perpindahan Data

```mermaid
flowchart LR
    A["Daftar Kehadiran (_daftar)"] -->|"bawa item.id"| B["Detail Kehadiran (kunci: id)"]
    A -->|"filter status"| C["Daftar Tersaring (_filterStatus)"]
    D["Form Tambah Kehadiran"] -->|"insert CatatanKehadiran baru"| A
    B -->|"salinDenganStatus(statusBaru) by id"| A