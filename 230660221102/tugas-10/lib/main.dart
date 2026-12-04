import 'package:flutter/material.dart';
import 'pages/halaman_integrasi_api.dart';

void main() => runApp(const MantraAttendanceApp());

class Rute {
  static const integrasi = '/integrasi';
}

class MantraAttendanceApp extends StatelessWidget {
  const MantraAttendanceApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mantra Attendance',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),
      initialRoute: Rute.integrasi,
      routes: {
        Rute.integrasi: (context) => const HalamanIntegrasiApi(),
      },
    );
  }
}