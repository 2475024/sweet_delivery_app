import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../model/product.dart';
import '../services/mock_db_service.dart';
import '../widgets/product_card.dart';
import '../widgets/cart_badge.dart';
import '../providers/cart_provider.dart';
import 'product_detail.dart';
import 'cart_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final MockDBService _db = MockDBService();
  late Future<List<Product>> _futureProducts;

  @override
  void initState() {
    super.initState();
    _futureProducts = _db.fetchProducts();
  }

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Madhu Mahal Mishtanno Bhandar'),
        actions: [
          CartBadge(onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const CartScreen()))),
          const SizedBox(width: 8),
        ],
      ),
      body: FutureBuilder<List<Product>>(
        future: _futureProducts,
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) return const Center(child: CircularProgressIndicator());
          if (!snapshot.hasData) return const Center(child: Text('No products found.'));
          final products = snapshot.data!;
          return ListView.builder(
            itemCount: products.length,
            itemBuilder: (ctx, i) => ProductCard(
              product: products[i],
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => ProductDetail(productId: products[i].id))),
              onAdd: () => context.read<CartProvider>().addItem(products[i]),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const CartScreen())),
        label: Text('Cart (${cart.totalQuantity})'),
        icon: const Icon(Icons.shopping_cart),
        backgroundColor: Colors.pinkAccent,
      ),
    );
  }
}
