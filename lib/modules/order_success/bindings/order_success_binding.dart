import 'package:get/get.dart';

class OrderSuccessController extends GetxController {}

class OrderSuccessBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<OrderSuccessController>(() => OrderSuccessController());
  }
}
