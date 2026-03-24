import 'package:get/get.dart';
import '../controllers/dashboard_controller.dart';
import '../../explore/controllers/explore_controller.dart';
import '../../shop/controllers/shop_controller.dart';
import '../../inbox/controllers/inbox_controller.dart';
import '../../my_vibe/controllers/my_vibe_controller.dart';
import '../../cart/controllers/cart_controller.dart';

class DashboardBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<DashboardController>(() => DashboardController());
    Get.put<ExploreController>(ExploreController(), permanent: true);
    Get.put<ShopController>(ShopController(), permanent: true);
    Get.put<InboxController>(InboxController(), permanent: true);
    Get.put<MyVibeController>(MyVibeController(), permanent: true);
    Get.put<CartController>(CartController(), permanent: true);
  }
}
