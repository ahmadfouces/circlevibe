import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../data/repositories/interfaces/auth_repository_interface.dart';
import '../../../routes/app_routes.dart';
import '../../../core/widgets/vibe_snackbar.dart';

class AuthController extends GetxController {
  final AuthRepositoryInterface _authRepo = Get.find();

  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final nameController = TextEditingController();

  final isLogin = true.obs;
  final isPasswordHidden = true.obs;
  final isAgreed = false.obs;
  final isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    _checkLoginStatus();
  }

  Future<void> _checkLoginStatus() async {
    try {
      final user = await _authRepo.getCurrentUser();
      if (user != null) {
        Get.offAllNamed(AppRoutes.DASHBOARD);
      }
    } catch (e) {
      // Stay on auth screen
    }
  }

  Future<void> login() async {
    final email = emailController.text.trim();
    final password = passwordController.text.trim();

    if (email.isEmpty || password.isEmpty) {
      VibeSnackbar.error('Please fill in all fields');
      return;
    }

    isLoading.value = true;
    try {
      final user = await _authRepo.login(email, password);
      if (user != null) {
        Get.offAllNamed(AppRoutes.DASHBOARD);
      } else {
        VibeSnackbar.error('Login failed. Please try again.');
      }
    } catch (e) {
      VibeSnackbar.error(e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> register() async {
    final name = nameController.text.trim();
    final email = emailController.text.trim();
    final password = passwordController.text.trim();

    if (name.isEmpty || email.isEmpty || password.isEmpty) {
      VibeSnackbar.error('Please fill in all fields');
      return;
    }

    if (!isAgreed.value) {
      VibeSnackbar.error('Please agree to the Terms & Conditions');
      return;
    }

    isLoading.value = true;
    try {
      final user = await _authRepo.register(email, password, name);
      if (user != null) {
        Get.offAllNamed(AppRoutes.DASHBOARD);
      } else {
        VibeSnackbar.error('Registration failed. Please try again.');
      }
    } catch (e) {
      VibeSnackbar.error(e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> guestLogin() async {
    try {
      await _authRepo.loginAsGuest();
      Get.offAllNamed(AppRoutes.DASHBOARD);
    } catch (e) {
      VibeSnackbar.error('Failed to continue as guest: ${e.toString()}');
    }
  }

  Future<void> sendPasswordReset() async {
    final email = emailController.text.trim();
    if (email.isEmpty) {
      VibeSnackbar.error('Please enter your email address');
      return;
    }

    try {
      await _authRepo.sendPasswordReset(email);
      VibeSnackbar.success('Password reset link sent to $email');
    } catch (e) {
      VibeSnackbar.error(e.toString());
    }
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    nameController.dispose();
    super.onClose();
  }
}
