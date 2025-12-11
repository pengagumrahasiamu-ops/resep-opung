import 'package:flutter/material.dart';
import 'pages/landing_page.dart'; // cukup ini kalau hanya pakai LandingPage

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'FOOD ALERT', // ✅ Sesuaikan judul aplikasi
      theme: ThemeData(
        primarySwatch: Colors.green, // ✅ Sesuaikan warna utama agar konsisten
        fontFamily: 'Roboto',        // opsional: gunakan font modern
      ),
      home: const LandingPage(), // ✅ tampilkan halaman depan dulu
    );
  }
}
