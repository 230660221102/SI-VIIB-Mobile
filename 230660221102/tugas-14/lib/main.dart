import 'package:flutter/material.dart';
import 'pages/halaman_utama_terintegrasi.dart';

void main() => runApp(const MantraCandidateReleaseApp());

class MantraCandidateReleaseApp extends StatelessWidget {
  const MantraCandidateReleaseApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mantra Attendance (1.0.0-rc.1)',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),
      home: const HalamanUtamaTerintegrasi(),
    );
  }
}