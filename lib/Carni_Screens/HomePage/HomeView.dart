import 'package:carnikartapp/Core/Themes/AppText_Theme.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class Product {
  final String name;
  final String weightLabel;
  final String imageUrl;
  final double price;
  final double oldPrice;
  final double rating;
  final String deliveryTime;

  Product({
    required this.name,
    required this.weightLabel,
    required this.imageUrl,
    required this.price,
    required this.oldPrice,
    required this.rating,
    required this.deliveryTime,
  });
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Product> products = List.generate(
    6,
        (i) => Product(
      name: 'Chicken Boneless',
      weightLabel: '1KG',
      imageUrl: 'assets/images/chicken.png',
      price: 199 + i * 10,
      oldPrice: 600,
      rating: 4.3,
      deliveryTime: '20 - 25 Mins',
    ),
  );

  int selectedTab = 0;
  final Map<int, int> qty = {};

  @override
  void initState() {
    super.initState();
    for (int i = 0; i < products.length; i++) {
      qty[i] = 0;
    }
  }

  void incrementQty(int index) {
    setState(() {
      qty[index] = (qty[index] ?? 0) + 1;
    });
  }

  void decrementQty(int index) {
    setState(() {
      final v = (qty[index] ?? 0) - 1;
      qty[index] = v < 0 ? 0 : v;
    });
  }

  @override
  Widget build(BuildContext context) {
    final safe = MediaQuery.of(context).padding.top;
    return Scaffold(
      body: Column(
        children: [
          // ===== Header with background image =====
          Container(
            height: MediaQuery.of(context).size.height*0.35, // Increased height to show full image
            width: double.infinity,
            padding: EdgeInsets.only(top: safe, left: 16, right: 16, bottom: 20),
            decoration: BoxDecoration(
              image: DecorationImage(
                image: const AssetImage('assets/images/banner.png'),
                fit: BoxFit.cover,
              ),
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(18),
                bottomRight: Radius.circular(18),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                const Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SizedBox(width: 8),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Icon(Icons.location_on, color: Color(0xFFc20028)),
                              AppText(
                                'Your are in',
                                color: Colors.white,
                                fontWeight: FontWeight.w700,
                                fontSize: 16,
                              ),
                            ],
                          ),
                          SizedBox(height: 2),
                          AppText(
                            '  Pasumalai, Madurai-625004',
                            color: Colors.white70,
                            fontSize: 12,
                            fontWeight: FontWeight.w400,
                          ),
                        ],
                      ),
                    ),
                    CircleAvatar(
                      radius: 18,
                      backgroundColor: Colors.white,
                      child: Icon(Icons.person, color: Colors.grey),
                    ),
                  ],
                ),
                const SizedBox(height: 12),

                // === Search Bar ===
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  height: 44,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.search, color: Colors.grey),
                      const SizedBox(width: 8),
                      const Expanded(
                        child: TextField(
                          decoration: InputDecoration(
                            hintText: "Search For 'biryani Cut'",
                            border: InputBorder.none,
                            isDense: true,
                          ),
                        ),
                      ),
                      const Icon(Icons.filter_list, color: Colors.grey),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // ===== Main Body =====
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  const SizedBox(height: 12),

                  // Tabs
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: Row(
                      children: [
                        Expanded(
                          child: GestureDetector(
                            onTap: () => setState(() => selectedTab = 0),
                            child: Container(
                              padding: const EdgeInsets.symmetric(vertical: 12),
                              decoration: BoxDecoration(
                                color: selectedTab == 0 ? Colors.white : Colors.grey.shade200,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: selectedTab == 0 ? Colors.green : Colors.transparent,
                                ),
                              ),
                              child: Center(
                                child: Text(
                                  'Fast Delivery',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: selectedTab == 0 ? Colors.green : Colors.black87,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: GestureDetector(
                            onTap: () => setState(() => selectedTab = 1),
                            child: Container(
                              padding: const EdgeInsets.symmetric(vertical: 12),
                              decoration: BoxDecoration(
                                color: selectedTab == 1 ? Colors.white : Colors.grey.shade200,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: selectedTab == 1 ? Colors.green : Colors.transparent,
                                ),
                              ),
                              child: Center(
                                child: Text(
                                  'Under 50%OFF',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: selectedTab == 1 ? Colors.green : Colors.black87,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Section Title
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'Fast delivery',
                        style: Theme.of(context)
                            .textTheme
                            .titleLarge
                            ?.copyWith(fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),

                  const SizedBox(height: 12),

                  // ===== Product Cards =====
                  SizedBox(
                    height: 380,
                    child: ListView.separated(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      scrollDirection: Axis.horizontal,
                      itemCount: products.length,
                      separatorBuilder: (_, __) => const SizedBox(width: 12),
                      itemBuilder: (context, idx) {
                        final p = products[idx];
                        return Container(
                          width: MediaQuery.of(context).size.width * 0.5,


                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Stack(
                                children: [
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(12),
                                    child: Image.asset(
                                      p.imageUrl,
                                      fit: BoxFit.cover,
                                      height: 160,
                                      width: double.infinity,
                                    ),
                                  ),
                                  Positioned(
                                    right: 8,
                                    top: 8,
                                    child: Container(
                                      width: 30,
                                      height: 30,
                                      decoration: const BoxDecoration(
                                        color: Colors.white70,
                                        shape: BoxShape.circle,
                                      ),
                                      child: const Icon(Icons.favorite_border, size: 18),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 10),
                              AppText(
                                '${p.name} | ${p.weightLabel}',
                                fontWeight: FontWeight.w700,
                                color: Colors.black,
                                fontSize: 13,
                              ),
                              const SizedBox(height: 6),
                              Row(
                                children: [
                                  const Icon(Icons.timer_outlined, size: 14, color: Colors.grey),
                                  const SizedBox(width: 6),
                                  Text(p.deliveryTime,
                                      style: const TextStyle(color: Colors.grey, fontSize: 12)),
                                  const SizedBox(width: 12),
                                  const Icon(Icons.star, size: 14, color: Colors.black),
                                  const SizedBox(width: 4),
                                  Text('${p.rating}',
                                      style: const TextStyle(color: Colors.grey, fontSize: 12)),
                                ],
                              ),
                              const SizedBox(height: 10),
                              Row(
                                children: [
                                  Text(
                                    '₹${NumberFormat('#,###').format(p.price)}',
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16,
                                      color: Colors.green,
                                    ),
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    '₹${NumberFormat('#,###').format(p.oldPrice)}',
                                    style: const TextStyle(
                                      decoration: TextDecoration.lineThrough,
                                      color: Colors.grey,
                                      fontSize: 12,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 10),

                              // Add or Qty control
                              if ((qty[idx] ?? 0) == 0)
                                SizedBox(
                                  width: double.infinity,
                                  child: ElevatedButton(
                                    onPressed: () => incrementQty(idx),
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.black,
                                      padding:
                                      const EdgeInsets.symmetric(vertical: 14),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                    ),
                                    child: const Text(
                                      'Add',
                                      style: TextStyle(
                                          color: Colors.white,
                                          fontWeight: FontWeight.bold),
                                    ),
                                  ),
                                )
                              else
                                Container(
                                  width: double.infinity,
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 8, vertical: 6),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(10),
                                    color: Colors.black,
                                  ),
                                  child: Row(
                                    mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                    children: [
                                      GestureDetector(
                                        onTap: () => decrementQty(idx),
                                        child: const Icon(Icons.remove,
                                            color: Colors.white, size: 22),
                                      ),
                                      Text(
                                        '${qty[idx]}',
                                        style: const TextStyle(
                                            color: Colors.white,
                                            fontWeight: FontWeight.bold,
                                            fontSize: 16),
                                      ),
                                      GestureDetector(
                                        onTap: () => incrementQty(idx),
                                        child: const Icon(Icons.add,
                                            color: Colors.white, size: 22),
                                      ),
                                    ],
                                  ),
                                ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),

                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
