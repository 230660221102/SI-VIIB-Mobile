import 'package:flutter/material.dart';
import 'pages/halaman_form_aman.dart';

void main() => runApp(const MantraKeamananApp());

class MantraKeamananApp extends StatelessWidget {
  const MantraKeamananApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mantra Attendance — Tugas 12',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),
      home: const HalamanFormAman(),
    );
  }
}