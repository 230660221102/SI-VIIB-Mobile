import 'package:flutter/material.dart';
import 'pages/halaman_form_kehadiran.dart';

void main() => runApp(const MantraTestingApp());

class MantraTestingApp extends StatelessWidget {
  const MantraTestingApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mantra Attendance — Tugas 13',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),
      home: const HalamanFormKehadiran(),
    );
  }
}