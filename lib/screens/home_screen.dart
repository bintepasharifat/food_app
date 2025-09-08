import 'package:flutter/material.dart';
import '../widgets/category_item.dart';
import '../widgets/restaurant_card.dart';
import 'package:google_fonts/google_fonts.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFFFFF),

      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const UserAccountsDrawerHeader(
              decoration: BoxDecoration(color: Colors.black87),
              accountName: Text("Rifat User"),
              accountEmail: Text("bintepasharifat@gmail.com"),
              currentAccountPicture: CircleAvatar(
                backgroundColor: Colors.white,
                child: Icon(Icons.person, size: 40, color: Colors.black87),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.home),
              title: const Text("Home"),
              onTap: () {
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.person),
              title: const Text("Profile"),
              onTap: () {
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.settings),
              title: const Text("Settings"),
              onTap: () {
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.logout),
              title: const Text("Logout"),
              onTap: () {
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),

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
                      Builder(
                        builder: (context) => GestureDetector(
                          onTap: () {
                            Scaffold.of(context).openDrawer();
                          },
                          child: Container(
                            width: 45,
                            height: 45,
                            decoration: BoxDecoration(
                              color: Colors.grey.shade200,
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: const Color(0xFFECF0F4),
                              ),
                            ),
                            child: const Icon(
                              Icons.menu,
                              size: 22,

                              color: Colors.black87,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 26),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "DELIVER TO",
                            style: GoogleFonts.sen(
                              color: Color(0xFFFC6E2A),
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                              fontStyle: FontStyle.normal,
                            ),
                          ),
                          Row(
                            children: [
                              Text(
                                "Halal Lab office ",
                                style: GoogleFonts.sen(
                                  color: Color(0xFF676767),
                                  fontWeight: FontWeight.w400,
                                  fontSize: 14,
                                  fontStyle: FontStyle.normal,
                                ),
                              ),
                              Icon(
                                Icons.arrow_drop_down,
                                color: Colors.black54,
                              ),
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
                        child: const Icon(
                          Icons.shopping_bag_outlined,
                          color: Colors.white,
                        ),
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

              const SizedBox(height: 30),
              RichText(
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                text: TextSpan(
                  text: 'Hey Halal, ',
                  style: GoogleFonts.sen(
                    color: Color(0xFF1E1D1D),
                    fontSize: 16,
                    fontStyle: FontStyle.normal,
                    fontWeight: FontWeight.w400,
                  ),

                  children: <TextSpan>[
                    TextSpan(
                      text: 'Good Afternoon!',
                      style: GoogleFonts.sen(
                        color: Color(0xFF1E1D1D),
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        fontStyle: FontStyle.normal,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              // ✅ Search Box
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                decoration: BoxDecoration(
                  color: Color(0xFFF6F6F6),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const TextField(
                  decoration: InputDecoration(
                    hintText: "Search dishes, restaurants",
                    border: InputBorder.none,
                    icon: Icon(
                      Icons.search,
                      weight: 15,
                      color: Color(0xFFA0A5BA),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 32),

              // ✅ All Categories
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "All Categories",
                    style: GoogleFonts.sen(
                      color: Color(0xFF32343E),
                      fontSize: 20,
                      fontWeight: FontWeight.w400,
                      fontStyle: FontStyle.normal,
                    ),
                  ),
                  Row(
                    children: [
                      Text(
                        "See All",
                        style: GoogleFonts.sen(
                          fontSize: 16,
                          color: Color(0xFF333333),
                          fontWeight: FontWeight.w400,
                          fontStyle: FontStyle.normal,
                        ),
                      ),
                      SizedBox(width: 5, height: 10),
                      Icon(
                        Icons.arrow_forward_ios,
                        size: 14,
                        color: Color(0xFFA0A5BA),
                      ),
                    ],
                  ),
                ],
              ),

              const SizedBox(height: 20),

              // ✅ Category Scroll
              SizedBox(
                height: 60,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    CategoryItem(
                      icon: Icons.local_fire_department,
                      label: "All",

                      color: Colors.white,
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

              const SizedBox(height: 32),

              // ✅ Open Restaurants
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Text(
                    "Open Restaurants",
                    style: TextStyle(
                      color: Color(0xFF32343E),
                      fontSize: 20,
                      fontWeight: FontWeight.w400,
                      fontStyle: FontStyle.normal,
                    ),
                  ),
                  Row(
                    children: [
                      Text(
                        "See All",
                        style: TextStyle(
                          fontSize: 16,
                          color: Color(0xFF333333),
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      SizedBox(width: 5),
                      Icon(
                        Icons.arrow_forward_ios,
                        size: 14,
                        color: Color(0xFFA0A5BA),
                      ),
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
