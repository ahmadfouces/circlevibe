import 'package:get/get.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../../../data/models/order_model.dart';
import '../../../data/models/user_model.dart';
import '../../../data/repositories/interfaces/order_repository_interface.dart';
import '../../../data/repositories/interfaces/auth_repository_interface.dart';
import '../../../routes/app_routes.dart';
import '../../../core/widgets/vibe_snackbar.dart';

class MyVibeController extends GetxController {
  final AuthRepositoryInterface _authRepo = Get.find();
  final OrderRepositoryInterface _orderRepo = Get.find();

  final user = Rxn<UserModel>();
  final orders = <OrderModel>[].obs;
  final isLoading = true.obs;
  final vibeCoins = 0.obs;

  @override
  void onInit() {
    super.onInit();
    _loadProfile();
  }

  Future<void> _loadProfile() async {
    isLoading.value = true;
    try {
      final firebaseUser = FirebaseAuth.instance.currentUser;
      if (firebaseUser == null || firebaseUser.isAnonymous) {
        user.value = UserModel(
          id: 'guest',
          email: '',
          name: 'Guest User',
          vibeCoins: 0,
        );
        isLoading.value = false;
        return;
      }

      // Fetch user doc from Firestore
      final doc = await FirebaseFirestore.instance
          .collection('users')
          .doc(firebaseUser.uid)
          .get();
      if (doc.exists) {
        user.value = UserModel.fromMap(doc.data()!, doc.id);
        vibeCoins.value = user.value?.vibeCoins ?? 0;
      } else {
        user.value = UserModel(
          id: firebaseUser.uid,
          email: firebaseUser.email ?? '',
          name: firebaseUser.displayName ?? 'User',
          profileImage: firebaseUser.photoURL,
          vibeCoins: 0,
        );
      }

      orders.value = await _orderRepo.getUserOrders(firebaseUser.uid);
    } catch (e) {
      user.value = UserModel(
        id: 'guest',
        email: '',
        name: 'Guest',
        vibeCoins: 0,
      );
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> logout() async {
    try {
      await _authRepo.logout();
      Get.offAllNamed(AppRoutes.AUTH);
    } catch (e) {
      VibeSnackbar.error('Logout failed');
    }
  }
}
