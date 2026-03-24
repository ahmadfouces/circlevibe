import 'package:cloud_firestore/cloud_firestore.dart';
import '../../models/order_model.dart';
import '../interfaces/order_repository_interface.dart';

class FirebaseOrderRepository implements OrderRepositoryInterface {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  @override
  Future<String> placeOrder(OrderModel order) async {
    try {
      final orderId = 'CV-${DateTime.now().millisecondsSinceEpoch}';
      final orderData = order.toMap();
      orderData['createdAt'] = FieldValue.serverTimestamp();

      await _db.collection('orders').doc(orderId).set(orderData);

      // Also add order reference to user's subcollection
      if (order.customerId.isNotEmpty && order.customerId != 'guest') {
        await _db
            .collection('users')
            .doc(order.customerId)
            .collection('orders')
            .doc(orderId)
            .set({
          'orderId': orderId,
          'createdAt': FieldValue.serverTimestamp(),
          'status': order.status,
          'totalAmount': order.totalAmount,
        });
      }

      return orderId;
    } on FirebaseException catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<List<OrderModel>> getUserOrders(String userId) async {
    try {
      final snapshot = await _db
          .collection('orders')
          .where('customerId', isEqualTo: userId)
          .orderBy('createdAt', descending: true)
          .get();

      return snapshot.docs
          .map((doc) => OrderModel.fromMap(doc.data(), doc.id))
          .toList();
    } on FirebaseException catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<OrderModel?> getOrderById(String orderId) async {
    try {
      final doc = await _db.collection('orders').doc(orderId).get();
      if (!doc.exists) return null;
      return OrderModel.fromMap(doc.data()!, doc.id);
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
