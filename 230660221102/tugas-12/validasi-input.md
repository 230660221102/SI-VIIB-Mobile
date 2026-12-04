# Spesifikasi Validasi Input — Tugas 12 (`Mantra Attendance`)

| Input | Aturan client | Pemeriksaan server | Pesan error |
|:------|:--------------|:-------------------|:------------|
| Nama karyawan | Wajib diisi (`trim().isNotEmpty`), minimal 2 karakter, maksimal 100 karakter | Validasi tipe string, panjang maksimum, dan aturan karakter otoritatif di backend | `"Nama karyawan wajib diisi."` / `"Nama karyawan maksimal 100 karakter."` |
| Email kantor | Wajib diisi dan sesuai pola format `nama@domain.tld` | Validasi format, status aktif akun, dan hak akses pengguna di server | `"Format email tidak valid (contoh: nama@perusahaan.com)."` |
| Tanggal kehadiran | Wajib diisi, format `YYYY-MM-DD`, tanggal kalender valid, tahun 2020–2035 | Validasi format tanggal, zona waktu server, dan aturan periode/jadwal kehadiran | `"Format tanggal harus YYYY-MM-DD (contoh: 2026-12-04)."` |
| Lokasi kerja / unit | Wajib diisi (`trim().isNotEmpty`), minimal 3 karakter, maksimal 120 karakter | Verifikasi keberadaan/kevalidan kode lokasi atau unit pada basis data | `"Lokasi kehadiran wajib diisi."` / `"Lokasi kehadiran maksimal 120 karakter."` |
| Keterangan & ukuran foto | Keterangan wajib diisi (maksimal 250 karakter); ukuran lampiran maksimal 2 MB | Pemeriksaan ulang tipe MIME/isi berkas, batas ukuran, dan sanitasi teks di server | `"Keterangan maksimal 250 karakter."` / `"Ukuran lampiran melebihi batas maksimal 2 MB."` |