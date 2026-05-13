import 'package:flutter/material.dart';
import 'login_screen.dart';
import 'home_screen.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  bool _obscurePw = true;
  bool _obscureConfirm = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Spacer(flex: 2),
              Text(
                "Welcome to MarketingTech",
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.orange[800]),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text("Create your account", style: TextStyle(color: Colors.grey[700]), textAlign: TextAlign.center),
              const Spacer(),
              TextField(decoration: _fieldStyle("Username", Icons.person_outline)),
              const SizedBox(height: 16),
              TextField(decoration: _fieldStyle("Email", Icons.email_outlined)),
              const SizedBox(height: 16),
              TextField(
                obscureText: _obscurePw,
                decoration: _fieldStyle("Password", Icons.lock_outline, suffix: _visibilityBtn(() => _obscurePw = !_obscurePw, _obscurePw)),
              ),
              const SizedBox(height: 16),
              TextField(
                obscureText: _obscureConfirm,
                decoration: _fieldStyle("Confirm Password", Icons.lock_outline, suffix: _visibilityBtn(() => _obscureConfirm = !_obscureConfirm, _obscureConfirm)),
              ),
              const SizedBox(height: 32),
              ElevatedButton(
                onPressed: () {
                  Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const HomeScreen()));
                },
                style: _btnStyle(),
                child: const Text("REGISTER", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("Already have account? ", style: TextStyle(color: Colors.grey[700])),
                  TextButton(
                    onPressed: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const LoginScreen())),
                    child: Text("Login", style: TextStyle(color: Colors.orange[800], fontWeight: FontWeight.bold)),
                  ),
                ],
              ),
              const Spacer(flex: 3),
            ],
          ),
        ),
      ),
    );
  }

  InputDecoration _fieldStyle(String label, IconData icon, {Widget? suffix}) {
    return InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon),
      suffixIcon: suffix,
      filled: true,
      fillColor: Colors.white,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
    );
  }

  Widget _visibilityBtn(VoidCallback onTap, bool obscure) {
    return IconButton(
      icon: Icon(obscure ? Icons.visibility_off : Icons.visibility),
      onPressed: onTap,
    );
  }

  ButtonStyle _btnStyle() {
    return ElevatedButton.styleFrom(
      backgroundColor: Colors.orange[700],
      foregroundColor: Colors.white,
      padding: const EdgeInsets.symmetric(vertical: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    );
  }
}