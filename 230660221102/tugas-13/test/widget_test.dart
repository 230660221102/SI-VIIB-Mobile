import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mantra_attendance_tugas_13/pages/halaman_form_kehadiran.dart';
import 'package:mantra_attendance_tugas_13/validators/validator_kehadiran.dart';

void main() {
  group('Unit Test ValidatorKehadiran', () {
    test('menolak nama kosong dan menerima nama valid', () {
      expect(ValidatorKehadiran.nama(''), 'Nama karyawan wajib diisi.');
      expect(ValidatorKehadiran.nama('Jajang Komara'), isNull);
    });

    test('menolak format email tidak valid', () {
      expect(ValidatorKehadiran.email('budi@'), 'Format email tidak valid.');
      expect(ValidatorKehadiran.email('budi@mantra.id'), isNull);
    });
  });

  group('Widget Test HalamanFormKehadiran', () {
    testWidgets('menampilkan kondisi kosong saat belum ada data', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(home: HalamanFormKehadiran()),
      );

      expect(find.text('Belum ada data kehadiran.'), findsOneWidget);
    });

    testWidgets('menolak input wajib kosong dan email tidak valid',
        (tester) async {
      await tester.pumpWidget(
        const MaterialApp(home: HalamanFormKehadiran()),
      );

      await tester.enterText(find.byKey(const Key('field_email')), 'salah@');
      await tester.tap(find.byKey(const Key('tombol_simpan')));
      await tester.pump();

      expect(find.text('Nama karyawan wajib diisi.'), findsOneWidget);
      expect(find.text('Format email tidak valid.'), findsOneWidget);
      expect(find.text('Lokasi kehadiran wajib diisi.'), findsOneWidget);
    });

    testWidgets('menyimpan satu data valid dan mencegah klik ganda',
        (tester) async {
      final completer = Completer<void>();

      await tester.pumpWidget(
        MaterialApp(
          home: HalamanFormKehadiran(
            simpanHandler: (_) => completer.future,
          ),
        ),
      );

      await tester.enterText(
        find.byKey(const Key('field_nama')),
        'Jajang Komara',
      );
      await tester.enterText(
        find.byKey(const Key('field_email')),
        'jajang@mantra.id',
      );
      await tester.enterText(
        find.byKey(const Key('field_lokasi')),
        'Kantor Pusat',
      );

      // Tap pertama memulai proses simpan; tap kedua saat proses berjalan
      // tidak boleh memicu entri ganda.
      await tester.tap(find.byKey(const Key('tombol_simpan')));
      await tester.pump();
      expect(find.text('Menyimpan...'), findsOneWidget);

      await tester.tap(find.byKey(const Key('tombol_simpan')));
      await tester.pump();

      completer.complete();
      await tester.pumpAndSettle();

      expect(
        find.text('Jajang Komara • Kantor Pusat'),
        findsOneWidget,
      );
    });

    testWidgets('menampilkan pesan error aman saat penyimpanan gagal',
        (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: HalamanFormKehadiran(
            simpanHandler: (_) async => throw Exception('network error'),
          ),
        ),
      );

      await tester.enterText(find.byKey(const Key('field_nama')), 'Raka');
      await tester.enterText(
        find.byKey(const Key('field_email')),
        'raka@mantra.id',
      );
      await tester.enterText(
        find.byKey(const Key('field_lokasi')),
        'Lapangan',
      );

      await tester.tap(find.byKey(const Key('tombol_simpan')));
      await tester.pumpAndSettle();

      expect(
        find.text('Gagal menyimpan data kehadiran. Silakan coba lagi.'),
        findsOneWidget,
      );
    });
  });
}