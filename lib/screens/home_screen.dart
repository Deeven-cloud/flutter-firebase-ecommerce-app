import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../widgets/product_card.dart';
import '../providers/cart_provider.dart';
import '../widgets/banner_slider.dart';
import '../services/product_service.dart';
import '../models/product.dart';

import 'cart_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  String searchQuery = "";
  String selectedCategory = "All";

  Widget categoryButton(String category) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 5),
      child: ChoiceChip(
        label: Text(category),
        selected: selectedCategory == category,
        onSelected: (_) {
          setState(() {
            selectedCategory = category;
          });
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text("E-Commerce App"),

        actions: [
          Consumer<CartProvider>(
            builder: (context, cart, child) => Stack(
              children: [

                IconButton(
                  icon: const Icon(Icons.shopping_cart),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const CartScreen(),
                      ),
                    );
                  },
                ),

                if (cart.itemCount > 0)
                  Positioned(
                    right: 5,
                    top: 5,
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: Colors.red,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      constraints: const BoxConstraints(
                        minWidth: 18,
                        minHeight: 18,
                      ),
                      child: Text(
                        '${cart.itemCount}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),

      body: Column(
        children: [

          /// SEARCH BAR
          Padding(
            padding: const EdgeInsets.all(10),
            child: TextField(
              decoration: InputDecoration(
                hintText: "Search products...",
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              onChanged: (value) {
                setState(() {
                  searchQuery = value;
                });
              },
            ),
          ),

          /// CATEGORY FILTER
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                categoryButton("All"),
                categoryButton("Shoes"),
                categoryButton("Electronics"),
              ],
            ),
          ),

          const SizedBox(height: 10),

          /// BANNER SLIDER
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 10),
            child: BannerSlider(),
          ),

          const SizedBox(height: 10),

          /// FIRESTORE PRODUCT GRID
          Expanded(
            child: StreamBuilder<List<Product>>(

              stream: ProductService().getProducts(),

              builder: (context, snapshot) {

                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(
                    child: CircularProgressIndicator(),
                  );
                }

                if (!snapshot.hasData || snapshot.data!.isEmpty) {
                  return const Center(
                    child: Text("No products available"),
                  );
                }

                final products = snapshot.data!;

                final filteredProducts = products.where((product) {

                  final matchesSearch = product.title
                      .toLowerCase()
                      .contains(searchQuery.toLowerCase());

                  final matchesCategory =
                      selectedCategory == "All" ||
                      product.category == selectedCategory;

                  return matchesSearch && matchesCategory;

                }).toList();

                return GridView.builder(
                  padding: const EdgeInsets.all(10),
                  itemCount: filteredProducts.length,
                  gridDelegate:
                      const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 0.75,
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 10,
                  ),
                  itemBuilder: (ctx, index) {
                    return ProductCard(
                      product: filteredProducts[index],
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}