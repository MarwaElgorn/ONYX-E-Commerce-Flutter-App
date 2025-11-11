import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../data/products_provider.dart';
import 'product_details_screen.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ProductsProvider>(context);
    final favs = provider.favorites.toList();

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text('Favorites'),
        backgroundColor: Colors.black,
        centerTitle: true,
      ),
      body: favs.isEmpty
          ? const Center(
              child: Text(
                'No favorites yet',
                style: TextStyle(color: Colors.white70, fontSize: 16),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(10),
              itemCount: favs.length,
              itemBuilder: (context, index) {
                final id = favs[index];
                final product = provider.products.firstWhere(
                  (p) => p['_id'] == id,
                  orElse: () => {},
                );

                if (product.isEmpty) return const SizedBox();

                final inCart = provider.cart.containsKey(id);
                final quantity = provider.cart[id] ?? 0;

                return Container(
                  margin: const EdgeInsets.symmetric(vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.grey[900],
                    borderRadius: BorderRadius.circular(12),
                  ),
                  padding: const EdgeInsets.all(10),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      // صورة المنتج
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.network(
                          product['imageCover'],
                          width: 70,
                          height: 70,
                          fit: BoxFit.cover,
                        ),
                      ),

                      const SizedBox(width: 10),

                   
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              product['title'],
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 15,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              '${product['price']} EGP',
                              style: const TextStyle(
                                  color: Colors.white70, fontSize: 14),
                            ),
                          ],
                        ),
                      ),

                 
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          if (!inCart)
                            SizedBox(
                              height: 32,
                              child: ElevatedButton(
                                onPressed: () => provider.addToCart(id),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.white,
                                  foregroundColor: Colors.black,
                                  padding:
                                      const EdgeInsets.symmetric(horizontal: 10),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                ),
                                child: const Text(
                                  'Add',
                                  style: TextStyle(fontSize: 12),
                                ),
                              ),
                            )
                          else
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                IconButton(
                                  onPressed: () =>
                                      provider.decreaseQuantity(id),
                                  icon: const Icon(Icons.remove_circle,
                                      color: Colors.white, size: 22),
                                ),
                                Text(
                                  '$quantity',
                                  style: const TextStyle(
                                      color: Colors.white, fontSize: 15),
                                ),
                                IconButton(
                                  onPressed: () =>
                                      provider.increaseQuantity(id),
                                  icon: const Icon(Icons.add_circle,
                                      color: Colors.white, size: 22),
                                ),
                              ],
                            ),
                          IconButton(
                            onPressed: () => provider.toggleFavorite(id),
                            icon: const Icon(Icons.delete,
                                color: Colors.redAccent, size: 22),
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              },
            ),
    );
  }
}
