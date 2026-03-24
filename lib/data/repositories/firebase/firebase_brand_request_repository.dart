import 'package:cloud_firestore/cloud_firestore.dart';
import '../../models/brand_request_model.dart';

class FirebaseBrandRequestRepository {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  Future<void> submitRequest(BrandRequestModel request) async {
    try {
      final data = request.toMap();
      data['createdAt'] = FieldValue.serverTimestamp();
      await _db.collection('brandRequests').add(data);
    } on FirebaseException catch (e) {
      throw _handleError(e);
    }
  }

  Future<List<BrandRequestModel>> getRequests() async {
    try {
      final snapshot = await _db
          .collection('brandRequests')
          .orderBy('createdAt', descending: true)
          .get();

      return snapshot.docs
          .map((doc) => BrandRequestModel.fromMap(doc.data(), doc.id))
          .toList();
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
