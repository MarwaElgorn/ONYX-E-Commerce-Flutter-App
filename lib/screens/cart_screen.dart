import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../data/products_provider.dart';
import 'order_success_screen.dart';
import 'package:flutter_animate/flutter_animate.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ProductsProvider>(context);
    final cartEntries = provider.cart.entries.toList();

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text('Cart'),
        centerTitle: true,
        backgroundColor: Colors.black,
      ),
      body: provider.cart.isEmpty
          ? const Center(
              child: Text(
                'Your cart is empty',
                style: TextStyle(color: Colors.white70),
              ),
            )
          : Column(
              children: [
            
                Expanded(
                  child: ListView.builder(
                    itemCount: cartEntries.length,
                    itemBuilder: (context, index) {
                      final id = cartEntries[index].key;
                      final quantity = cartEntries[index].value;
                      final product = provider.products.firstWhere(
                        (p) => p['_id'] == id,
                        orElse: () => {},
                      );

                      final price = product['price'] ?? 0;
                      final totalPrice = (price * quantity).toStringAsFixed(2);

                      return ListTile(
                        leading: product['imageCover'] != null
                            ? Image.network(
                                product['imageCover'],
                                width: 56,
                                height: 56,
                                fit: BoxFit.cover,
                              )
                            : const SizedBox(width: 56, height: 56),
                        title: Text(
                          product['title'] ?? 'Unknown Product',
                          style: const TextStyle(
                              color: Colors.white, fontWeight: FontWeight.bold),
                        ),
                        subtitle: Text(
                          "$totalPrice EGP",
                          style: const TextStyle(color: Colors.white70),
                        ),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              onPressed: () => provider.decreaseQuantity(id),
                              icon: const Icon(Icons.remove_circle,
                                  color: Colors.white70),
                            ),
                            Text(
                              '$quantity',
                              style: const TextStyle(
                                  color: Colors.white, fontSize: 16),
                            ),
                            IconButton(
                              onPressed: () => provider.increaseQuantity(id),
                              icon: const Icon(Icons.add_circle,
                                  color: Colors.white),
                            ),
                            IconButton(
                              onPressed: () => provider.deleteFromCart(id),
                              icon:
                                  const Icon(Icons.delete, color: Colors.red),
                            ),
                          ],
                        ),
                      ).animate().fadeIn(duration: 300.ms).slideX(begin: 0.1);
                    },
                  ),
                ),

                // المجموع الكلي وزر تأكيد الطلب
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                  decoration: const BoxDecoration(
                    color: Colors.black,
                    border: Border(
                      top: BorderSide(color: Colors.white12),
                    ),
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Total:',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Text(
                            '${provider.cartTotalPrice.toStringAsFixed(2)} EGP',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      ElevatedButton(
                        onPressed: () {
                          provider.clearCart();
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const OrderSuccessScreen(),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 80, vertical: 14),
                        ),
                        child: const Text(
                          'Place Order',
                          style:
                              TextStyle(color: Colors.black, fontSize: 16),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}
