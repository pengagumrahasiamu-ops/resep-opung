import 'package:flutter/material.dart';
import '../data/drinks.dart';
import 'drink_detail_page.dart';
import '../widgets/drink_card.dart';

class MenuPage extends StatelessWidget {
  const MenuPage({super.key});

  @override
  Widget build(BuildContext context) {
    final kopi = drinks.where((d) => d.category == "Kopi").toList();
    final nonKopi = drinks.where((d) => d.category == "Non-Kopi").toList();
    final tea = drinks.where((d) => d.category == "Tea").toList();

    return ListView(
      children: [
        // Banner
        Container(
          width: double.infinity,
          color: Colors.green[100],
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text("Resep Minuman",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              SizedBox(height: 8),
              Text(
                  "Mendalami rempah segar, kopi tumbuhan, dan fermentasi lokal yang menyegarkan."),
              SizedBox(height: 12),
            ],
          ),
        ),

        // Kategori Kopi
        _buildCategorySection(context, "Kopi", kopi),

        // Kategori Non-Kopi
        _buildCategorySection(context, "Non-Kopi", nonKopi),

        // Kategori Tea
        _buildCategorySection(context, "Tea", tea),
      ],
    );
  }

  Widget _buildCategorySection(
      BuildContext context, String title, List<dynamic> items) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: items.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 0.7,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
            ),
            itemBuilder: (context, index) => DrinkCard(
              drink: items[index],
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => DrinkDetailPage(drink: items[index]),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
