import 'package:flutter/material.dart';
import '../models/drink.dart';

// ✅ List global untuk menyimpan minuman favorit
List<Drink> favoriteDrinks = [];

class DrinkCard extends StatefulWidget {
  final Drink drink;
  final VoidCallback onTap;

  const DrinkCard({super.key, required this.drink, required this.onTap});

  @override
  State<DrinkCard> createState() => _DrinkCardState();
}

class _DrinkCardState extends State<DrinkCard> {
  bool isFavorite = false; // default belum favorite

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(12),
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: widget.onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 🔼 Gambar + ikon favorite
            Stack(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(12),
                    topRight: Radius.circular(12),
                  ),
                  child: Image.asset(
                    widget.drink.image,
                    width: double.infinity,
                    height: 150,
                    fit: BoxFit.cover,
                  ),
                ),
                Positioned(
                  top: 8,
                  right: 8,
                  child: IconButton(
                    icon: Icon(
                      isFavorite ? Icons.favorite : Icons.favorite_border,
                      color: isFavorite ? Colors.red : Colors.grey,
                    ),
                    onPressed: () {
                      setState(() {
                        isFavorite = !isFavorite;

                        // ✅ Simpan atau hapus dari list favorit
                        if (isFavorite) {
                          favoriteDrinks.add(widget.drink);
                        } else {
                          favoriteDrinks.remove(widget.drink);
                        }
                      });
                    },
                  ),
                ),
              ],
            ),

            // 🔽 Nama minuman
            Padding(
              padding: const EdgeInsets.all(12),
              child: Text(
                widget.drink.name,
                style: const TextStyle(
                    fontSize: 18, fontWeight: FontWeight.bold),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
