import 'package:flutter/material.dart';
import '../widgets/product_card.dart';

class CategoryPage extends StatelessWidget {
  final String category;
  final List<dynamic> products;

  const CategoryPage({
    super.key,
    required this.category,
    required this.products,
  });

  @override
  Widget build(BuildContext context) {
    // Filter products by category
    final categoryProducts =
        products.where((p) => p["category"] == category).toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(category),
      ),
      body: categoryProducts.isEmpty
          ? const Center(child: Text("No products available"))
          : GridView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: categoryProducts.length,
              gridDelegate:
                  const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 0.75,
              ),
              itemBuilder: (context, index) {
                final product = categoryProducts[index];
                return ProductCard(
                  name: product["name"] ?? "No Name",
                  price: (product["price"] ?? 0).toDouble(),
                  imageUrl: product["image_url"] ??
                      "https://via.placeholder.com/150",
                );
              },
            ),
    );
  }
}