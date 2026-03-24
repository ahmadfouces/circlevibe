import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../../../data/models/brand_model.dart';
import '../../../data/repositories/interfaces/brand_repository_interface.dart';
import '../../../routes/app_routes.dart';

class ShopController extends GetxController {
  final BrandRepositoryInterface _brandRepo = Get.find();

  final followedBrands = <BrandModel>[].obs;
  final isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    _loadFollowedBrands();
  }

  Future<void> _loadFollowedBrands() async {
    isLoading.value = true;
    try {
      final user = FirebaseAuth.instance.currentUser;
      if (user == null || user.isAnonymous) {
        followedBrands.value = await _brandRepo.getFeaturedBrands();
        return;
      }

      final userDoc = await FirebaseFirestore.instance
          .collection('users')
          .doc(user.uid)
          .get();
      final List<dynamic> followedIds =
          userDoc.data()?['followedBrands'] ?? [];

      if (followedIds.isEmpty) {
        followedBrands.value = await _brandRepo.getFeaturedBrands();
        return;
      }

      final brands = await _brandRepo.getAllBrands();
      followedBrands.value =
          brands.where((b) => followedIds.contains(b.id)).toList();
    } catch (e) {
      debugPrint('ShopController._loadFollowedBrands error: $e');
      followedBrands.value = await _brandRepo.getFeaturedBrands();
    } finally {
      isLoading.value = false;
    }
  }

  void goToBrandDirectory() {
    Get.toNamed(AppRoutes.BRAND_DIRECTORY);
  }

  void goToCategorySelection() {
    Get.toNamed(AppRoutes.CATEGORY_SELECTION);
  }

  void goToBrandStore(BrandModel brand) {
    Get.toNamed(AppRoutes.BRAND_STORE, arguments: brand);
  }

  void openRequestSheet(BuildContext context) {
    // Called externally from view
  }
}
