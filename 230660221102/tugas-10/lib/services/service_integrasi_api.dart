import 'dart:async';
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/data_kehadiran_api.dart';
import '../models/data_pengguna.dart';

/// Service layer untuk integrasi data pengguna dan kehadiran (Mantra Attendance).
class KehadiranIntegrasiService {
  static const String baseUrl = 'https://jsonplaceholder.typicode.com';
  static const Duration _timeout = Duration(seconds: 15);

  /// Request 1: Mengambil daftar karyawan dari `/users`.
  static Future<List<DataPengguna>> ambilDaftarPengguna() async {
    final url = Uri.parse('$baseUrl/users');

    try {
      final response = await http
          .get(url, headers: const {'Accept': 'application/json'})
          .timeout(_timeout);

      if (response.statusCode == 200) {
        final List<dynamic> hasil = jsonDecode(response.body) as List<dynamic>;
        return hasil
            .map((item) => DataPengguna.fromJson(item as Map<String, dynamic>))
            .toList();
      } else {
        throw Exception('Gagal mengambil data karyawan. Kode: ${response.statusCode}');
      }
    } on TimeoutException {
      throw Exception('Koneksi terlalu lama saat memuat data karyawan.');
    } catch (e) {
      if (e is Exception) rethrow;
      throw Exception('Terjadi kesalahan saat mengambil data karyawan: $e');
    }
  }

  /// Request 2: Mengambil daftar catatan kehadiran dari `/posts`.
  static Future<List<DataKehadiranApi>> ambilDaftarKehadiran() async {
    final url = Uri.parse('$baseUrl/posts');

    try {
      final response = await http
          .get(url, headers: const {'Accept': 'application/json'})
          .timeout(_timeout);

      if (response.statusCode == 200) {
        final List<dynamic> hasil = jsonDecode(response.body) as List<dynamic>;
        return hasil
            .take(15)
            .map(
              (item) => DataKehadiranApi.fromJson(item as Map<String, dynamic>),
            )
            .toList();
      } else {
        throw Exception('Gagal mengambil data kehadiran. Kode: ${response.statusCode}');
      }
    } on TimeoutException {
      throw Exception('Koneksi terlalu lama saat memuat data kehadiran.');
    } catch (e) {
      if (e is Exception) rethrow;
      throw Exception('Terjadi kesalahan saat mengambil data kehadiran: $e');
    }
  }

  /// Integrasi paralel dengan `Future.wait` dan penggabungan via `userId`.
  static Future<List<KehadiranTerintegrasi>> ambilDataTerintegrasi() async {
    try {
      final hasil = await Future.wait<dynamic>([
        ambilDaftarPengguna(),
        ambilDaftarKehadiran(),
      ]);

      final daftarPengguna = hasil[0] as List<DataPengguna>;
      final daftarKehadiran = hasil[1] as List<DataKehadiranApi>;

      if (daftarKehadiran.isEmpty) {
        return [];
      }

      final indeksPengguna = <int, DataPengguna>{
        for (final p in daftarPengguna) p.id: p,
      };

      return daftarKehadiran.map((k) {
        final pengguna = indeksPengguna[k.userId];
        return KehadiranTerintegrasi(
          id: k.id,
          userId: k.userId,
          namaKaryawan: pengguna?.nama ?? 'Karyawan #${k.userId}',
          emailKaryawan: pengguna?.email ?? '-',
          lokasi: k.lokasi,
          keterangan: k.keterangan,
          status: k.status,
        );
      }).toList();
    } catch (e) {
      if (e is Exception) rethrow;
      throw Exception('Gagal menggabungkan data kehadiran: $e');
    }
  }
}