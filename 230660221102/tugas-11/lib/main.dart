import 'package:flutter/material.dart';
import 'pages/halaman_lampiran_kehadiran.dart';

void main() => runApp(const MantraLampiranApp());

class MantraLampiranApp extends StatelessWidget {
  const MantraLampiranApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mantra Attendance - Fitur Perangkat',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),
      home: const HalamanLampiranKehadiran(),
    );
  }
}