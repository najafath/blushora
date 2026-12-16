import 'package:flutter/material.dart';

class CartScreen extends StatelessWidget {
  final List<Map<String, String>> cartProducts;
  final Function(int) onRemove;

  const CartScreen({
    super.key,
    required this.cartProducts,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    return cartProducts.isEmpty
   ? const Center(
     child: Text('Your Cart is Empty'),
     )
     : ListView.builder(
    itemCount: cartProducts.length,
   itemBuilder: (context, index) {
    final product = cartProducts[index];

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
      onRemove(index);
        },
       icon: const Icon(
        Icons.delete,
      color: Colors.red,
     ),
     ),
      ),
     );
      },
    );
  }
}