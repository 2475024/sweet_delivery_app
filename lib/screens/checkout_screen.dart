import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/cart_provider.dart';
import 'order_tracking_screen.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});
  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  final _address = TextEditingController();
  bool _placing = false;

  void _placeOrder() async {
    if (_address.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Enter address')));
      return;
    }
    setState(() => _placing = true);
    await Future.delayed(const Duration(seconds: 1)); 
    setState(() => _placing = false);
    // sample order id
    final fakeId = 'order_${DateTime.now().millisecondsSinceEpoch}';
    if (mounted) {
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => OrderTrackingScreen(orderId: fakeId)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();
    return Scaffold(
      appBar: AppBar(title: const Text('Checkout')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(controller: _address, decoration: const InputDecoration(labelText: 'Delivery address', border: OutlineInputBorder())),
            const SizedBox(height: 12),
            Text('Total: ₹${cart.totalAmount.toStringAsFixed(0)}', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            _placing ? const CircularProgressIndicator() : ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.pinkAccent, minimumSize: const Size.fromHeight(44)),
              onPressed: _placeOrder,
              child: const Text('Place order'),
            ),
          ],
        ),
      ),
    );
  }
}
