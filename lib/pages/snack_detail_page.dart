import 'package:flutter/material.dart';
import '../models/snack.dart'; // pastikan kamu punya model Snack

class SnackDetailPage extends StatelessWidget {
  final Snack snack;

  const SnackDetailPage({super.key, required this.snack});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(snack.name),
        backgroundColor: Colors.green,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Gambar cemilan
            Image.asset(
              snack.image,
              width: double.infinity,
              height: 250,
              fit: BoxFit.cover,
            ),

            // Nama cemilan
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Text(
                snack.name,
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            // Deskripsi cemilan
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Text(
                snack.description,
                style: const TextStyle(fontSize: 16),
              ),
            ),

            const SizedBox(height: 20),

            // Bahan-bahan
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("Bahan-bahan:",
                      style:
                          TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  ...snack.ingredients.map((bahan) => Text("• $bahan")),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Langkah-langkah
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("Cara Membuat:",
                      style:
                          TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  ...snack.steps.asMap().entries.map(
                        (entry) => Text("${entry.key + 1}. ${entry.value}"),
                      ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
