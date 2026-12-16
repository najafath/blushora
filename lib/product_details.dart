
import 'package:flutter/material.dart';

// PRODUCT DETAILS SCREEN

class ProductDetails extends StatelessWidget {
  final Map<String, String> product;
  final Function(Map<String, String>) onAddToCart;

  const ProductDetails({
    super.key,
    required this.product,
    required this.onAddToCart,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('BLUSHORA'),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(
              product['image']!,
              height: 300,
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return const SizedBox(
                  height: 300,
                  child: Center(
                    child: Icon(Icons.image, size: 50),
                  ),
                );
              },
            ),

            const SizedBox(height: 20),

            Text(
              product['name']!,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            Text(
              product['price']!,
              style: const TextStyle(
                fontSize: 20,
                color: Color(0xFFB76E79),
              ),
            ),

            const SizedBox(height: 15),

            const Text(
              'Explore your beauty with Blushora. '
              'Discover your favourite beauty products.',
            ),

            const Spacer(),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  onAddToCart(product);
                  Navigator.pop(context);
                },
                child: const Text('Add to Cart'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
