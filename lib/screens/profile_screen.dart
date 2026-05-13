import 'package:flutter/material.dart';
import '../screens/login_screen.dart';
import '../services/cart_service.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const SizedBox(height: 40),
          CircleAvatar(
            radius: 60,
            backgroundColor: Colors.orange[100],
            child: Icon(Icons.person, size: 80, color: Colors.orange[700]),
          ),
          const SizedBox(height: 16),
          const Text("Soth", style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Text("soth@example.com", style: TextStyle(fontSize: 16, color: Colors.grey[700])),
          const SizedBox(height: 16),
          Chip(
            avatar: const Icon(Icons.star, color: Colors.amber),
            label: const Text("VIP Member"),
            backgroundColor: Colors.amber[50],
          ),
          const SizedBox(height: 40),
          ListTile(
            leading: const Icon(Icons.receipt_long),
            title: const Text("My Orders"),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {},
          ),
          ListTile(
            leading: const Icon(Icons.favorite),
            title: const Text("Favorites"),
            trailing: const Icon(Icons.chevron_right),
          ),
          ListTile(
            leading: const Icon(Icons.settings),
            title: const Text("Settings"),
            trailing: const Icon(Icons.chevron_right),
          ),
          const Divider(height: 40),
          ListTile(
            leading: const Icon(Icons.logout, color: Colors.red),
            title: const Text("Logout", style: TextStyle(color: Colors.red)),
            onTap: () {
              CartService().clearCart();
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const LoginScreen()),
              );
            },
          ),
          const SizedBox(height: 60),
        ],
      ),
    );
  }
}