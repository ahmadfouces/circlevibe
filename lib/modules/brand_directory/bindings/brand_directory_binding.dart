import 'package:get/get.dart';
import '../controllers/brand_directory_controller.dart';

class BrandDirectoryBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<BrandDirectoryController>(() => BrandDirectoryController());
  }
}
