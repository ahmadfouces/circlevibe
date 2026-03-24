import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../cart/controllers/cart_controller.dart';
import '../../../data/models/order_model.dart';
import '../../../data/repositories/interfaces/order_repository_interface.dart';
import '../../../routes/app_routes.dart';
import '../../../core/widgets/vibe_snackbar.dart';

class CheckoutController extends GetxController {
  final formKey = GlobalKey<FormState>();
  final OrderRepositoryInterface _orderRepo = Get.find();

  final nameController = TextEditingController();
  final phoneController = TextEditingController();
  final addressController = TextEditingController();
  final cityController = TextEditingController();
  final provinceController = TextEditingController();
  final notesController = TextEditingController();

  final selectedPayment = 'cod'.obs;
  final isPlacingOrder = false.obs;

  Future<void> placeOrder() async {
    if (!formKey.currentState!.validate()) return;

    isPlacingOrder.value = true;
    try {
      final cartCtrl = Get.find<CartController>();
      final user = FirebaseAuth.instance.currentUser;

      final order = OrderModel(
        id: '',
        customerId: user?.uid ?? 'guest',
        customerName: nameController.text.trim(),
        phone: phoneController.text.trim(),
        address: addressController.text.trim(),
        city: cityController.text.trim(),
        province: provinceController.text.trim(),
        items: cartCtrl.cartItems
            .map((item) => {
                  'productId': item.product.id,
                  'name': item.product.name,
                  'brandName': item.product.brandName,
                  'imageUrl': item.product.imageUrl,
                  'price': item.product.hasDiscount
                      ? item.product.discountPrice
                      : item.product.price,
                  'size': item.size,
                  'color': item.color,
                  'quantity': item.quantity,
                })
            .toList(),
        totalAmount: cartCtrl.totalAmount,
        deliveryFee: cartCtrl.deliveryFee,
        paymentMethod: selectedPayment.value,
        status: 'pending_verification',
      );

      final orderId = await _orderRepo.placeOrder(order);
      cartCtrl.clearCart();

      Get.offAllNamed(AppRoutes.ORDER_SUCCESS, arguments: orderId);
    } catch (e) {
      VibeSnackbar.error(e.toString());
    } finally {
      isPlacingOrder.value = false;
    }
  }

  @override
  void onClose() {
    nameController.dispose();
    phoneController.dispose();
    addressController.dispose();
    cityController.dispose();
    provinceController.dispose();
    notesController.dispose();
    super.onClose();
  }
}
