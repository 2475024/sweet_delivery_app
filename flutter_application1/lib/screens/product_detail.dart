import 'package:flutter/material.dart';
import '../model/product.dart';
import '../services/mock_db_service.dart';
import 'package:provider/provider.dart';
import '../providers/cart_provider.dart';

class ProductDetail extends StatefulWidget {
  final String productId;
  const ProductDetail({super.key, required this.productId});

  @override
  State<ProductDetail> createState() => _ProductDetailState();
}

class _ProductDetailState extends State<ProductDetail> {
  final MockDBService _db = MockDBService();
  late Future<Product?> _future;

  @override
  void initState() {
    super.initState();
    _future = _db.fetchProductById(widget.productId);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Product')),
      body: FutureBuilder<Product?>(
        future: _future,
        builder: (context, snap) {
          if (snap.connectionState != ConnectionState.done) return const Center(child: CircularProgressIndicator());
          final p = snap.data!;
          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Image.network(p.imageUrl, height: 220, fit: BoxFit.cover),
                const SizedBox(height: 12),
                Text(p.name, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                Text('₹${p.price.toStringAsFixed(0)}', style: const TextStyle(fontSize: 18)),
                const SizedBox(height: 12),
                Text(p.description),
                const SizedBox(height: 18),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.deepOrange, minimumSize: const Size.fromHeight(44)),
                  onPressed: () {
                    context.read<CartProvider>().addItem(p);
                    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Added to cart')));
                  },
                  child: const Text('Add to cart'),
                )
              ],
            ),
          );
        },
      ),
    );
  }
}
