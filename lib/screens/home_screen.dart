import 'package:flutter/material.dart';
import '../widgets/category_item.dart';
import '../widgets/restaurant_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ✅ Top Bar
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Left: Menu + Location
                  Row(
                    children: [
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: Colors.grey.shade200,
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.grey.shade300),
                        ),
                        child: const Icon(Icons.menu,
                            size: 22, color: Colors.black87),
                      ),
                      const SizedBox(width: 8),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text(
                            "DELIVER TO",
                            style: TextStyle(fontSize: 12, color: Colors.red),
                          ),
                          Row(
                            children: [
                              Text(
                                "Halal Lab office ",
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black87,
                                ),
                              ),
                              Icon(Icons.arrow_drop_down, color: Colors.black54),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),

                  // Right: Cart with notification
                  Stack(
                    clipBehavior: Clip.none,
                    children: [
                      Container(
                        width: 40,
                        height: 40,
                        decoration: const BoxDecoration(
                          color: Colors.black87,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.shopping_bag_outlined,
                            color: Colors.white),
                      ),
                      Positioned(
                        top: -2,
                        right: -2,
                        child: Container(
                          padding: const EdgeInsets.all(4),
                          decoration: const BoxDecoration(
                            color: Colors.red,
                            shape: BoxShape.circle,
                          ),
                          child: const Text(
                            "2",
                            style: TextStyle(fontSize: 10, color: Colors.white),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),

              const SizedBox(height: 16),

              // ✅ Greeting Text
              const Text(
                "Hey Halal, Good Afternoon!",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
              ),

              const SizedBox(height: 16),

              // ✅ Search Box
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                decoration: BoxDecoration(
                  color: Colors.grey.shade200,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const TextField(
                  decoration: InputDecoration(
                    hintText: "Search dishes, restaurants",
                    border: InputBorder.none,
                    icon: Icon(Icons.search, color: Colors.black54),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // ✅ All Categories
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Text(
                    "All Categories",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  Row(
                    children: [
                      Text(
                        "See All",
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.black54,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      SizedBox(width: 4),
                      Icon(Icons.arrow_forward_ios,
                          size: 14, color: Colors.black54),
                    ],
                  ),
                ],
              ),

              const SizedBox(height: 12),

              // ✅ Category Scroll
              SizedBox(
                height: 60,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: const [
                    CategoryItem(
                      icon: Icons.local_fire_department,
                      label: "All",
                      color: Colors.orange,
                      isAll: true,
                    ),
                    CategoryItem(
                      icon: Icons.fastfood,
                      label: "Hot Dog",
                      color: Colors.pink,
                    ),
                    CategoryItem(
                      icon: Icons.lunch_dining,
                      label: "Burger",
                      color: Colors.amber,
                    ),
                    CategoryItem(
                      icon: Icons.local_pizza,
                      label: "Pizza",
                      color: Colors.redAccent,
                    ),
                    CategoryItem(
                      icon: Icons.rice_bowl,
                      label: "Rice",
                      color: Colors.green,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // ✅ Open Restaurants
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Text(
                    "Open Restaurants",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  Row(
                    children: [
                      Text(
                        "See All",
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.black54,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      SizedBox(width: 4),
                      Icon(Icons.arrow_forward_ios,
                          size: 14, color: Colors.black54),
                    ],
                  ),
                ],
              ),

              const SizedBox(height: 12),

              // ✅ Restaurant List
              const RestaurantCard(
                image:
                    "https://images.unsplash.com/photo-1504674900247-0877df9cc836",
                name: "Rose Garden Restaurant",
                tags: "Burger · Chicken · Riche · Wings",
                rating: "4.7",
                delivery: "Free",
                time: "20 min",
              ),
              SizedBox(height: 16),
              RestaurantCard(
                image:
                    "https://images.unsplash.com/photo-1546069901-ba9599a7e63c",
                name: "Healthy Green Bowl",
                tags: "Salad · Vegan · Fresh",
                rating: "4.8",
                delivery: "\$2",
                time: "15 min",
              ),
              SizedBox(height: 16),
              RestaurantCard(
                image:
                    "https://images.unsplash.com/photo-1551782450-17144efb9c50",
                name: "Burger Queen",
                tags: "Burger · Fries · Drinks",
                rating: "4.5",
                delivery: "Free",
                time: "25 min",
              ),
            ],
          ),
        ),
      ),
    );
  }
}
