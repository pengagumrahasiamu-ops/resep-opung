import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../data/recipes.dart';
import 'recipe_detail_page.dart';
import '../widgets/recipe_card.dart';
import 'menu_page.dart';
import 'favorite_page.dart';
import '../search/drink_recipe_search_delegate.dart';
import 'snack_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;

  // ✅ List halaman untuk navigasi
  final List<Widget> _pages = const [
    _FoodPage(),
    MenuPage(),
    SnackPage(),
  ];

  // ✅ Judul AppBar sesuai tab
  final List<String> _titles = [
    "MAKANAN",
    "MINUMAN",
    "CEMILAN",
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    // Fullscreen immersive mode
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(_titles[_selectedIndex]),
        backgroundColor: Colors.green,
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {
              showSearch(context: context, delegate: FoodDrinkSearchDelegate());
            },
          ),
          IconButton(
            icon: const Icon(Icons.favorite),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const FavoritesPage()),
              );
            },
          ),
        ],
      ),
      body: _pages[_selectedIndex], // ✅ tampilkan halaman sesuai tab
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.green,
        unselectedItemColor: Colors.grey,
        onTap: _onItemTapped,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.restaurant),
            label: "Makanan",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.local_drink),
            label: "Minuman",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.cookie),
            label: "Cemilan",
          ),
        ],
      ),
    );
  }
}

// ✅ Konten makanan
class _FoodPage extends StatelessWidget {
  const _FoodPage();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Banner
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text("Makanan Nusantara",
                    style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
                SizedBox(height: 8),
                Text(
                    "Masakan Nusantara Dibuat Dari Rempah Pilihan Bumi pertiwi, Lahir Cita Rasa Warisan yang Abadi"),
                SizedBox(height: 10),
              ],
            ),
          ),

          // Promo
          Container(
            width: double.infinity,
            color: Colors.green[100],
            padding: const EdgeInsets.all(16),
            child: const Text("Kehangatan Tradisi, Kelezatan Sejati",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          ),

          // Grid makanan
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text("Pilihan Resep Makanan",
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: recipes.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 0.72,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 6,
                  ),
                  itemBuilder: (context, index) {
                    return RecipeCard(
                      recipe: recipes[index],
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                RecipeDetailPage(recipe: recipes[index]),
                          ),
                        );
                      },
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
