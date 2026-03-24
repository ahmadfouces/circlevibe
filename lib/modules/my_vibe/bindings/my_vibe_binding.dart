import 'package:get/get.dart';
import '../controllers/my_vibe_controller.dart';

class MyVibeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<MyVibeController>(() => MyVibeController());
  }
}
