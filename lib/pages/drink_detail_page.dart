import 'package:flutter/material.dart';
import '../models/drink.dart';

class DrinkDetailPage extends StatelessWidget {
  final Drink drink;

  const DrinkDetailPage({super.key, required this.drink});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(drink.name),
        backgroundColor: Colors.green,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ✅ Gambar minuman
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset(
                drink.image,
                width: double.infinity,
                height: 200,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 16),

            // ✅ Judul & kategori
            Text(
              drink.name,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              drink.category,
              style: const TextStyle(fontSize: 16, color: Colors.black87),
              softWrap: true,
            ),
            const SizedBox(height: 16),

            // ✅ Informasi label (misalnya nutrisi/harga)
            Row(
              children: [
                const Icon(Icons.rice_bowl, color: Colors.brown),
                const SizedBox(width: 6),
                Text("Category: ${drink.label}",
                    style: const TextStyle(fontSize: 16)),
              ],
            ),
            const SizedBox(height: 20),

            // ✅ Bagian bahan-bahan
            const Text("Bahan-Bahan",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            ...drink.ingredients.map(
              (b) => Row(
                children: [
                  const Icon(Icons.check_circle,
                      color: Colors.green, size: 18),
                  const SizedBox(width: 6),
                  Expanded(child: Text(b)),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // ✅ Bagian langkah membuat
            const Text("Langkah Memasak",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            ...drink.steps.asMap().entries.map(
              (entry) => Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("${entry.key + 1}. ",
                      style: const TextStyle(fontWeight: FontWeight.bold)),
                  Expanded(child: Text(entry.value)),
                ],
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}
