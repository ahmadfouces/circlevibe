import 'package:get/get.dart';
import '../controllers/brand_store_controller.dart';

class StoreBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<BrandStoreController>(() => BrandStoreController());
  }
}
