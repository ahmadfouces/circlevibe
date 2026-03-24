import 'package:cloud_firestore/cloud_firestore.dart';
import '../../models/brand_model.dart';
import '../../models/brand_request_model.dart';
import '../interfaces/brand_repository_interface.dart';

class FirebaseBrandRepository implements BrandRepositoryInterface {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  @override
  Future<List<BrandModel>> getAllBrands() async {
    try {
      final snapshot = await _db
          .collection('brands')
          .where('isActive', isEqualTo: true)
          .orderBy('name')
          .get();

      return snapshot.docs
          .map((doc) => BrandModel.fromMap(doc.data(), doc.id))
          .toList();
    } on FirebaseException catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<BrandModel?> getBrandById(String id) async {
    try {
      final doc = await _db.collection('brands').doc(id).get();
      if (!doc.exists) return null;
      return BrandModel.fromMap(doc.data()!, doc.id);
    } on FirebaseException catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<List<BrandModel>> getFeaturedBrands() async {
    try {
      final snapshot = await _db
          .collection('brands')
          .where('isFeatured', isEqualTo: true)
          .where('isActive', isEqualTo: true)
          .limit(10)
          .get();

      return snapshot.docs
          .map((doc) => BrandModel.fromMap(doc.data(), doc.id))
          .toList();
    } on FirebaseException catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<void> followBrand(String userId, String brandId) async {
    try {
      await _db.runTransaction((transaction) async {
        final userRef = _db.collection('users').doc(userId);
        final brandRef = _db.collection('brands').doc(brandId);

        transaction.update(userRef, {
          'followedBrands': FieldValue.arrayUnion([brandId]),
        });
        transaction.update(brandRef, {
          'followerCount': FieldValue.increment(1),
        });
      });
    } on FirebaseException catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<void> unfollowBrand(String userId, String brandId) async {
    try {
      await _db.runTransaction((transaction) async {
        final userRef = _db.collection('users').doc(userId);
        final brandRef = _db.collection('brands').doc(brandId);

        transaction.update(userRef, {
          'followedBrands': FieldValue.arrayRemove([brandId]),
        });
        transaction.update(brandRef, {
          'followerCount': FieldValue.increment(-1),
        });
      });
    } on FirebaseException catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<void> submitBrandRequest(BrandRequestModel request) async {
    try {
      await _db.collection('brandRequests').add(request.toMap());

      // Award 50 vibe coins to the user
      final userId = request.email;
      final usersSnapshot = await _db
          .collection('users')
          .where('email', isEqualTo: userId)
          .limit(1)
          .get();

      if (usersSnapshot.docs.isNotEmpty) {
        await usersSnapshot.docs.first.reference.update({
          'vibeCoins': FieldValue.increment(50),
        });
      }
    } on FirebaseException catch (e) {
      throw _handleError(e);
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
