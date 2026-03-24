import 'package:get/get.dart';
import '../../../data/models/product_model.dart';
import '../../../data/repositories/interfaces/product_repository_interface.dart';

class CategoryProductListController extends GetxController {
  final ProductRepositoryInterface _productRepo = Get.find();

  final category = ''.obs;
  final products = <ProductModel>[].obs;
  final isLoading = true.obs;

  @override
  void onInit() {
    super.onInit();
    if (Get.arguments is String) {
      category.value = Get.arguments;
      _loadProducts();
    }
  }

  Future<void> _loadProducts() async {
    isLoading.value = true;
    try {
      products.value =
          await _productRepo.getProductsByCategory(category.value);
    } catch (e) {
      products.value = [];
    } finally {
      isLoading.value = false;
    }
  }
}
