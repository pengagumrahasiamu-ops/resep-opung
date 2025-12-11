import 'package:flutter/material.dart';
import '../data/snacks.dart';
import '../widgets/snack_card.dart';
import 'snack_detail_page.dart';

class SnackPage extends StatelessWidget {
  const SnackPage({super.key});

  @override
  Widget build(BuildContext context) {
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
              Text(
                "Resep Cemilan",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 8),
              Text("Cemilan ringan penuh rasa, teman setia di setiap waktu."),
              SizedBox(height: 12),
            ],
          ),
        ),

        // Grid cemilan
        Padding(
          padding: const EdgeInsets.all(16),
          child: GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: snacks.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 0.7,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
            ),
            itemBuilder: (context, index) {
              return SnackCard(
                snack: snacks[index],
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => SnackDetailPage(snack: snacks[index]),
                    ),
                  );
                },
              );
            },
          ),
        ),
      ],
    );
  }
}
