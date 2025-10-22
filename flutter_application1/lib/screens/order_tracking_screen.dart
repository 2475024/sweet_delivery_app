import 'dart:async';

import 'package:flutter/material.dart';

class OrderTrackingScreen extends StatefulWidget {
  final String orderId;
  const OrderTrackingScreen({super.key, required this.orderId});

  @override
  State<OrderTrackingScreen> createState() => _OrderTrackingScreenState();
}

class _OrderTrackingScreenState extends State<OrderTrackingScreen> {
  String _status = 'Preparing';
  int _progress = 0;

  @override
  void initState() {
    super.initState();
    // simulate progress updates
    Timer.periodic(const Duration(seconds: 2), (timer) {
      if (!mounted) { timer.cancel(); return; }
      setState(() {
        _progress += 20;
        if (_progress >= 100) {
          _progress = 100;
          _status = 'Delivered';
          timer.cancel();
        } else if (_progress >= 60) {
          _status = 'On the way';
        } else {
          _status = 'Preparing';
        }
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Tracking: ${widget.orderId}')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            LinearProgressIndicator(value: _progress/100),
            const SizedBox(height: 12),
            Text('Status: $_status', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 18),
            // Placeholder map box
            Container(
              height: 240,
              width: double.infinity,
              color: Colors.grey[200],
              child: const Center(child: Text('Map will appear here (Google Maps integration next)')),
            ),
            const SizedBox(height: 12),
            const Text('Delivery person: Sourav\nETA: approx 12 mins'),
          ],
        ),
      ),
    );
  }
}
