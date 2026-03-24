import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import '../../../data/models/product_model.dart';
import '../../../data/models/brand_model.dart';
import '../../../data/repositories/interfaces/product_repository_interface.dart';
import '../../../data/repositories/interfaces/brand_repository_interface.dart';
import '../../../routes/app_routes.dart';
import '../../dashboard/controllers/dashboard_controller.dart';

class ExploreController extends GetxController {
  final ProductRepositoryInterface _productRepo = Get.find();
  final BrandRepositoryInterface _brandRepo = Get.find();
  final GetStorage _box = GetStorage();

  final followedBrands = <BrandModel>[].obs;
  final weeklyVibeProducts = <ProductModel>[].obs;
  final recentlyWatched = <ProductModel>[].obs;
  final trendingProducts = <ProductModel>[].obs;
  final archiveProducts = <ProductModel>[].obs;
  final yourVibeProducts = <ProductModel>[].obs;
  final isLoading = true.obs;
  final showShopButton = false.obs;

  final searchHint = 'Search your Vibe...'.obs;
  Timer? _hintTimer;

  final ScrollController scrollController = ScrollController();

  final List<String> _hints = [
    'Search your Vibe...',
    'Find Khaadi',
    'Discover Sapphire',
    'Shop Premium Brands',
    'Explore New Arrivals',
    'Find J. Junaid Jamshed',
    'Browse Gul Ahmed',
  ];

  @override
  void onInit() {
    super.onInit();
    scrollController.addListener(_onScroll);
    _startHintRotation();
    _loadAll();
  }

  void _onScroll() {
    if (scrollController.offset > 100) {
      showShopButton.value = true;
    } else {
      showShopButton.value = false;
    }
  }

  void _startHintRotation() {
    _hintTimer = Timer.periodic(const Duration(seconds: 3), (_) {
      searchHint.value = _hints[Random().nextInt(_hints.length)];
    });
  }

  Future<void> _loadAll() async {
    isLoading.value = true;
    try {
      final results = await Future.wait([
        _productRepo.getTrendingProducts(),
        _productRepo.getAllProducts(),
        _productRepo.getArchiveProducts(),
        _brandRepo.getFeaturedBrands(),
      ]);

      trendingProducts.value = results[0] as List<ProductModel>;
      weeklyVibeProducts.value =
          (results[0] as List<ProductModel>).take(4).toList();
      yourVibeProducts.value = results[1] as List<ProductModel>;
      archiveProducts.value = results[2] as List<ProductModel>;
      followedBrands.value = results[3] as List<BrandModel>;

      // Load recently watched from local storage
      final List<dynamic> raw = _box.read('recentlyWatched') ?? [];
      recentlyWatched.value = raw
          .map((m) =>
              ProductModel.fromMap(Map<String, dynamic>.from(m), m['id'] ?? ''))
          .toList();
    } catch (e) {
      debugPrint('ExploreController._loadAll error: $e');
    } finally {
      isLoading.value = false;
    }
  }

  void navigateToShop() {
    Get.find<DashboardController>().changeIndex(1);
  }

  void openSectionView(String title, List<ProductModel> products) {
    Get.toNamed(AppRoutes.SECTION_VIEW, arguments: {
      'title': title,
      'products': products,
    });
  }

  @override
  void onClose() {
    _hintTimer?.cancel();
    scrollController.dispose();
    super.onClose();
  }
}
