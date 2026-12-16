import 'package:flutter/material.dart';

void main() {
  runApp(const BlushoraApp());
}

class BlushoraApp extends StatelessWidget {
  const BlushoraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Blushora',
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedIndex = 0;

  List<Map<String, String>> cartProducts = [];
  List<Map<String, String>> wishlistProducts = [];

  final List<Map<String, String>> products = [
    {
      'name': 'Beauty Essential 01',
      'price': '₹499',
      'image':
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTYW3igdScLIDNYh5FFuYCwSJAWZIyU7lXddiq1ZLUxsw&s=10',
    },
    {
      'name': 'Foundation',
      'price': '₹699',
      'image': 'https://m.media-amazon.com/images/I/61tJL%2BqobfL.jpg',
    },
    {
      'name': 'Makeup Kit',
      'price': '₹599',
      'image':
          'https://images.lifestyleasia.com/wp-content/uploads/sites/7/2024/09/27020116/IMG_6390.jpeg',
    },
    {
      'name': 'Beauty Essential 04',
      'price': '₹699',
      'image':
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTEqW4iuggH8z7YMzA-0D4khCdVJ6ui7hv5W_8pbsc4lQ&s=10',
    },
  ];

  final List<String> categories = [
    'All',
    'Makeup',
    'Skincare',
    'Lip Care',
    'Eyes',
  ];

  void addToCart(Map<String, String> product) {
    setState(() {
      cartProducts.add(product);
    });
  }

  void toggleWishlist(Map<String, String> product) {
    setState(() {
      if (wishlistProducts.any(
          (item) => item['name'] == product['name'])) {
        wishlistProducts.removeWhere(
            (item) => item['name'] == product['name']);
      } else {
        wishlistProducts.add(product);
      }
    });
  }

  void removeFromCart(int index) {
    setState(() {
      cartProducts.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0D3E5),

      appBar: AppBar(
        title: const Text('BLUSHORA'),
        centerTitle: true,
        backgroundColor: const Color(0xFFFFFAF8),
      ),

      body: selectedIndex == 0
          ? homePage()
          : selectedIndex == 1
    ? WishlistScreen(
    wishlistProducts: wishlistProducts,
                  onRemove: toggleWishlist,
                )
  : selectedIndex == 2
       ? CartScreen(
                      cartProducts: cartProducts,
               onRemove: removeFromCart,
                    )
                  : const ProfileScreen(),
 bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,
        selectedItemColor: const Color(0xFFB76E79),
        onTap: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
            label: 'Wishlist',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart),
            label: 'Cart',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }

  Widget homePage() {
 return SingleChildScrollView(
  padding: const EdgeInsets.all(16),
  child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
     children: [
          const Text(
    'Find Your Beauty',
            style: TextStyle(
              fontSize: 25,
              fontWeight: FontWeight.bold,
            ),
          ),
   const SizedBox(height: 15),

    const TextField(
    decoration: InputDecoration(
     prefixIcon: Icon(Icons.search),
              filled: true,
         fillColor: Colors.white,
  border: OutlineInputBorder(),
            ),
          ),

          const SizedBox(height: 20),

          ClipRRect(
            borderRadius: BorderRadius.circular(15),
            child: Image.network(
              'https://images.unsplash.com/photo-1653784097013-786a8965ea3b?auto=format&fit=crop&fm=jpg&ixid=NHwxMjA3fDA%3D&ixlib=rb-4.1.0&q=60&w=3000',
              height: 170,
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  height: 170,
                  color: Colors.white,
                  child: const Icon(Icons.image, size: 40),
                );
              },
            ),
          ),

  const SizedBox(height: 20),

 const Text(
 'Categories',
   style: TextStyle(
   fontSize: 20,
    fontWeight: FontWeight.bold,
      ),
       ),

          const SizedBox(height: 10),

   SizedBox(
    height: 40,
   child: ListView.builder(
 scrollDirection: Axis.horizontal,
 itemCount: categories.length,
 itemBuilder: (context, index) {
 return Padding(
  padding: const EdgeInsets.only(right: 10),
   child: Chip(
  label: Text(categories[index]),
 backgroundColor: Colors.white,
 ),
  );
   },
   ),
    ),

          const SizedBox(height: 20),

          const Text(
            'Popular Products',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 15),

  GridView.builder(
   shrinkWrap: true,
  physics: const NeverScrollableScrollPhysics(),
 itemCount: products.length,
 gridDelegate:
  const SliverGridDelegateWithFixedCrossAxisCount(
   crossAxisCount: 2,
  crossAxisSpacing: 12,
   mainAxisSpacing: 12,
   childAspectRatio: 0.7,
   ),
   itemBuilder: (context, index) {
 final product = products[index];

  bool isWishlisted = wishlistProducts.any(
     (item) => item['name'] == product['name'],
              );

    return GestureDetector(
    onTap: () {
      Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ProductDetails(
                        product: product,
                        onAddToCart: addToCart,
                      ),
                    ),
                  );
                },
     child: Card(
       color: Colors.white,
         child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
           children: [
              Expanded(
        child: Stack(
         children: [
         Image.network(
        product['image']!,
          width: double.infinity,
                     height: double.infinity,
                              fit: BoxFit.cover,
                              errorBuilder:
                                  (context, error, stackTrace) {
                                return const Center(
                                  child: Icon(Icons.image, size: 40),
                                );
                              },
                            ),

                            Positioned(
                              top: 5,
                              right: 5,
                              child: IconButton(
                                onPressed: () {
                                  toggleWishlist(product);
                                },
                                icon: Icon(
                                  isWishlisted
                                      ? Icons.favorite
                                      : Icons.favorite_border,
                                  color: Colors.red,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      Padding(
                        padding: const EdgeInsets.all(8),
                        child: Column(
                          crossAxisAlignment:
                              CrossAxisAlignment.start,
                          children: [
                            Text(
                              product['name']!,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),

                            const SizedBox(height: 5),

                            Text(
                              product['price']!,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Color(0xFFB76E79),
            ),
             ),
             ],
              ),
               ),
                ],
                ),
                ),
              );
             },
             ),
           ],
             ),
          );
        }
       }

// product details screen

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

// CART SCREEN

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

// WISHLIST SCREEN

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
    return wishlistProducts.isEmpty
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
          );
  }
}

// PROFILE SCREEN

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
   return SingleChildScrollView(
   padding: const EdgeInsets.symmetric(horizontal: 29),
   child: Column(
   crossAxisAlignment: CrossAxisAlignment.start,
   children: [
    const SizedBox(height: 30),

     Center(
    child: Column(
     children: [
    const CircleAvatar(
     radius: 55,
     backgroundImage:
    AssetImage('assets/images/naja.jpeg'),
    ),

        const SizedBox(height: 20),

            const Text(
           "Fathima Naja KM",
           style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 25),

          const Text(
            "About Me",
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 8),

          const Text(
            "I am Fathima Naja KM. I have completed Plus Two "
            "and currently learning Flutter Development at Dewroute.",
            style: TextStyle(fontSize: 15),
          ),

          const SizedBox(height: 25),

          const Text(
            "My Skills",
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 10),

          const Text("HTML"),
          const Text("CSS"),
          const Text("JavaScript"),
          const Text("Flutter"),
          const Text("Dart"),
        ],
 ),
  );
 }
}
