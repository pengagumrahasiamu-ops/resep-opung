import 'package:flutter/material.dart';
import '../data/recipes.dart';
import '../data/drinks.dart';
import '../data/snacks.dart'; // ✅ tambahkan data snacks
import '../models/recipe.dart';
import '../models/drink.dart';
import '../models/snack.dart'; // ✅ tambahkan model snack
import '../pages/recipe_detail_page.dart';
import '../pages/drink_detail_page.dart';
import '../pages/snack_detail_page.dart'; // ✅ tambahkan halaman detail snack

class FoodDrinkSearchDelegate extends SearchDelegate {
  @override
  List<Widget>? buildActions(BuildContext context) {
    return [
      IconButton(
        icon: const Icon(Icons.clear),
        onPressed: () => query = '',
      ),
    ];
  }

  @override
  Widget? buildLeading(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.arrow_back),
      onPressed: () => close(context, null),
    );
  }

  @override
  Widget buildResults(BuildContext context) {
    // ✅ Gabungkan pencarian di recipes, drinks, dan snacks
    final recipeResults = recipes.where((Recipe r) =>
        r.title.toLowerCase().contains(query.toLowerCase()) ||
        r.description.toLowerCase().contains(query.toLowerCase())).toList();

    final drinkResults = drinks.where((Drink d) =>
        d.name.toLowerCase().contains(query.toLowerCase()) ||
        d.category.toLowerCase().contains(query.toLowerCase())).toList();

    final snackResults = snacks.where((Snack s) =>
        s.name.toLowerCase().contains(query.toLowerCase()) ||
        s.description.toLowerCase().contains(query.toLowerCase())).toList();

    final allResults = [...recipeResults, ...drinkResults, ...snackResults];

    return ListView.builder(
      itemCount: allResults.length,
      itemBuilder: (context, index) {
        final item = allResults[index];

        if (item is Recipe) {
          return ListTile(
            leading: Image.asset(item.image, width: 50, height: 50),
            title: Text(item.title),
            subtitle: Text(item.description),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => RecipeDetailPage(recipe: item),
                ),
              );
            },
          );
        } else if (item is Drink) {
          return ListTile(
            leading: Image.asset(item.image, width: 50, height: 50),
            title: Text(item.name),
            subtitle: Text(item.category),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => DrinkDetailPage(drink: item),
                ),
              );
            },
          );
        } else if (item is Snack) {
          return ListTile(
            leading: Image.asset(item.image, width: 50, height: 50),
            title: Text(item.name),
            subtitle: Text(item.description),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => SnackDetailPage(snack: item),
                ),
              );
            },
          );
        } else {
          return const SizedBox.shrink();
        }
      },
    );
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    final recipeSuggestions = recipes.where((Recipe r) =>
        r.title.toLowerCase().contains(query.toLowerCase())).toList();

    final drinkSuggestions = drinks.where((Drink d) =>
        d.name.toLowerCase().contains(query.toLowerCase())).toList();

    final snackSuggestions = snacks.where((Snack s) =>
        s.name.toLowerCase().contains(query.toLowerCase())).toList();

    final allSuggestions = [
      ...recipeSuggestions,
      ...drinkSuggestions,
      ...snackSuggestions
    ];

    return ListView.builder(
      itemCount: allSuggestions.length,
      itemBuilder: (context, index) {
        final item = allSuggestions[index];

        if (item is Recipe) {
          return ListTile(
            title: Text(item.title),
            onTap: () {
              query = item.title;
              showResults(context);
            },
          );
        } else if (item is Drink) {
          return ListTile(
            title: Text(item.name),
            onTap: () {
              query = item.name;
              showResults(context);
            },
          );
        } else if (item is Snack) {
          return ListTile(
            title: Text(item.name),
            onTap: () {
              query = item.name;
              showResults(context);
            },
          );
        } else {
          return const SizedBox.shrink();
        }
      },
    );
  }
}
