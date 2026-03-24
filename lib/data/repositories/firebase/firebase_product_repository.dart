import 'package:cloud_firestore/cloud_firestore.dart';
import '../../models/product_model.dart';
import '../interfaces/product_repository_interface.dart';

class FirebaseProductRepository implements ProductRepositoryInterface {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  @override
  Future<List<ProductModel>> getTrendingProducts() async {
    try {
      final snapshot = await _db
          .collection('products')
          .where('isTrending', isEqualTo: true)
          .where('isSoldOut', isEqualTo: false)
          .orderBy('viewCount', descending: true)
          .limit(20)
          .get();

      return snapshot.docs
          .map((doc) => ProductModel.fromMap(doc.data(), doc.id))
          .toList();
    } on FirebaseException catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<List<ProductModel>> getAllProducts() async {
    try {
      final snapshot = await _db
          .collection('products')
          .where('isSoldOut', isEqualTo: false)
          .orderBy('createdAt', descending: true)
          .limit(50)
          .get();

      return snapshot.docs
          .map((doc) => ProductModel.fromMap(doc.data(), doc.id))
          .toList();
    } on FirebaseException catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<List<ProductModel>> getArchiveProducts() async {
    try {
      final snapshot = await _db
          .collection('products')
          .where('isArchive', isEqualTo: true)
          .limit(20)
          .get();

      return snapshot.docs
          .map((doc) => ProductModel.fromMap(doc.data(), doc.id))
          .toList();
    } on FirebaseException catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<List<ProductModel>> getProductsByBrand(String brandId) async {
    try {
      final snapshot = await _db
          .collection('products')
          .where('brandId', isEqualTo: brandId)
          .where('isSoldOut', isEqualTo: false)
          .get();

      return snapshot.docs
          .map((doc) => ProductModel.fromMap(doc.data(), doc.id))
          .toList();
    } on FirebaseException catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<List<ProductModel>> getProductsByCategory(String category) async {
    try {
      final snapshot = await _db
          .collection('products')
          .where('category', isEqualTo: category)
          .where('isSoldOut', isEqualTo: false)
          .get();

      return snapshot.docs
          .map((doc) => ProductModel.fromMap(doc.data(), doc.id))
          .toList();
    } on FirebaseException catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<List<ProductModel>> searchProducts(String query) async {
    try {
      final allProducts = await getAllProducts();
      final q = query.toLowerCase();
      return allProducts.where((p) {
        return p.name.toLowerCase().contains(q) ||
            p.brandName.toLowerCase().contains(q) ||
            p.category.toLowerCase().contains(q) ||
            p.subCategory.toLowerCase().contains(q);
      }).toList();
    } catch (e) {
      return [];
    }
  }

  @override
  Future<void> incrementViewCount(String productId) async {
    try {
      await _db.collection('products').doc(productId).update({
        'viewCount': FieldValue.increment(1),
      });
    } catch (e) {
      // Silently fail for view count increment
    }
  }

  String _handleError(FirebaseException e) {
    switch (e.code) {
      case 'permission-denied':
        return "You don't have permission";
      case 'not-found':
        return 'Data not found';
      case 'unavailable':
        return 'Check your internet connection';
      default:
        return 'Something went wrong. Please try again.';
    }
  }
}
