# Jawaban Quiz Pertemuan 10 — Integrasi Data dan Proses Bisnis Sistem Informasi

- **Nama:** Jajang Komara
- **NIM:** 230660221102
- **Kelas:** SI-VIIB

## Soal 1 — Integrasi Data
Integrasi data pada aplikasi mobile adalah proses menggabungkan data dari beberapa sumber atau endpoint terpisah agar membentuk satu informasi proses bisnis yang utuh bagi pengguna. Pada aplikasi **Mantra Attendance**, catatan kehadiran harian dari endpoint `/posts` hanya menyimpan `userId`, lokasi (`title`), dan keterangan (`body`), sedangkan nama serta email karyawan berada di endpoint `/users`. Identifier yang menghubungkan kedua data tersebut adalah **`userId`** pada data kehadiran yang berelasi dengan **`id`** pada data pengguna.

## Soal 2 — `Future.wait`
`Future.wait` digunakan ketika beberapa request asynchronous **tidak saling bergantung** sehingga dapat dijalankan secara bersamaan, seperti mengambil daftar pengguna (`/users`) dan daftar kehadiran (`/posts`) pada **Mantra Attendance**. Sebaliknya, request wajib dijalankan secara **berurutan** (`await` bertahap) apabila parameter atau identifier pada request kedua baru diperoleh dari hasil response request pertama (misalnya mengambil data profil departemen pengguna terlebih dahulu sebelum memanggil endpoint kehadiran khusus departemen tersebut).

## Soal 3 — Model dan `fromJson`
Model `DataKehadiranApi` membutuhkan field `id`, `userId` (sebagai kunci relasi ke pengguna), `lokasi`, `keterangan`, dan `status` (serta `namaKaryawan` dan `emailKaryawan` pada model gabungan `KehadiranTerintegrasi`). Factory constructor `fromJson` menangani field yang tidak tersedia atau bernilai `null` menggunakan *safe type cast* (`as int?`, `as String?`) dan operator *null-coalescing* (`??`) dengan nilai default yang aman sehingga aplikasi tidak mengalami *null check error* saat parsing JSON.

## Soal 4 — Service Layer
Service layer bertanggung jawab mengelola pemanggilan HTTP, batas waktu `timeout`, pengecekan status code, `jsonDecode`, penggabungan data antar-endpoint berdasarkan identifier, serta aturan status proses bisnis. Widget hanya bertanggung jawab merender tampilan dan mengatur perubahan state antarmuka (`loading`, `sukses`, `kosong`, `error`). Penggabungan data tidak boleh ditulis di dalam widget agar aturan bisnis tidak tercampur dengan siklus render UI, mudah diuji, dan dapat digunakan ulang oleh halaman lain.

## Soal 5 — Status Halaman
Halaman integrasi data perlu menangani empat state utama: **loading**, **sukses (data tersedia)**, **data kosong**, dan **error** (disertai tombol **Coba Lagi**). Kondisi **data kosong** harus dibedakan dari **error** karena pada kondisi kosong komunikasi ke server sebenarnya berhasil (HTTP 200) tetapi memang belum ada record yang tercatat, sedangkan pada kondisi error terjadi kegagalan teknis koneksi atau server yang memerlukan tindakan pemulihan ulang dari pengguna.