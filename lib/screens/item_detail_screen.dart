import 'package:flutter/material.dart';
import '../models/menu_item.dart';
import '../services/cart_service.dart';

class ItemDetailScreen extends StatelessWidget {
  final MenuItem item;

  const ItemDetailScreen({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(item.name),
        backgroundColor: Colors.orange[700],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(
              item.imageUrl,
              height: 280,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(item.name, style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Text("\$${item.price}", style: TextStyle(fontSize: 26, color: Colors.orange[800], fontWeight: FontWeight.bold)),
                  if (item.isVip) ...[
                    const SizedBox(height: 8),
                    Chip(label: const Text("VIP"), backgroundColor: Colors.amber[100]),
                  ],
                  if (item.characteristics.isNotEmpty) ...[
                    const SizedBox(height: 24),
                    const Text("Highlights", style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      children: item.characteristics.map((f) => Chip(
                            label: Text(f),
                            backgroundColor: Colors.green[50],
                          )).toList(),
                    ),
                  ],
                  const SizedBox(height: 32),
                  const Text("Size", style: TextStyle(fontWeight: FontWeight.w600)),
                  const SizedBox(height: 8),
                  Wrap(spacing: 12, children: const [
                    ChoiceChip(label: Text("S"), selected: false),
                    ChoiceChip(label: Text("M"), selected: true),
                    ChoiceChip(label: Text("L"), selected: false),
                  ]),
                  const SizedBox(height: 24),
                  const Text("Sugar level", style: TextStyle(fontWeight: FontWeight.w600)),
                  Slider(value: 50, min: 0, max: 100, divisions: 4, label: "50%", onChanged: (_) {}),
                  const SizedBox(height: 40),
                  SizedBox(
                    width: double.infinity,
                    height: 54,
                    child: ElevatedButton.icon(
                      icon: const Icon(Icons.add_shopping_cart),
                      label: const Text("Add to Cart", style: TextStyle(fontSize: 17)),
                      style: ElevatedButton.styleFrom(backgroundColor: Colors.orange[700], foregroundColor: Colors.white),
                      onPressed: () {
                        CartService().addItem(item);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text("${item.name} added to cart")),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}