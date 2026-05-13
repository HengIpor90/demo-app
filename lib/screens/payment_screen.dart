import 'dart:math';
import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';
import '../services/cart_service.dart';

class PaymentScreen extends StatefulWidget {
  const PaymentScreen({super.key});

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  String? _selectedMethod;
  String? _paymentStatus; // null | 'pending' | 'success' | 'rejected'
  String? _qrString;

  final List<String> _paymentMethods = [
    'Payment Card (Visa / MasterCard)',
    'ABA / KHQR (Mobile Banking)',
  ];

  @override
  Widget build(BuildContext context) {
    final cart = CartService();
    final total = cart.totalAmount;

    if (total <= 0) {
      return Scaffold(
        appBar: AppBar(title: const Text("Payment")),
        body: const Center(child: Text("Your cart is empty")),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text("Checkout & Payment"),
        backgroundColor: Colors.orange[700],
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Total summary card
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    Text(
                      "Total Amount",
                      style: TextStyle(fontSize: 18, color: Colors.grey[700]),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      "\$${total.toStringAsFixed(2)}",
                      style: const TextStyle(
                        fontSize: 36,
                        fontWeight: FontWeight.bold,
                        color: Colors.orange,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 32),

            // Payment method selection
            const Text(
              "Select Payment Method",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 12),

            ..._paymentMethods.map((method) {
              return Card(
                margin: const EdgeInsets.only(bottom: 12),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                child: RadioListTile<String>(
                  title: Text(method),
                  value: method,
                  groupValue: _selectedMethod,
                  activeColor: Colors.orange[700],
                  onChanged: (value) {
                    setState(() {
                      _selectedMethod = value;
                      _paymentStatus = null;
                      _qrString = null;
                    });
                  },
                ),
              );
            }),

            const SizedBox(height: 32),

            // Pay Now button
            if (_selectedMethod != null)
              ElevatedButton(
                onPressed: _handlePayment,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange[700],
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  elevation: 3,
                ),
                child: Text(
                  "Pay Now ($_selectedMethod)",
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),

            const SizedBox(height: 40),

            // Payment result / QR display area
            if (_paymentStatus != null) ...[
              Center(
                child: Icon(
                  _paymentStatus == 'success'
                      ? Icons.check_circle
                      : _paymentStatus == 'rejected'
                          ? Icons.cancel
                          : Icons.hourglass_bottom_rounded,
                  size: 90,
                  color: _paymentStatus == 'success'
                      ? Colors.green
                      : _paymentStatus == 'rejected'
                          ? Colors.red
                          : Colors.orange,
                ),
              ),
              const SizedBox(height: 16),

              Text(
                _paymentStatus == 'success'
                    ? "Payment Successful!"
                    : _paymentStatus == 'rejected'
                        ? "Payment Rejected"
                        : "Processing Payment...",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: _paymentStatus == 'success'
                      ? Colors.green
                      : _paymentStatus == 'rejected'
                          ? Colors.red
                          : Colors.orange[800],
                ),
                textAlign: TextAlign.center,
              ),

              if (_paymentStatus == 'rejected') ...[
                const SizedBox(height: 16),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  child: Text(
                    "Possible reasons:\n"
                    "• Insufficient funds\n"
                    "• Card expired or invalid\n"
                    "• Bank declined the transaction\n"
                    "• Security verification required",
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.grey, height: 1.6),
                  ),
                ),
              ],

              if (_qrString != null && _paymentStatus == 'pending') ...[
                const SizedBox(height: 32),
                Center(
                  child: Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.12),
                          blurRadius: 12,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: QrImageView(
                      data: _qrString!,
                      version: QrVersions.auto,
                      size: 240,
                      backgroundColor: Colors.white,
                      eyeStyle: const QrEyeStyle(
                        eyeShape: QrEyeShape.square,
                        color: Colors.black,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                const Text(
                  "Scan with ABA Mobile, Wing, Bakong or any KHQR app",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 16, height: 1.4),
                ),
                const SizedBox(height: 8),
                const Text(
                  "(Demo – will auto-confirm in a few seconds)",
                  style: TextStyle(fontSize: 13, color: Colors.grey, fontStyle: FontStyle.italic),
                  textAlign: TextAlign.center,
                ),
              ],

              const SizedBox(height: 48),

              if (_paymentStatus == 'success' || _paymentStatus == 'rejected')
                ElevatedButton(
                  onPressed: () {
                    if (_paymentStatus == 'success') {
                      // Save fake order to history
                      CartService().fakeOrders.add({
                        'id': '#ORD${Random().nextInt(999999).toString().padLeft(6, '0')}',
                        'date': DateTime.now().toString().substring(0, 10),
                        'total': cart.totalAmount,
                        'status': 'Paid',
                        'items': cart.items.map((ci) => "${ci.product.name} ×${ci.quantity}").toList(),
                      });

                      cart.clearCart();
                      Navigator.popUntil(context, (route) => route.isFirst);
                    } else {
                      // Reset for retry
                      setState(() {
                        _paymentStatus = null;
                        _qrString = null;
                        _selectedMethod = null;
                      });
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _paymentStatus == 'success' ? Colors.green : Colors.orange[700],
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  child: Text(
                    _paymentStatus == 'success' ? "Back to Home" : "Try Again",
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
            ],
          ],
        ),
      ),
    );
  }
  void _handlePayment() {
  setState(() {
    _paymentStatus = 'pending';
  });

  Future.delayed(const Duration(seconds: 2), () {
    if (_selectedMethod!.contains("Card")) {
      // Card simulation
      final chance = Random().nextDouble();
      if (chance < 0.35) {
        setState(() => _paymentStatus = 'rejected');
      } else {
        setState(() => _paymentStatus = 'success');
      }
    } else {
      // KHQR simulation
      final amountStr = CartService().totalAmount.toStringAsFixed(0);
      final merchantName = "Cafe Signal KH";

      // ប្រើ triple quotes ដើម្បីជៀសវាងកំហុស interpolation
      final basePayload = """
00020101021238540010KH00000001520400005303840540$amountStr
5802KH5915$merchantName
6009PhnomPenh
62070503#CS
""".replaceAll(RegExp(r'\s+'), '');  // លុប space និង line break ទាំងអស់

      final crc = _calculateCRC16(basePayload);

      setState(() {
        _qrString = '${basePayload}6304$crc';
        _paymentStatus = 'pending';
      });

      // Auto-confirm demo
      Future.delayed(const Duration(seconds: 8), () {
        if (mounted && _paymentStatus == 'pending') {
          setState(() => _paymentStatus = 'success');
        }
      });
    }
  });
}

  // CRC16-CCITT algorithm for KHQR checksum (required)
  String _calculateCRC16(String data) {
    int crc = 0xFFFF;
    for (int i = 0; i < data.length; i++) {
      crc ^= data.codeUnitAt(i);
      for (int j = 0; j < 8; j++) {
        if ((crc & 1) != 0) {
          crc = (crc >> 1) ^ 0xA001;
        } else {
          crc >>= 1;
        }
      }
    }
    return crc.toRadixString(16).toUpperCase().padLeft(4, '0');
  }
}