import '../../models/order_model.dart';

abstract class OrderRepositoryInterface {
  Future<String> placeOrder(OrderModel order);
  Future<List<OrderModel>> getUserOrders(String userId);
  Future<OrderModel?> getOrderById(String orderId);
}
