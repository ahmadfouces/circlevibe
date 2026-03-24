import 'package:get/get.dart';

class PaymentController extends GetxController {
  final selectedMethod = 'cod'.obs;
}

class PaymentBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PaymentController>(() => PaymentController());
  }
}
