import 'package:flutter/material.dart';
import '../services/cart_service.dart';

class OrdersScreen extends StatelessWidget {
  const OrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final orders = CartService().fakeOrders;

    if (orders.isEmpty) {
      return const Center(child: Text("No orders yet", style: TextStyle(fontSize: 18)));
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: orders.length,
      itemBuilder: (context, i) {
        final order = orders[i];
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(order['id'], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.green[100],
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(order['status'], style: const TextStyle(color: Colors.green)),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text("Date: ${order['date']}"),
                const SizedBox(height: 4),
                Text("Items: ${order['items'].join(', ')}"),
                const SizedBox(height: 8),
                Text(
                  "Total: \$${order['total'].toStringAsFixed(2)}",
                  style: TextStyle(fontWeight: FontWeight.bold, color: Colors.orange[800]),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}