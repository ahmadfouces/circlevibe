import 'package:get/get.dart';
import '../../../routes/app_routes.dart';

class DashboardController extends GetxController {
  final currentIndex = 0.obs;

  void changeIndex(int i) {
    currentIndex.value = i;
  }

  void navigateToCart() {
    Get.toNamed(AppRoutes.CART);
  }
}
