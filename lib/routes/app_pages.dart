import 'package:get/get.dart';
import 'app_routes.dart';
import '../modules/splash/views/splash_view.dart';
import '../modules/splash/bindings/splash_binding.dart';
import '../modules/auth/views/auth_view.dart';
import '../modules/auth/views/forgot_password_view.dart';
import '../modules/auth/bindings/auth_binding.dart';
import '../modules/dashboard/views/dashboard_view.dart';
import '../modules/dashboard/bindings/dashboard_binding.dart';
import '../modules/product_detail/views/product_detail_view.dart';
import '../modules/product_detail/bindings/product_detail_binding.dart';
import '../modules/cart/views/cart_view.dart';
import '../modules/cart/bindings/cart_binding.dart';
import '../modules/checkout/views/checkout_view.dart';
import '../modules/checkout/bindings/checkout_binding.dart';
import '../modules/order_success/views/order_success_view.dart';
import '../modules/order_success/bindings/order_success_binding.dart';
import '../modules/payment/views/payment_options_view.dart';
import '../modules/payment/views/card_details_view.dart';
import '../modules/payment/bindings/payment_binding.dart';
import '../modules/explore/views/section_view.dart';
import '../modules/explore/bindings/explore_binding.dart';
import '../modules/inbox/views/inbox_view.dart';
import '../modules/inbox/bindings/inbox_binding.dart';
import '../modules/chat/views/chat_view.dart';
import '../modules/chat/bindings/chat_binding.dart';
import '../modules/store/views/brand_store_view.dart';
import '../modules/store/bindings/store_binding.dart';
import '../modules/brand_directory/views/brand_directory_view.dart';
import '../modules/brand_directory/bindings/brand_directory_binding.dart';
import '../modules/search/views/vibe_search_view.dart';
import '../modules/search/bindings/search_binding.dart';
import '../modules/shop/views/category_selection_view.dart';
import '../modules/shop/views/category_product_list_view.dart';
import '../modules/shop/bindings/shop_binding.dart';

class AppPages {
  AppPages._();

  static final routes = [
    GetPage(
      name: AppRoutes.SPLASH,
      page: () => const SplashView(),
      binding: SplashBinding(),
      transition: Transition.fadeIn,
    ),
    GetPage(
      name: AppRoutes.AUTH,
      page: () => const AuthView(),
      binding: AuthBinding(),
      transition: Transition.cupertino,
    ),
    GetPage(
      name: AppRoutes.FORGOT_PASSWORD,
      page: () => const ForgotPasswordView(),
      transition: Transition.cupertino,
    ),
    GetPage(
      name: AppRoutes.DASHBOARD,
      page: () => const DashboardView(),
      binding: DashboardBinding(),
      transition: Transition.fadeIn,
    ),
    GetPage(
      name: AppRoutes.PRODUCT_DETAIL,
      page: () => const ProductDetailView(),
      binding: ProductDetailBinding(),
      transition: Transition.cupertino,
    ),
    GetPage(
      name: AppRoutes.CART,
      page: () => const CartView(),
      binding: CartBinding(),
      transition: Transition.cupertino,
    ),
    GetPage(
      name: AppRoutes.CHECKOUT,
      page: () => const CheckoutView(),
      binding: CheckoutBinding(),
      transition: Transition.cupertino,
    ),
    GetPage(
      name: AppRoutes.ORDER_SUCCESS,
      page: () => const OrderSuccessView(),
      binding: OrderSuccessBinding(),
      transition: Transition.fadeIn,
    ),
    GetPage(
      name: AppRoutes.PAYMENT_OPTIONS,
      page: () => const PaymentOptionsView(),
      binding: PaymentBinding(),
      transition: Transition.cupertino,
    ),
    GetPage(
      name: AppRoutes.CARD_DETAILS,
      page: () => const CardDetailsView(),
      transition: Transition.cupertino,
    ),
    GetPage(
      name: AppRoutes.SECTION_VIEW,
      page: () => const SectionView(),
      binding: ExploreBinding(),
      transition: Transition.cupertino,
    ),
    GetPage(
      name: AppRoutes.INBOX,
      page: () => const InboxView(),
      binding: InboxBinding(),
      transition: Transition.cupertino,
    ),
    GetPage(
      name: AppRoutes.CHAT,
      page: () => const ChatView(),
      binding: ChatBinding(),
      transition: Transition.cupertino,
    ),
    GetPage(
      name: AppRoutes.BRAND_STORE,
      page: () => const BrandStoreView(),
      binding: StoreBinding(),
      transition: Transition.cupertino,
    ),
    GetPage(
      name: AppRoutes.BRAND_DIRECTORY,
      page: () => const BrandDirectoryView(),
      binding: BrandDirectoryBinding(),
      transition: Transition.cupertino,
    ),
    GetPage(
      name: AppRoutes.VIBE_SEARCH,
      page: () => const VibeSearchView(),
      binding: SearchBinding(),
      transition: Transition.cupertino,
    ),
    GetPage(
      name: AppRoutes.CATEGORY_SELECTION,
      page: () => const CategorySelectionView(),
      binding: ShopBinding(),
      transition: Transition.cupertino,
    ),
    GetPage(
      name: AppRoutes.CATEGORY_PRODUCT_LIST,
      page: () => const CategoryProductListView(),
      transition: Transition.cupertino,
    ),
  ];
}
