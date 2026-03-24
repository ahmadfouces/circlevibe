import 'package:get/get.dart';
import '../../../data/models/product_model.dart';
import '../../../core/widgets/vibe_snackbar.dart';
import '../../../routes/app_routes.dart';

class CartItem {
  final ProductModel product;
  final String size;
  final String color;
  int quantity;

  CartItem({
    required this.product,
    required this.size,
    required this.color,
    this.quantity = 1,
  });

  double get total {
    final price = product.hasDiscount ? product.discountPrice! : product.price;
    return price * quantity;
  }

  String get uniqueKey => '${product.id}_${size}_$color';
}

class CartController extends GetxController {
  final cartItems = <CartItem>[].obs;

  double get subtotal =>
      cartItems.fold(0, (sum, item) => sum + item.total);

  double get deliveryFee {
    if (cartItems.isEmpty) return 0;
    return cartItems.first.product.deliveryFee.toDouble();
  }

  double get totalAmount => subtotal + deliveryFee;

  int get itemCount => cartItems.fold(0, (sum, item) => sum + item.quantity);

  void addItem(ProductModel product, String size, String color) {
    final key = '${product.id}_${size}_$color';
    final existing = cartItems.firstWhereOrNull((i) => i.uniqueKey == key);
    if (existing != null) {
      existing.quantity++;
      cartItems.refresh();
    } else {
      cartItems.add(CartItem(
        product: product,
        size: size,
        color: color,
      ));
    }
  }

  void removeItem(CartItem item) {
    cartItems.remove(item);
  }

  void updateQuantity(CartItem item, int quantity) {
    if (quantity <= 0) {
      removeItem(item);
      return;
    }
    item.quantity = quantity;
    cartItems.refresh();
  }

  void clearCart() {
    cartItems.clear();
  }

  void checkout() {
    if (cartItems.isEmpty) {
      VibeSnackbar.error('Your bag is empty');
      return;
    }
    Get.toNamed(AppRoutes.CHECKOUT);
  }
}
