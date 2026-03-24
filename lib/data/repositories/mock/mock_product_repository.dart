import '../../models/product_model.dart';
import '../interfaces/product_repository_interface.dart';

class MockProductRepository implements ProductRepositoryInterface {
  final List<ProductModel> _products = List.generate(
    20,
    (i) => ProductModel(
      id: 'product_$i',
      name: 'Premium Product ${i + 1}',
      brandName: ['Khaadi', 'Sapphire', 'Gul Ahmed', 'J.', 'Limelight'][i % 5],
      brandId: 'brand_${i % 5}',
      price: 2500.0 + (i * 500),
      imageUrl: 'https://picsum.photos/seed/product$i/400/600',
      imageUrls: [
        'https://picsum.photos/seed/product${i}a/400/600',
        'https://picsum.photos/seed/product${i}b/400/600',
      ],
      isTrending: i < 8,
      isNew: i % 3 == 0,
      isArchive: i > 15,
      category: ['Men', 'Women', 'Kids', 'Accessories'][i % 4],
      subCategory: 'Casual',
      description:
          'Premium quality fabric with modern cut and elegant finish. Perfect for any occasion.',
      discountPrice: i % 4 == 0 ? (2500.0 + (i * 500)) * 0.8 : null,
      availableSizes: ['S', 'M', 'L', 'XL'],
      availableColors: ['Black', 'White', 'Navy'],
      deliveryFee: 250,
      viewCount: 100 - i * 5,
      createdAt: DateTime.now().subtract(Duration(days: i)),
    ),
  );

  @override
  Future<List<ProductModel>> getTrendingProducts() async {
    await Future.delayed(const Duration(milliseconds: 300));
    return _products.where((p) => p.isTrending).toList();
  }

  @override
  Future<List<ProductModel>> getAllProducts() async {
    await Future.delayed(const Duration(milliseconds: 300));
    return _products.where((p) => !p.isSoldOut).toList();
  }

  @override
  Future<List<ProductModel>> getArchiveProducts() async {
    await Future.delayed(const Duration(milliseconds: 300));
    return _products.where((p) => p.isArchive).toList();
  }

  @override
  Future<List<ProductModel>> getProductsByBrand(String brandId) async {
    await Future.delayed(const Duration(milliseconds: 300));
    return _products.where((p) => p.brandId == brandId).toList();
  }

  @override
  Future<List<ProductModel>> getProductsByCategory(String category) async {
    await Future.delayed(const Duration(milliseconds: 300));
    return _products.where((p) => p.category == category).toList();
  }

  @override
  Future<List<ProductModel>> searchProducts(String query) async {
    await Future.delayed(const Duration(milliseconds: 300));
    final q = query.toLowerCase();
    return _products.where((p) {
      return p.name.toLowerCase().contains(q) ||
          p.brandName.toLowerCase().contains(q) ||
          p.category.toLowerCase().contains(q);
    }).toList();
  }

  @override
  Future<void> incrementViewCount(String productId) async {
    // No-op for mock
  }
}
