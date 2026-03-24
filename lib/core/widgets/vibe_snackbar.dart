import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../constants/app_colors.dart';

class VibeSnackbar {
  VibeSnackbar._();

  static void success(String message) {
    Get.rawSnackbar(
      message: message,
      backgroundColor: AppColors.surface,
      messageText: Text(
        message,
        style: GoogleFonts.manrope(color: AppColors.textPrimary, fontSize: 14),
      ),
      icon: const Icon(Icons.check_circle_outline, color: AppColors.success),
      snackPosition: SnackPosition.BOTTOM,
      borderRadius: 8,
      margin: const EdgeInsets.all(16),
      duration: const Duration(seconds: 3),
    );
  }

  static void error(String message) {
    Get.rawSnackbar(
      message: message,
      backgroundColor: AppColors.surface,
      messageText: Text(
        message,
        style: GoogleFonts.manrope(color: AppColors.textPrimary, fontSize: 14),
      ),
      icon: const Icon(Icons.error_outline, color: AppColors.error),
      snackPosition: SnackPosition.BOTTOM,
      borderRadius: 8,
      margin: const EdgeInsets.all(16),
      duration: const Duration(seconds: 3),
    );
  }

  static void info(String message) {
    Get.rawSnackbar(
      message: message,
      backgroundColor: AppColors.surface,
      messageText: Text(
        message,
        style: GoogleFonts.manrope(color: AppColors.textPrimary, fontSize: 14),
      ),
      icon: const Icon(Icons.info_outline, color: AppColors.gold),
      snackPosition: SnackPosition.BOTTOM,
      borderRadius: 8,
      margin: const EdgeInsets.all(16),
      duration: const Duration(seconds: 3),
    );
  }

  static void warning(String message) {
    Get.rawSnackbar(
      message: message,
      backgroundColor: AppColors.surface,
      messageText: Text(
        message,
        style: GoogleFonts.manrope(color: AppColors.textPrimary, fontSize: 14),
      ),
      icon: const Icon(Icons.warning_amber_outlined, color: AppColors.warning),
      snackPosition: SnackPosition.BOTTOM,
      borderRadius: 8,
      margin: const EdgeInsets.all(16),
      duration: const Duration(seconds: 3),
    );
  }

  static void gold(String message) {
    Get.rawSnackbar(
      message: message,
      backgroundColor: AppColors.surface,
      messageText: Text(
        message,
        style: GoogleFonts.manrope(
          color: AppColors.gold,
          fontSize: 14,
          fontWeight: FontWeight.w600,
        ),
      ),
      icon: const Icon(Icons.star_outline, color: AppColors.gold),
      snackPosition: SnackPosition.BOTTOM,
      borderRadius: 8,
      margin: const EdgeInsets.all(16),
      duration: const Duration(seconds: 3),
    );
  }
}
