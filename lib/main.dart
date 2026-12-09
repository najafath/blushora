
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
      'image':
          'https://m.media-amazon.com/images/I/61tJL%2BqobfL.jpg',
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
          : Center(
              child: Text(
                ['Home', 'Wishlist', 'Cart', 'Profile'][selectedIndex],
                style: const TextStyle(fontSize: 24),
              ),
            ),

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

 