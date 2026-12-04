import 'dart:async';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';

/// Jenis hasil pemanggilan fitur perangkat agar UI dapat membedakan
/// sukses, pembatalan pengguna, permission ditolak, dan error teknis.
enum StatusHasilLampiran {
  berhasil,
  dibatalkan,
  permissionDitolak,
  error,
}

/// Objek keluaran terstruktur dari service fitur perangkat.
class HasilLampiranFoto {
  const HasilLampiranFoto._({
    required this.status,
    this.file,
    this.pesan,
  });

  final StatusHasilLampiran status;
  final XFile? file;
  final String? pesan;

  factory HasilLampiranFoto.berhasil(XFile file) {
    return HasilLampiranFoto._(
      status: StatusHasilLampiran.berhasil,
      file: file,
    );
  }

  factory HasilLampiranFoto.dibatalkan() {
    return const HasilLampiranFoto._(
      status: StatusHasilLampiran.dibatalkan,
      pesan: 'Pemilihan foto dibatalkan.',
    );
  }

  factory HasilLampiranFoto.permissionDitolak(String pesan) {
    return HasilLampiranFoto._(
      status: StatusHasilLampiran.permissionDitolak,
      pesan: pesan,
    );
  }

  factory HasilLampiranFoto.error(String pesan) {
    return HasilLampiranFoto._(
      status: StatusHasilLampiran.error,
      pesan: pesan,
    );
  }
}

/// Service layer yang mengisolasi penggunaan `image_picker` dari widget.
class LampiranFotoService {
  LampiranFotoService({ImagePicker? picker}) : _picker = picker ?? ImagePicker();

  final ImagePicker _picker;

  Future<HasilLampiranFoto> pilihDariGaleri() async {
    return _jalankanPick(source: ImageSource.gallery);
  }

  Future<HasilLampiranFoto> ambilDariKamera() async {
    return _jalankanPick(source: ImageSource.camera);
  }

  Future<HasilLampiranFoto> _jalankanPick({
    required ImageSource source,
  }) async {
    try {
      final XFile? terpilih = await _picker
          .pickImage(
            source: source,
            maxWidth: 1600,
            imageQuality: 85,
          )
          .timeout(const Duration(seconds: 30));

      // `null` menandakan pengguna membatalkan pemilihan (bukan error).
      if (terpilih == null) {
        return HasilLampiranFoto.dibatalkan();
      }

      return HasilLampiranFoto.berhasil(terpilih);
    } on PlatformException catch (e) {
      final kode = e.code.toLowerCase();
      if (kode.contains('denied') ||
          kode.contains('permission') ||
          kode.contains('restricted')) {
        return HasilLampiranFoto.permissionDitolak(
          'Izin akses ${source == ImageSource.camera ? 'kamera' : 'galeri/media'} ditolak. '
          'Aktifkan izin pada pengaturan perangkat atau browser untuk melanjutkan.',
        );
      }
      return HasilLampiranFoto.error(
        'Fitur ${source == ImageSource.camera ? 'kamera' : 'galeri'} tidak dapat diakses (${e.message ?? e.code}).',
      );
    } on TimeoutException {
      return HasilLampiranFoto.error(
        'Proses pemilihan foto melewati batas waktu. Silakan coba kembali.',
      );
    } catch (e) {
      return HasilLampiranFoto.error(
        'Terjadi kendala saat mengakses fitur perangkat: $e',
      );
    }
  }
}