import 'dart:convert';
import 'package:b2c_comm_app/screens/category_screen.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../widgets/category_card.dart';
import '../widgets/product_card.dart';


class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late Future<List<dynamic>> productsFuture;

  @override
  void initState() {
    super.initState();
    productsFuture = fetchProducts();
  }

  Future<List<dynamic>> fetchProducts() async {
    final response = await http.get(Uri.parse("http://10.0.2.2:8002/products"));
    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception("Failed to load products");
    }
  }

  void _navigateToCategory(BuildContext context, String category, List<dynamic> products) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => CategoryPage(category: category, products: products),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          // HEADER
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(16, 50, 16, 20),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFFFF6B00), Color(0xFFFF9E00)],
              ),
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(25)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text("Delivering to", style: TextStyle(color: Colors.white70)),
                const SizedBox(height: 5),
                const Text(
                  "Your Location",
                  style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 20),
                TextField(
                  decoration: InputDecoration(
                    hintText: "Search products...",
                    filled: true,
                    fillColor: Colors.white,
                    prefixIcon: const Icon(Icons.search),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // SCROLLABLE CONTENT
          Expanded(
            child: SingleChildScrollView(
              child: FutureBuilder<List<dynamic>>(
                future: productsFuture,
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: Padding(padding: EdgeInsets.all(40), child: CircularProgressIndicator()));
                  }
                  if (snapshot.hasError || !snapshot.hasData) {
                    return const Center(child: Padding(padding: EdgeInsets.all(40), child: Text("Error loading products")));
                  }

                  final products = snapshot.data!;

                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Padding(
                        padding: EdgeInsets.fromLTRB(16, 20, 16, 10),
                        child: Text("Categories", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                      ),

                      // CATEGORY ROW
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Row(
                          children: [
                            Expanded(child: CategoryCard(title: "Fruits", icon: Icons.apple, onTap: () => _navigateToCategory(context, "Fruits", products))),
                            const SizedBox(width: 8),
                            Expanded(child: CategoryCard(title: "Vegetables", icon: Icons.eco, onTap: () => _navigateToCategory(context, "Vegetables", products))),
                            const SizedBox(width: 8),
                            Expanded(child: CategoryCard(title: "Dairy", icon: Icons.local_drink, onTap: () => _navigateToCategory(context, "Dairy", products))),
                            const SizedBox(width: 8),
                            Expanded(child: CategoryCard(title: "Snacks", icon: Icons.fastfood, onTap: () => _navigateToCategory(context, "Snacks", products))),
                          ],
                        ),
                      ),

                      const Padding(
                        padding: EdgeInsets.fromLTRB(16, 25, 16, 10),
                        child: Text("Popular Products", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                      ),

                      GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        itemCount: products.length,
                        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 12,
                          mainAxisSpacing: 12,
                          childAspectRatio: 0.75,
                        ),
                        itemBuilder: (context, index) {
                          final product = products[index];
                          return ProductCard(
                            name: product["name"] ?? "No Name",
                            price: (product["price"] ?? 0).toDouble(),
                            imageUrl: product["image_url"] ?? "https://via.placeholder.com/150",
                          );
                        },
                      ),
                      const SizedBox(height: 20),
                    ],
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}