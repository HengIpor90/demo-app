import 'package:flutter/material.dart';
import '../models/menu_item.dart';
// import '../services/cart_service.dart';
import 'item_detail_screen.dart';
import 'cart_screen.dart';
import 'orders_screen.dart';
import 'profile_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  late final List<Widget> _pages;

  @override
  void initState() {
    super.initState();
    _pages = [
      const MenuContent(),
      const CartScreen(),
      const OrdersScreen(),
      const ProfileScreen(),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("MarketingTech"),
        backgroundColor: Colors.orange[700],
        foregroundColor: Colors.white,
        centerTitle: true,
        elevation: 0,
      ),
      body: IndexedStack(
        index: _selectedIndex,
        children: _pages,
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() => _selectedIndex = index);
        },
        selectedItemColor: Colors.orange[700],
        unselectedItemColor: Colors.grey[600],
        backgroundColor: Colors.white,
        type: BottomNavigationBarType.fixed,
        elevation: 8,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_cart), label: 'Cart'),
          BottomNavigationBarItem(icon: Icon(Icons.receipt_long), label: 'Orders'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}

// ────────────────────────────────────────────────
// Extracted menu content (prevents rebuild issues)
// ────────────────────────────────────────────────
class MenuContent extends StatefulWidget {
  const MenuContent({super.key});

  @override
  State<MenuContent> createState() => _MenuContentState();
}

class _MenuContentState extends State<MenuContent> {
  int _catIndex = 0;

  final List<String> _categories = [
    'All',
    'Premium Café',
    'Matcha',
    'Drinks',
    'Dessert',
  ];

  final List<MenuItem> _products = [
    MenuItem(
      name: "Café Latte",
      price: "4.50",
      imageUrl: "https://images.unsplash.com/photo-1512568400610-62da28bc8a13?w=400",
      category: "Premium Café",
      characteristics: ["Creamy milk foam", "Balanced espresso", "Smooth finish"],
    ),
    MenuItem(
      name: "Caramel Macchiato",
      price: "5.20",
      imageUrl: "https://images.unsplash.com/photo-1541167762477-4b6f95a3a0f9?w=400",
      category: "Premium Café",
      isVip: true,
      characteristics: ["Rich caramel drizzle", "Layered flavor", "Sweet & bold"],
    ),
    MenuItem(
      name: "Classic Matcha Latte",
      price: "5.00",
      imageUrl: "https://images.unsplash.com/photo-1582793988951-9aed5509eb97?w=400",
      category: "Matcha",
      characteristics: ["Ceremonial-grade", "Rich umami", "Antioxidants", "Calming", "Velvety"],
    ),
    MenuItem(
      name: "Iced Matcha",
      price: "4.80",
      imageUrl: "https://images.unsplash.com/photo-1622484212850-eb596d4edc88?w=400",
      category: "Matcha",
      characteristics: ["Refreshing", "Smooth", "Energizing yet relaxing", "Bright green"],
    ),
    MenuItem(
      name: "Premium Ceremonial Matcha",
      price: "6.50",
      imageUrl: "https://images.unsplash.com/photo-1558160074-4d7d8bdf4256?w=400",
      category: "Matcha",
      isVip: true,
      characteristics: ["First-harvest", "Intense umami", "No bitterness", "High catechins"],
    ),
    MenuItem(
      name: "Iced Americano",
      price: "3.90",
      imageUrl: "https://images.unsplash.com/photo-1517959105821-eaf2591984ca?w=400",
      category: "Drinks",
      characteristics: ["Bold & clean", "Low calorie", "Double shot option"],
    ),
  ];

  List<MenuItem> get _filteredProducts {
    if (_catIndex == 0) return _products;
    final selectedCategory = _categories[_catIndex];
    return _products.where((p) => p.category == selectedCategory).toList();
  }

  @override
  Widget build(BuildContext context) {
    // Debug print - remove later
    print("MenuContent → category index: $_catIndex | visible items: ${_filteredProducts.length}");

    return Column(
      children: [
        // Search bar
        Padding(
          padding: const EdgeInsets.all(16),
          child: TextField(
            decoration: InputDecoration(
              hintText: "Search for drink and food...",
              prefixIcon: const Icon(Icons.search),
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(30),
                borderSide: BorderSide.none,
              ),
              contentPadding: const EdgeInsets.symmetric(vertical: 0),
            ),
          ),
        ),

        // Category chips (horizontal scroll)
        SizedBox(
          height: 48,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            itemCount: _categories.length,
            itemBuilder: (context, index) {
              final isSelected = _catIndex == index;
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 6),
                child: ChoiceChip(
                  label: Text(_categories[index]),
                  selected: isSelected,
                  onSelected: (selected) {
                    if (selected) {
                      setState(() => _catIndex = index);
                    }
                  },
                  selectedColor: Colors.orange[700],
                  backgroundColor: Colors.orange[50],
                  labelStyle: TextStyle(
                    color: isSelected ? Colors.white : Colors.orange[900],
                    fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                  ),
                  elevation: isSelected ? 2 : 0,
                ),
              );
            },
          ),
        ),

        const SizedBox(height: 8),

        // Menu grid
        Expanded(
          child: _filteredProducts.isEmpty
              ? const Center(
                  child: Text(
                    "No items in this category",
                    style: TextStyle(fontSize: 18, color: Colors.grey),
                  ),
                )
              : GridView.builder(
                  padding: const EdgeInsets.all(16),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 0.72, // ← adjusted for better card proportion
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                  ),
                  itemCount: _filteredProducts.length,
                  itemBuilder: (context, index) {
                    final item = _filteredProducts[index];
                    return GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => ItemDetailScreen(item: item),
                          ),
                        );
                      },
                      child: Card(
                        elevation: 3,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                        clipBehavior: Clip.antiAlias,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Image.network(
                              item.imageUrl,
                              height: 140,
                              width: double.infinity,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) => Container(
                                height: 140,
                                color: Colors.grey[300],
                                child: const Icon(Icons.local_cafe, size: 60, color: Colors.orange),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(12),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    item.name,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w600,
                                      fontSize: 15,
                                    ),
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  const SizedBox(height: 6),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        "\$${item.price}",
                                        style: TextStyle(
                                          color: Colors.orange[800],
                                          fontWeight: FontWeight.bold,
                                          fontSize: 16,
                                        ),
                                      ),
                                      if (item.isVip)
                                        const Icon(Icons.star, color: Colors.amber, size: 20),
                                    ],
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
        ),
      ],
    );
  }
}