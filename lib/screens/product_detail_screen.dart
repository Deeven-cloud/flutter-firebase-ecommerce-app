import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:carousel_slider/carousel_slider.dart';

import '../models/product.dart';
import '../providers/cart_provider.dart';

class ProductDetailScreen extends StatefulWidget {
  final Product product;

  const ProductDetailScreen({super.key, required this.product});

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {

  void addReview(String review) {
    setState(() {
      widget.product.reviews.add(review);
    });
  }

  @override
  Widget build(BuildContext context) {

    final product = widget.product;
    final cart = Provider.of<CartProvider>(context, listen: false);

    final List<String> images = [
      product.imageUrl,
      product.imageUrl,
      product.imageUrl,
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(product.title),
      ),

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            /// IMAGE CAROUSEL
            CarouselSlider(
              options: CarouselOptions(
                height: 300,
                enlargeCenterPage: true,
                autoPlay: true,
              ),
              items: images.map((image) {
                return Image.network(
                  image,
                  width: double.infinity,
                  fit: BoxFit.cover,
                );
              }).toList(),
            ),

            const SizedBox(height: 15),

            /// PRODUCT TITLE
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: Text(
                product.title,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 10),

            /// PRICE
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: Text(
                "\$${product.price}",
                style: const TextStyle(
                  fontSize: 20,
                  color: Colors.green,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 10),

            /// RATING
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: Row(
                children: [
                  const Icon(Icons.star, color: Colors.orange),
                  const SizedBox(width: 5),
                  Text(
                    product.rating.toString(),
                    style: const TextStyle(fontSize: 18),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 15),

            /// DESCRIPTION
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: Text(
                product.description,
                style: const TextStyle(fontSize: 16),
              ),
            ),

            const SizedBox(height: 25),

            /// ADD TO CART BUTTON
            Center(
              child: ElevatedButton(
                onPressed: () {

                  cart.addItem(product);

                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("Added to cart"),
                    ),
                  );

                },
                child: const Text("Add to Cart"),
              ),
            ),

            const SizedBox(height: 25),

            /// REVIEWS TITLE
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 15),
              child: Text(
                "Customer Reviews",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 10),

            /// REVIEW LIST
            if (product.reviews.isEmpty)
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 15),
                child: Text("No reviews yet"),
              )
            else
              Column(
                children: product.reviews.map((review) {
                  return ListTile(
                    leading: const Icon(Icons.person),
                    title: Text(review),
                  );
                }).toList(),
              ),

            const SizedBox(height: 20),

            /// ADD REVIEW BUTTON
            Center(
              child: ElevatedButton(
                onPressed: () {

                  final controller = TextEditingController();

                  showDialog(
                    context: context,
                    builder: (context) {

                      return AlertDialog(
                        title: const Text("Add Review"),

                        content: TextField(
                          controller: controller,
                          decoration: const InputDecoration(
                            hintText: "Write your review...",
                          ),
                        ),

                        actions: [

                          TextButton(
                            onPressed: () {

                              if (controller.text.isNotEmpty) {
                                addReview(controller.text);
                              }

                              Navigator.pop(context);

                            },
                            child: const Text("Submit"),
                          )

                        ],
                      );

                    },
                  );

                },
                child: const Text("Write a Review"),
              ),
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}