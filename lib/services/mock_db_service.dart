import '../model/product.dart';

class MockDBService {
  static final List<Product> sampleProducts = [
    Product(
      id: 'p1',
      name: 'Roshogolla',
      description: 'Soft spongy Bengali sweet.',
      price: 120,
      imageUrl: 'assets/images/Rosho_golla.jpg',
    ),
    Product(
      id: 'p2',
      name: 'Pantua',
      description: 'Fried khoya balls soaked in sugar syrup.',
      price: 150,
      imageUrl: 'assets/images/Pantua.jpg',
    ),
    Product(
      id: 'p3',
      name: 'Kalakand',
      description: 'Light, sweet cottage-cheese delight.',
      price: 90,
      imageUrl: 'assets/images/Kalakand.webp',
    ),
    Product(
      id: 'p4',
      name: 'Kaju Barfi',
      description: 'Rich cashew fudge, classic festive treat.',
      price: 250,
      imageUrl: 'assets/images/Kaju_barfi.jpg',
    ),
    Product(
      id: 'p5',
      name: 'Rosho malai',
      description: 'Soft spongy balls soaked in fragrant, sweetened milk infused with cardamom and saffron.',
      price: 280,
      imageUrl: 'assets/images/Rosho_malai.jpg',
    ),
  ];

  Future<List<Product>> fetchProducts() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return sampleProducts;
  }

  Future<Product?> fetchProductById(String id) async {
    await Future.delayed(const Duration(milliseconds: 200));
    return sampleProducts.firstWhere((p) => p.id == id, orElse: () => sampleProducts.first);
  }
}
