import '../model/product.dart';

class MockDBService {
  // A small hard-coded list of sweets
  static final List<Product> sampleProducts = [
    Product(
      id: 'p1',
      name: 'Rasgulla',
      description: 'Soft spongy Bengali sweet.',
      price: 120,
      imageUrl: 'https://i.imgur.com/zyK9r6Y.jpg',
    ),
    Product(
      id: 'p2',
      name: 'Gulab Jamun',
      description: 'Fried khoya balls soaked in sugar syrup.',
      price: 150,
      imageUrl: 'https://i.imgur.com/Qm9WjlV.jpg',
    ),
    Product(
      id: 'p3',
      name: 'Sandesh',
      description: 'Light, sweet cottage-cheese delight.',
      price: 90,
      imageUrl: 'https://i.imgur.com/S6M1s4I.jpg',
    ),
    Product(
      id: 'p4',
      name: 'Kaju Katli',
      description: 'Rich cashew fudge, classic festive treat.',
      price: 250,
      imageUrl: 'https://i.imgur.com/0y0Z7zu.jpg',
    ),
  ];

  Future<List<Product>> fetchProducts() async {
    // simulate network delay
    await Future.delayed(const Duration(milliseconds: 500));
    return sampleProducts;
  }

  Future<Product?> fetchProductById(String id) async {
    await Future.delayed(const Duration(milliseconds: 200));
    return sampleProducts.firstWhere((p) => p.id == id, orElse: () => sampleProducts.first);
  }
}
