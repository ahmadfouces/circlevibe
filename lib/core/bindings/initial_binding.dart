import 'package:get/get.dart';
import '../../data/repositories/interfaces/auth_repository_interface.dart';
import '../../data/repositories/interfaces/product_repository_interface.dart';
import '../../data/repositories/interfaces/order_repository_interface.dart';
import '../../data/repositories/interfaces/brand_repository_interface.dart';
import '../../data/repositories/firebase/firebase_auth_repository.dart';
import '../../data/repositories/firebase/firebase_product_repository.dart';
import '../../data/repositories/firebase/firebase_order_repository.dart';
import '../../data/repositories/firebase/firebase_brand_repository.dart';
import '../services/connectivity_service.dart';

class InitialBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<AuthRepositoryInterface>(
      FirebaseAuthRepository(),
      permanent: true,
    );
    Get.put<ProductRepositoryInterface>(
      FirebaseProductRepository(),
      permanent: true,
    );
    Get.put<OrderRepositoryInterface>(
      FirebaseOrderRepository(),
      permanent: true,
    );
    Get.put<BrandRepositoryInterface>(
      FirebaseBrandRepository(),
      permanent: true,
    );
    Get.put<ConnectivityService>(
      ConnectivityService(),
      permanent: true,
    );
  }
}
