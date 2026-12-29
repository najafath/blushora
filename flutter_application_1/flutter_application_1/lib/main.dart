
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: WhatsAppScreen(),
    );
  }
}

class WhatsAppScreen extends StatefulWidget {
  const WhatsAppScreen({super.key});

  @override
  State<WhatsAppScreen> createState() => _WhatsAppScreenState();
}

class _WhatsAppScreenState extends State<WhatsAppScreen> {

  int selectedIndex = 0;

  final List<String> filters = [
    'All',
    'Unread 6',
    'Favorites',
    'Groups 2',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
  backgroundColor: const Color(0xFF0B0B0B),

   body: SafeArea(
   child: Padding(
          padding: const EdgeInsets.all(20),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              // Chats Heading
  const Text(
  'Chats',
   style: TextStyle(
     color: Colors.white,
     fontSize: 48,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 30),

              // Search Bar
              Container(
                height: 75,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                decoration: BoxDecoration(
                  color: const Color(0xFF242424),
                  borderRadius: BorderRadius.circular(40),
                ),

                child: const Row(
                  children: [
                    Icon(
                      Icons.search,
                      color: Colors.grey,
                      size: 35,
                    ),

                    SizedBox(width: 20),

                    Text(
                      'Ask Meta AI or Search',
                      style: TextStyle(
                        color: Colors.grey,
                        fontSize: 20,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 40),

              // Filter Buttons
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,

                child: Row(
                  children: List.generate(
                    filters.length,
                    (index) {

                      bool isSelected = selectedIndex == index;

                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            selectedIndex = index;
                          });
                        },

                        child: Container(
                          margin: const EdgeInsets.only(right: 15),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 25,
                            vertical: 15,
                          ),

                          decoration: BoxDecoration(
                            color: isSelected
                                ? const Color(0xFF103C2D)
                                : const Color(0xFF191919),

                            borderRadius: BorderRadius.circular(40),

                            border: Border.all(
                              color: isSelected
                                  ? const Color(0xFF315B4C)
                                  : Colors.grey.shade800,
                            ),
                          ),

                          child: Text(
                            filters[index],
                            style: TextStyle(
                              color: isSelected
                                  ? const Color(0xFFD5F7D7)
                                  : Colors.grey,
                              fontSize: 22,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
