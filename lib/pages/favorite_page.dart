import 'package:flutter/material.dart';
import '../models/drink.dart';
import '../models/recipe.dart';
import '../models/snack.dart';
import '../widgets/drink_card.dart';   // sudah ada list favoriteDrinks
import '../widgets/recipe_card.dart'; // sudah ada list favoriteRecipes
import '../widgets/snack_card.dart';  // sudah ada list favoriteSnacks

class FavoritesPage extends StatelessWidget {
  const FavoritesPage({super.key});

  @override
  Widget build(BuildContext context) {
    // ✅ Gabungkan semua favorit jadi satu list
    final allFavorites = [
      ...favoriteDrinks,
      ...favoriteRecipes,
      ...favoriteSnacks,
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Favorit"),
        backgroundColor: Colors.green,
      ),
      body: allFavorites.isEmpty
          ? const Center(
              child: Text(
                "Belum ada item favorit",
                style: TextStyle(fontSize: 18),
              ),
            )
          : ListView.builder(
              itemCount: allFavorites.length,
              itemBuilder: (context, index) {
                final item = allFavorites[index];

                // ✅ Cek tipe item dan tampilkan dengan gambar di atas, deskripsi di bawah
                if (item is Drink) {
                  return _buildFavoriteCard(
                    image: item.image,
                    title: item.name,
                    description: item.category,
                  );
                } else if (item is Recipe) {
                  return _buildFavoriteCard(
                    image: item.image,
                    title: item.title,
                    description: item.description,
                  );
                } else if (item is Snack) {
                  return _buildFavoriteCard(
                    image: item.image,
                    title: item.name,
                    description: "Cemilan favorit",
                  );
                } else {
                  return const SizedBox.shrink();
                }
              },
            ),
    );
  }

  // ✅ Widget helper untuk menampilkan card favorit
  Widget _buildFavoriteCard({
    required String image,
    required String title,
    required String description,
  }) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Foto di atas
            Center(
              child: Image.asset(
                image,
                width: 120,
                height: 120,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 8),
            // Judul
            Text(
              title,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            // Deskripsi di bawah foto
            Text(
              description,
              style: const TextStyle(fontSize: 14, color: Colors.black54),
            ),
          ],
        ),
      ),
    );
  }
}
