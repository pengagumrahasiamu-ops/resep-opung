import 'package:flutter/material.dart';
import '../models/snack.dart';

// ✅ List global untuk menyimpan cemilan favorit
List<Snack> favoriteSnacks = [];

class SnackCard extends StatefulWidget {
  final Snack snack;
  final VoidCallback onTap;

  const SnackCard({super.key, required this.snack, required this.onTap});

  @override
  State<SnackCard> createState() => _SnackCardState();
}

class _SnackCardState extends State<SnackCard> {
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
                    widget.snack.image,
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
                          favoriteSnacks.add(widget.snack);
                        } else {
                          favoriteSnacks.remove(widget.snack);
                        }
                      });
                    },
                  ),
                ),
              ],
            ),

            // 🔽 Nama cemilan saja
            Padding(
              padding: const EdgeInsets.all(12),
              child: Text(
                widget.snack.name,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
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
