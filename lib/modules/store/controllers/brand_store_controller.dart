import 'package:get/get.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../../data/models/brand_model.dart';
import '../../../data/models/product_model.dart';
import '../../../data/repositories/interfaces/brand_repository_interface.dart';
import '../../../data/repositories/interfaces/product_repository_interface.dart';
import '../../../core/widgets/vibe_snackbar.dart';

class BrandStoreController extends GetxController {
  final BrandRepositoryInterface _brandRepo = Get.find();
  final ProductRepositoryInterface _productRepo = Get.find();

  final brand = Rxn<BrandModel>();
  final products = <ProductModel>[].obs;
  final isFollowing = false.obs;
  final isLoading = true.obs;

  @override
  void onInit() {
    super.onInit();
    if (Get.arguments is BrandModel) {
      brand.value = Get.arguments;
      _loadProducts();
    }
  }

  Future<void> _loadProducts() async {
    isLoading.value = true;
    try {
      products.value =
          await _productRepo.getProductsByBrand(brand.value!.id);
    } catch (e) {
      products.value = [];
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> toggleFollow() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null || user.isAnonymous) {
      VibeSnackbar.error('Please login to follow brands');
      return;
    }

    try {
      if (isFollowing.value) {
        await _brandRepo.unfollowBrand(user.uid, brand.value!.id);
        isFollowing.value = false;
        VibeSnackbar.info('Unfollowed ${brand.value!.name}');
      } else {
        await _brandRepo.followBrand(user.uid, brand.value!.id);
        isFollowing.value = true;
        VibeSnackbar.gold('Now following ${brand.value!.name} ✓');
      }
    } catch (e) {
      VibeSnackbar.error('Something went wrong');
    }
  }
}
