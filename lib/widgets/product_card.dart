import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../data/products_provider.dart';
import '../screens/product_details_screen.dart';

class ProductCard extends StatelessWidget {
  final Map product;

  const ProductCard({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ProductsProvider>(context);
    final isFav = provider.isFavorite(product['_id']);
    final quantity = provider.cart[product['_id']] ?? 0;

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => ProductDetailsScreen(product: product),
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.grey[900],
          borderRadius: BorderRadius.circular(16),
        ),
        child: Stack(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // صورة المنتج
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                  child: Image.network(
                    product['imageCover'],
                    height: 140,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),

                // تفاصيل المنتج
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(10),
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
                            fontSize: 14,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '${product['price']} EGP',
                          style: const TextStyle(color: Colors.white70, fontSize: 13),
                        ),
                        const Spacer(),

                        // زر الإضافة أو التحكم في الكمية
                        quantity == 0
                            ? SizedBox(
                                width: double.infinity,
                                height: 32,
                                child: ElevatedButton(
                                  onPressed: () => provider.addToCart(product['_id']),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.white,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                  ),
                                  child: const Text(
                                    'Add to Cart',
                                    style: TextStyle(color: Colors.black, fontSize: 13),
                                  ),
                                ),
                              )
                            : Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  IconButton(
                                    onPressed: () => provider.decreaseQuantity(product['_id']),
                                    icon: const Icon(Icons.remove_circle, color: Colors.white, size: 22),
                                  ),
                                  Text(
                                    '$quantity',
                                    style: const TextStyle(color: Colors.white, fontSize: 15),
                                  ),
                                  IconButton(
                                    onPressed: () => provider.increaseQuantity(product['_id']),
                                    icon: const Icon(Icons.add_circle, color: Colors.white, size: 22),
                                  ),
                                ],
                              ),
                      ],
                    ),
                  ),
                ),
              ],
            ),

            // زر المفضلة فوق الصورة
            Positioned(
              top: 8,
              right: 8,
              child: IconButton(
                icon: Icon(
                  isFav ? Icons.favorite : Icons.favorite_border,
                  color: isFav ? Colors.red : Colors.white70,
                ),
                onPressed: () => provider.toggleFavorite(product['_id']),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
