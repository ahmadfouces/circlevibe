import 'package:get/get.dart';
import '../../../data/models/brand_model.dart';
import '../../../data/repositories/interfaces/brand_repository_interface.dart';

class BrandDirectoryController extends GetxController {
  final BrandRepositoryInterface _brandRepo = Get.find();

  final brands = <BrandModel>[].obs;
  final isLoading = true.obs;

  @override
  void onInit() {
    super.onInit();
    _loadBrands();
  }

  Future<void> _loadBrands() async {
    isLoading.value = true;
    try {
      brands.value = await _brandRepo.getAllBrands();
    } catch (e) {
      brands.value = [];
    } finally {
      isLoading.value = false;
    }
  }
}
