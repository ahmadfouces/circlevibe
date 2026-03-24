import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../controllers/shop_controller.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_assets.dart';
import '../../../core/widgets/circul_vibe_logo.dart';
import '../../../core/widgets/shimmer_loader.dart';
import '../../../core/widgets/brand_request_sheet.dart';
import '../../../core/widgets/animated_search_bar.dart';
import '../../../routes/app_routes.dart';
import '../../explore/controllers/explore_controller.dart';

class ShopView extends GetView<ShopController> {
  const ShopView({super.key});

  @override
  Widget build(BuildContext context) {
    final exploreCtrl = Get.find<ExploreController>();
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildAppBar(context),
            AnimatedSearchBar(
              hintText: exploreCtrl.searchHint.value,
              onTap: () => Get.toNamed(AppRoutes.VIBE_SEARCH),
            ),
            _buildFollowingSection(),
            const SizedBox(height: 16),
            _buildBrandsCard(),
            const SizedBox(height: 12),
            _buildLooksCard(),
            const SizedBox(height: 32),
            Center(
              child: Column(
                children: [
                  Text(
                    'New Season SS26',
                    style: GoogleFonts.manrope(
                      fontSize: 14,
                      color: AppColors.textMuted,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const CirculVibeLogo(
                    fontSize: 24,
                    color: AppColors.textPrimary,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            Center(
              child: Column(
                children: [
                  Text(
                    'Missing a brand?',
                    style: GoogleFonts.manrope(
                      fontSize: 13,
                      color: AppColors.textMuted,
                    ),
                  ),
                  const SizedBox(height: 4),
                  GestureDetector(
                    onTap: () => _showBrandRequestSheet(context),
                    child: Container(
                      decoration: const BoxDecoration(
                        border: Border(
                          bottom: BorderSide(color: AppColors.gold),
                        ),
                      ),
                      child: Text(
                        'SUBMIT A REQUEST',
                        style: GoogleFonts.manrope(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          color: AppColors.gold,
                          letterSpacing: 1.5,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildAppBar(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Row(
          children: [
            IconButton(
              icon: const Icon(Icons.favorite_border, color: AppColors.gold),
              onPressed: () {},
            ),
            const Spacer(),
            const CirculVibeLogo(fontSize: 16, color: AppColors.textPrimary),
            const Spacer(),
            IconButton(
              icon: const Icon(Icons.shopping_bag_outlined,
                  color: AppColors.gold),
              onPressed: () => Get.toNamed(AppRoutes.CART),
            ),
            IconButton(
              icon: const Icon(Icons.search, color: AppColors.gold),
              onPressed: () => Get.toNamed(AppRoutes.VIBE_SEARCH),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFollowingSection() {
    return Obx(() {
      if (controller.isLoading.value) return ShimmerLoader.brandCircles();
      if (controller.followedBrands.isEmpty) return const SizedBox.shrink();
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'YOUR FOLLOWING',
                  style: GoogleFonts.manrope(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textMuted,
                    letterSpacing: 1.5,
                  ),
                ),
                GestureDetector(
                  onTap: () {},
                  child: Text(
                    'SEE ALL',
                    style: GoogleFonts.manrope(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: AppColors.gold,
                      letterSpacing: 1,
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(
            height: 100,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: controller.followedBrands.length,
              itemBuilder: (context, index) {
                final brand = controller.followedBrands[index];
                return GestureDetector(
                  onTap: () => controller.goToBrandStore(brand),
                  child: Padding(
                    padding: const EdgeInsets.only(right: 16),
                    child: Column(
                      children: [
                        Container(
                          width: 72,
                          height: 72,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: AppColors.gold,
                              width: 2,
                            ),
                          ),
                          child: ClipOval(
                            child: CachedNetworkImage(
                              imageUrl: brand.logoUrl.isNotEmpty
                                  ? brand.logoUrl
                                  : AppAssets.brandAvatar(brand.name),
                              fit: BoxFit.cover,
                              placeholder: (c, u) =>
                                  Container(color: AppColors.surface),
                              errorWidget: (c, u, e) => Container(
                                color: AppColors.surface,
                                child: Center(
                                  child: Text(
                                    brand.name.isNotEmpty
                                        ? brand.name[0]
                                        : '?',
                                    style: GoogleFonts.manrope(
                                      color: AppColors.gold,
                                      fontSize: 24,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 6),
                        SizedBox(
                          width: 72,
                          child: Text(
                            brand.name,
                            style: GoogleFonts.manrope(
                              fontSize: 10,
                              color: AppColors.textPrimary,
                            ),
                            textAlign: TextAlign.center,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      );
    });
  }

  Widget _buildBrandsCard() {
    return GestureDetector(
      onTap: () => Get.toNamed(AppRoutes.BRAND_DIRECTORY),
      child: Container(
        width: double.infinity,
        height: 380,
        margin: const EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          image: const DecorationImage(
            image: CachedNetworkImageProvider(AppAssets.brandsImage),
            fit: BoxFit.cover,
          ),
        ),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            gradient: LinearGradient(
              colors: [
                Colors.transparent,
                Colors.black.withValues(alpha: 0.6),
              ],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'THE',
                style: GoogleFonts.manrope(
                  fontSize: 32,
                  fontWeight: FontWeight.w300,
                  color: AppColors.textPrimary,
                ),
              ),
              Text(
                'BRANDS',
                style: GoogleFonts.manrope(
                  fontSize: 52,
                  fontWeight: FontWeight.w800,
                  color: AppColors.textPrimary,
                ),
              ),
              Container(
                height: 2,
                width: 60,
                color: AppColors.gold,
              ),
              const SizedBox(height: 12),
              Text(
                'SHOP BY BRAND',
                style: GoogleFonts.manrope(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: AppColors.textPrimary,
                  letterSpacing: 3,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLooksCard() {
    return GestureDetector(
      onTap: () => Get.toNamed(AppRoutes.CATEGORY_SELECTION),
      child: Container(
        width: double.infinity,
        height: 380,
        margin: const EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          image: const DecorationImage(
            image: CachedNetworkImageProvider(AppAssets.looksImage),
            fit: BoxFit.cover,
          ),
        ),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            gradient: LinearGradient(
              colors: [
                Colors.transparent,
                Colors.black.withValues(alpha: 0.6),
              ],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'THE',
                style: GoogleFonts.manrope(
                  fontSize: 32,
                  fontWeight: FontWeight.w300,
                  color: AppColors.textPrimary,
                ),
              ),
              Text(
                'LOOKS',
                style: GoogleFonts.manrope(
                  fontSize: 52,
                  fontWeight: FontWeight.w800,
                  color: AppColors.textPrimary,
                ),
              ),
              Container(
                height: 2,
                width: 60,
                color: AppColors.gold,
              ),
              const SizedBox(height: 12),
              Text(
                'SHOP BY CATEGORY',
                style: GoogleFonts.manrope(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: AppColors.textPrimary,
                  letterSpacing: 3,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showBrandRequestSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => const BrandRequestSheet(),
    );
  }
}
