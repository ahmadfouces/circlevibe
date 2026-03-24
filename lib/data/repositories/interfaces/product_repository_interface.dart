import '../../models/product_model.dart';

abstract class ProductRepositoryInterface {
  Future<List<ProductModel>> getTrendingProducts();
  Future<List<ProductModel>> getAllProducts();
  Future<List<ProductModel>> getArchiveProducts();
  Future<List<ProductModel>> getProductsByBrand(String brandId);
  Future<List<ProductModel>> getProductsByCategory(String category);
  Future<List<ProductModel>> searchProducts(String query);
  Future<void> incrementViewCount(String productId);
}
