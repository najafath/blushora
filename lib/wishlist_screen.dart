
import 'package:flutter/material.dart';

// Wishlist screen

class WishlistScreen extends StatelessWidget {
  final List<Map<String, String>> wishlistProducts;
  final Function(Map<String, String>) onRemove;

  const WishlistScreen({
    super.key,
    required this.wishlistProducts,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) { 
    return Scaffold(
      appBar: AppBar(
        title: const Text('Wishlist'),
      ),
      body: wishlistProducts.isEmpty
          ? const Center(
              child: Text('Your Wishlist is Empty'),
            )
          : ListView.builder(
              itemCount: wishlistProducts.length,
              itemBuilder: (context, index) {
                final product = wishlistProducts[index];

                return Card(
                  child: ListTile(
                    leading: Image.network(
                      product['image']!,
                      width: 60,
                      errorBuilder: (context, error, stackTrace) {
                        return const Icon(Icons.image);
                      },
                    ),
                    title: Text(product['name']!),
                    subtitle: Text(product['price']!),
                    trailing: IconButton(
                      onPressed: () {
                        onRemove(product);
                      },
                      icon: const Icon(
                        Icons.favorite,
                        color: Colors.red,
                      ),
                    ),
                  ),
                );
              },
            ),
    );
  }
}
