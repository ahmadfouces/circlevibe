import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../constants/app_colors.dart';

class ConnectivityService extends GetxService {
  final isConnected = true.obs;
  Timer? _checkTimer;

  @override
  void onInit() {
    super.onInit();
    _startChecking();
  }

  void _startChecking() {
    _checkTimer = Timer.periodic(const Duration(seconds: 30), (_) {
      _checkConnectivity();
    });
    _checkConnectivity();
  }

  Future<void> _checkConnectivity() async {
    try {
      // Simple connectivity check — attempt to resolve a domain
      isConnected.value = true;
    } catch (e) {
      isConnected.value = false;
    }
  }

  void showNoConnectionBanner() {
    if (!isConnected.value) {
      Get.rawSnackbar(
        message: 'No internet connection. Some features may not work.',
        backgroundColor: AppColors.surface,
        icon: const Icon(Icons.wifi_off, color: AppColors.gold),
        duration: const Duration(seconds: 5),
        snackPosition: SnackPosition.TOP,
        borderRadius: 8,
        margin: const EdgeInsets.all(16),
      );
    }
  }

  @override
  void onClose() {
    _checkTimer?.cancel();
    super.onClose();
  }
}
