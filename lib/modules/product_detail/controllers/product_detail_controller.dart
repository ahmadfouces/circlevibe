import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import '../../../data/models/product_model.dart';
import '../../../data/repositories/interfaces/product_repository_interface.dart';
import '../../cart/controllers/cart_controller.dart';
import '../../../core/widgets/vibe_snackbar.dart';

class ProductDetailController extends GetxController {
  final ProductRepositoryInterface _productRepo = Get.find();
  final GetStorage _box = GetStorage();

  final product = Rxn<ProductModel>();
  final isFavorite = false.obs;
  final selectedSize = ''.obs;
  final selectedColor = ''.obs;
  final currentImageIndex = 0.obs;

  final pageController = PageController();

  @override
  void onInit() {
    super.onInit();
    if (Get.arguments is ProductModel) {
      product.value = Get.arguments;
      _checkFavorite();
      _incrementViewCount();
      _saveToRecentlyWatched();

      if (product.value!.availableSizes.isNotEmpty) {
        selectedSize.value = product.value!.availableSizes.first;
      }
      if (product.value!.availableColors.isNotEmpty) {
        selectedColor.value = product.value!.availableColors.first;
      }
    }
  }

  void onImagePageChanged(int index) {
    currentImageIndex.value = index;
  }

  void _checkFavorite() {
    final List<dynamic> favs = _box.read('favorites') ?? [];
    isFavorite.value = favs.contains(product.value?.id);
  }

  void toggleFavorite() {
    final List<dynamic> favs = _box.read('favorites') ?? [];
    if (isFavorite.value) {
      favs.remove(product.value?.id);
      isFavorite.value = false;
    } else {
      favs.add(product.value?.id);
      isFavorite.value = true;
    }
    _box.write('favorites', favs);
  }

  void shareProduct() {
    VibeSnackbar.info('Share feature coming soon');
  }

  void addToCart() {
    if (selectedSize.value.isEmpty && product.value!.availableSizes.isNotEmpty) {
      VibeSnackbar.error('Please select a size');
      return;
    }

    try {
      final cartController = Get.find<CartController>();
      cartController.addItem(
        product.value!,
        selectedSize.value,
        selectedColor.value,
      );
      VibeSnackbar.gold('Added to bag ✓');
    } catch (e) {
      VibeSnackbar.error('Failed to add to bag');
    }
  }

  Future<void> _incrementViewCount() async {
    if (product.value != null) {
      await _productRepo.incrementViewCount(product.value!.id);
    }
  }

  void _saveToRecentlyWatched() {
    if (product.value == null) return;
    final List<dynamic> raw = _box.read('recentlyWatched') ?? [];
    raw.removeWhere((m) => m['id'] == product.value!.id);
    raw.insert(0, product.value!.toMap());
    if (raw.length > 10) raw.removeLast();
    _box.write('recentlyWatched', raw);
  }

  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }
}
