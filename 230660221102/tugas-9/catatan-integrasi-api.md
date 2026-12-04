
# Catatan Integrasi REST API

## 1. Identitas Aplikasi
Nama Aplikasi: Mantra Attendance
Mata Kuliah: Pemrograman Aplikasi Bergerak
Nama: Jajang Komara
NIM: 230660221102
Kelas: SI-VIIB

## 2. API yang Digunakan
Nama API: JSONPlaceholder
Base URL: https://jsonplaceholder.typicode.com

Endpoint GET:
https://jsonplaceholder.typicode.com/posts

Endpoint POST:
https://jsonplaceholder.typicode.com/posts

## 3. Implementasi
Aplikasi menggunakan package http untuk melakukan
komunikasi dengan REST API.

Metode GET digunakan untuk mengambil daftar data.
Metode POST digunakan untuk mengirim data baru.

Data JSON diproses menggunakan jsonDecode dan
dipetakan ke dalam model DataKehadiranApi.

## 4. Penanganan Kondisi
- Loading: menampilkan indikator ketika mengambil data.
- Success: menampilkan daftar data dari API.
- Error: menampilkan pesan kesalahan dan tombol coba lagi.
- POST: menampilkan notifikasi setelah pengiriman data.

## 5. Hasil Pengujian
Pengujian dilakukan untuk memastikan bahwa aplikasi Mantra Attendance
dapat berkomunikasi dengan REST API menggunakan metode HTTP GET dan POST.
Pengujian juga mencakup kondisi loading dan error untuk memastikan
aplikasi dapat menangani berbagai kondisi saat melakukan permintaan data.

### 5.1 Pengujian Sukses

Pengujian POST dilakukan dengan mengisi formulir lokasi kehadiran
dan keterangan, kemudian menekan tombol "Kirim Data ke API".

Aplikasi mengirimkan data ke endpoint:

https://jsonplaceholder.typicode.com/posts

Data dikirim dalam format JSON menggunakan header
Content-Type: application/json. Apabila server memberikan respons
HTTP 201, aplikasi memproses respons tersebut dan menampilkan
notifikasi bahwa data berhasil dikirim.

Data hasil respons juga ditambahkan ke daftar pada tampilan aplikasi.

### 5.2 Pengujian Loading

Pengujian loading dilakukan dengan mengamati tampilan aplikasi
ketika proses GET sedang berlangsung.

Selama menunggu respons server, aplikasi menampilkan indikator
CircularProgressIndicator dan tulisan "Mengambil data dari server...".
Setelah proses selesai, indikator loading digantikan oleh daftar data
atau pesan kesalahan sesuai respons yang diterima.

### 5.3 Pengujian Error

Pengujian error dilakukan dengan membuat koneksi API tidak dapat
diakses, misalnya melalui URL yang tidak valid atau dengan
memutus koneksi internet.

Ketika permintaan data gagal, aplikasi menangani kesalahan melalui
blok try-catch. Aplikasi kemudian menampilkan pesan "Gagal Memuat
Data" beserta informasi kesalahan dan tombol "Coba Lagi".

Tombol tersebut digunakan untuk mengulangi permintaan data ke server.

### 5.4 Kesimpulan Pengujian

Berdasarkan skenario pengujian, integrasi REST API pada aplikasi
Mantra Attendance mencakup proses pengambilan data menggunakan
GET, pengiriman data menggunakan POST, penanganan loading,
serta penanganan kesalahan koneksi.

## 6. Catatan
JSONPlaceholder merupakan layanan API simulasi.
Data POST tidak disimpan secara permanen pada server.

