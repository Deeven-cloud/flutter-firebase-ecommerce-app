import 'package:flutter/material.dart';
import '../data/dummy_products.dart';
import '../widgets/product_card.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {

    final favoriteProducts =
        dummyProducts.where((product) => product.isFavorite).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Favorites"),
      ),

      body: favoriteProducts.isEmpty
          ? const Center(
              child: Text(
                "No favorite products yet ❤️",
                style: TextStyle(fontSize: 18),
              ),
            )
          : GridView.builder(
              padding: const EdgeInsets.all(10),
              itemCount: favoriteProducts.length,
              gridDelegate:
                  const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.75,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
              ),
              itemBuilder: (ctx, index) {
                return ProductCard(
                  product: favoriteProducts[index],
                );
              },
            ),
    );
  }
}