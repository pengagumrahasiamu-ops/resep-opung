import 'package:flutter/material.dart';
import '../models/recipe.dart';

class RecipeDetailPage extends StatelessWidget {
  final Recipe recipe;
  const RecipeDetailPage({super.key, required this.recipe});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(recipe.title),
        backgroundColor: Colors.green,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ✅ Gambar makanan
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset(
                recipe.image,
                width: double.infinity,
                height: 200,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 16),

            // ✅ Judul & deskripsi
            Text(
              recipe.title,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              recipe.description,
              style: const TextStyle(fontSize: 16, color: Colors.black87),
              softWrap: true,
            ),
            const SizedBox(height: 16),

            // ✅ Informasi nutrisi & harga dengan ikon
            Row(
              children: [
                const Icon(Icons.local_fire_department, color: Colors.red),
                const SizedBox(width: 6),
                Text("Kalori: ${recipe.calories} kcal",
                    style: const TextStyle(fontSize: 16)),
              ],
            ),
            Row(
              children: [
                const Icon(Icons.rice_bowl, color: Colors.brown),
                const SizedBox(width: 6),
                Text("Karbohidrat: ${recipe.carbs}",
                    style: const TextStyle(fontSize: 16)),
              ],
            ),
          
            const SizedBox(height: 20),

            // ✅ Bagian bahan-bahan
            const Text("Bahan-Bahan",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            ...recipe.ingredients.map(
              (b) => Row(
                children: [
                  const Icon(Icons.check_circle, color: Colors.green, size: 18),
                  const SizedBox(width: 6),
                  Expanded(child: Text(b)),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // ✅ Bagian langkah memasak
            const Text("Langkah Memasak",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            ...recipe.steps.asMap().entries.map(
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
