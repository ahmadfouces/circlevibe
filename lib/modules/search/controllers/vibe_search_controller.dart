import 'dart:async';
import 'package:get/get.dart';
import '../../../data/models/product_model.dart';
import '../../../data/models/brand_model.dart';
import '../../../data/repositories/interfaces/product_repository_interface.dart';
import '../../../data/repositories/interfaces/brand_repository_interface.dart';

class VibeSearchController extends GetxController {
  final ProductRepositoryInterface _productRepo = Get.find();
  final BrandRepositoryInterface _brandRepo = Get.find();

  final query = ''.obs;
  final productResults = <ProductModel>[].obs;
  final brandResults = <BrandModel>[].obs;
  final isSearching = false.obs;
  final hasSearched = false.obs;

  Timer? _debounce;

  void onQueryChanged(String value) {
    query.value = value;
    if (_debounce?.isActive ?? false) _debounce!.cancel();
    _debounce = Timer(const Duration(milliseconds: 400), () {
      if (value.trim().isNotEmpty) {
        _search(value.trim());
      } else {
        productResults.clear();
        brandResults.clear();
        hasSearched.value = false;
      }
    });
  }

  Future<void> _search(String q) async {
    isSearching.value = true;
    hasSearched.value = true;
    try {
      final results = await Future.wait([
        _productRepo.searchProducts(q),
        _brandRepo.getAllBrands(),
      ]);
      productResults.value = results[0] as List<ProductModel>;
      final allBrands = results[1] as List<BrandModel>;
      brandResults.value = allBrands
          .where((b) => b.name.toLowerCase().contains(q.toLowerCase()))
          .toList();
    } catch (e) {
      productResults.clear();
      brandResults.clear();
    } finally {
      isSearching.value = false;
    }
  }

  @override
  void onClose() {
    _debounce?.cancel();
    super.onClose();
  }
}
