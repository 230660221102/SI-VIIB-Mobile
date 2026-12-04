
import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

/// Model khusus untuk data dari REST API.
/// Menggunakan nama berbeda agar tidak bentrok dengan
/// model DataKehadiran yang sudah ada di main.dart.
class DataKehadiranApi {
  final int? id;
  final int userId;
  final String lokasi;
  final String keterangan;

  DataKehadiranApi({
    this.id,
    required this.userId,
    required this.lokasi,
    required this.keterangan,
  });

  /// Mengubah JSON dari API menjadi objek Dart.
  factory DataKehadiranApi.fromJson(Map<String, dynamic> json) {
    return DataKehadiranApi(
      id: json['id'] as int?,
      userId: json['userId'] as int? ?? 1,
      lokasi: json['title'] as String? ?? '',
      keterangan: json['body'] as String? ?? '',
    );
  }

  /// Mengubah objek Dart menjadi JSON untuk dikirim ke API.
  Map<String, dynamic> toJson() {
    return {
      'userId': userId,
      'title': lokasi,
      'body': keterangan,
    };
  }
}

/// Service untuk menangani komunikasi dengan REST API.
class KehadiranService {
  static const String baseUrl =
      'https://jsonplaceholder.typicode.com';

  /// Mengambil seluruh data menggunakan HTTP GET.
  static Future<List<DataKehadiranApi>> ambilDaftar() async {
    final url = Uri.parse('$baseUrl/posts');

    try {
      final response = await http
          .get(
            url,
            headers: {
              'Accept': 'application/json',
            },
          )
          .timeout(const Duration(seconds: 15));

      if (response.statusCode == 200) {
        final List<dynamic> hasil = jsonDecode(response.body);

        return hasil
            .map(
              (item) => DataKehadiranApi.fromJson(
                item as Map<String, dynamic>,
              ),
            )
            .toList();
      } else {
        throw Exception(
          'Gagal mengambil data. Kode: ${response.statusCode}',
        );
      }
    } on TimeoutException {
      throw Exception('Koneksi terlalu lama. Silakan coba lagi.');
    } catch (e) {
      throw Exception('Terjadi kesalahan saat mengambil data: $e');
    }
  }

  /// Mengirim data baru menggunakan HTTP POST.
  static Future<DataKehadiranApi> kirimData({
    required String lokasi,
    required String keterangan,
  }) async {
    final url = Uri.parse('$baseUrl/posts');

    try {
      final response = await http
          .post(
            url,
            headers: {
              'Content-Type': 'application/json; charset=UTF-8',
              'Accept': 'application/json',
            },
            body: jsonEncode({
              'userId': 1,
              'title': lokasi,
              'body': keterangan,
            }),
          )
          .timeout(const Duration(seconds: 15));

      if (response.statusCode == 201) {
        final hasil = jsonDecode(response.body);

        return DataKehadiranApi.fromJson(
          hasil as Map<String, dynamic>,
        );
      } else {
        throw Exception(
          'Gagal mengirim data. Kode: ${response.statusCode}',
        );
      }
    } on TimeoutException {
      throw Exception('Koneksi terlalu lama. Silakan coba lagi.');
    } catch (e) {
      throw Exception('Terjadi kesalahan saat mengirim data: $e');
    }
  }
}
