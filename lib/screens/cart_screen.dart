import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/cart_provider.dart';
import '../services/order_service.dart';
import 'order_success_screen.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {

    final cart = Provider.of<CartProvider>(context);
    final orderService = OrderService();

    if (cart.items.isEmpty) {
      return Scaffold(
        appBar: AppBar(
          title: const Text("Your Cart"),
        ),
        body: const Center(
          child: Text(
            "Your cart is empty",
            style: TextStyle(fontSize: 18),
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text("Your Cart"),
      ),

      body: Column(
        children: [

          /// TOTAL CARD
          Card(
            margin: const EdgeInsets.all(15),
            child: Padding(
              padding: const EdgeInsets.all(10),

              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [

                  const Text(
                    "Total",
                    style: TextStyle(fontSize: 20),
                  ),

                  Chip(
                    label: Text(
                      "\$${cart.totalAmount.toStringAsFixed(2)}",
                      style: const TextStyle(color: Colors.white),
                    ),
                    backgroundColor: Colors.green,
                  ),

                  ElevatedButton(
                    onPressed: () async {

                      await orderService.addOrder(cart.totalAmount);

                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const OrderSuccessScreen(),
                        ),
                      );

                    },
                    child: const Text("CHECKOUT"),
                  ),
                ],
              ),
            ),
          ),

          /// CART ITEMS
          Expanded(
            child: ListView.builder(
              itemCount: cart.items.length,
              itemBuilder: (ctx, i) {

                final item = cart.items.values.toList()[i];

                return ListTile(
                  title: Text(item.title),

                  subtitle: Text(
                    "Total: \$${(item.price * item.quantity).toStringAsFixed(2)}",
                  ),

                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [

                      IconButton(
                        icon: const Icon(Icons.remove),
                        onPressed: () {
                          cart.decreaseQuantity(item.id);
                        },
                      ),

                      Text("${item.quantity}"),

                      IconButton(
                        icon: const Icon(Icons.add),
                        onPressed: () {
                          cart.increaseQuantity(item.id);
                        },
                      ),

                      IconButton(
                        icon: const Icon(Icons.delete, color: Colors.red),
                        onPressed: () {
                          cart.removeItem(item.id);
                        },
                      ),

                    ],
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