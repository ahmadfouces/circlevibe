import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import '../controllers/explore_controller.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_assets.dart';
import '../../../core/widgets/circul_vibe_logo.dart';
import '../../../core/widgets/vibe_product_card.dart';
import '../../../core/widgets/shimmer_loader.dart';
import '../../../core/widgets/animated_search_bar.dart';
import '../../../routes/app_routes.dart';

class ExploreView extends GetView<ExploreController> {
  const ExploreView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          CustomScrollView(
            controller: controller.scrollController,
            slivers: [
              SliverToBoxAdapter(child: _buildAppBar(context)),
              SliverToBoxAdapter(
                child: Obx(() => AnimatedSearchBar(
                      hintText: controller.searchHint.value,
                      onTap: () => Get.toNamed(AppRoutes.VIBE_SEARCH),
                    )),
              ),
              SliverToBoxAdapter(child: _buildFollowingSection()),
              SliverToBoxAdapter(child: _buildWeeklyVibeSection()),
              SliverToBoxAdapter(child: _buildRecentlyWatchedSection()),
              SliverToBoxAdapter(child: _buildTrendingSection()),
              SliverToBoxAdapter(child: _buildArchiveSection()),
              SliverToBoxAdapter(child: _buildYourVibeSection()),
              const SliverToBoxAdapter(
                child: SizedBox(height: 140),
              ),
            ],
          ),
          _buildFloatingShopButton(),
        ],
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

  Widget _buildSectionHeader(String title, {VoidCallback? onViewAll}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: GoogleFonts.manrope(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: AppColors.textMuted,
              letterSpacing: 1.5,
            ),
          ),
          if (onViewAll != null)
            GestureDetector(
              onTap: onViewAll,
              child: Text(
                'VIEW ALL',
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
    );
  }

  Widget _buildFollowingSection() {
    return Obx(() {
      if (controller.isLoading.value) {
        return ShimmerLoader.brandCircles();
      }
      if (controller.followedBrands.isEmpty) return const SizedBox.shrink();
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildSectionHeader('YOUR FOLLOWING', onViewAll: () {}),
          SizedBox(
            height: 100,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: controller.followedBrands.length,
              itemBuilder: (context, index) {
                final brand = controller.followedBrands[index];
                return GestureDetector(
                  onTap: () =>
                      Get.toNamed(AppRoutes.BRAND_STORE, arguments: brand),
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
                              placeholder: (c, u) => Container(
                                color: AppColors.surface,
                              ),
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

  Widget _buildWeeklyVibeSection() {
    return Obx(() {
      if (controller.isLoading.value) {
        return const ShimmerLoader(height: 480, direction: Axis.horizontal);
      }
      if (controller.weeklyVibeProducts.isEmpty) return const SizedBox.shrink();
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildSectionHeader('WEEKLY VIBE',
              onViewAll: () => controller.openSectionView(
                  'Weekly Vibe', controller.weeklyVibeProducts)),
          SizedBox(
            height: 480,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: controller.weeklyVibeProducts.length,
              itemBuilder: (context, index) {
                final product = controller.weeklyVibeProducts[index];
                return GestureDetector(
                  onTap: () => Get.toNamed(AppRoutes.PRODUCT_DETAIL,
                      arguments: product),
                  child: Container(
                    width: 320,
                    margin: const EdgeInsets.only(right: 16),
                    child: Stack(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: CachedNetworkImage(
                            imageUrl: product.imageUrl,
                            width: 320,
                            height: 480,
                            fit: BoxFit.cover,
                            placeholder: (c, u) => Container(
                              color: AppColors.surface,
                            ),
                            errorWidget: (c, u, e) => Container(
                              color: AppColors.surface,
                              child: const Icon(
                                Icons.image_not_supported_outlined,
                                color: AppColors.textMuted,
                              ),
                            ),
                          ),
                        ),
                        Positioned.fill(
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              gradient: LinearGradient(
                                colors: [
                                  Colors.transparent,
                                  Colors.black.withValues(alpha: 0.8),
                                ],
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                              ),
                            ),
                          ),
                        ),
                        Positioned(
                          bottom: 24,
                          left: 20,
                          right: 20,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              if (product.isNew)
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 4,
                                  ),
                                  margin: const EdgeInsets.only(bottom: 8),
                                  decoration: BoxDecoration(
                                    color: AppColors.gold,
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                  child: Text(
                                    'NEW',
                                    style: GoogleFonts.manrope(
                                      fontSize: 9,
                                      fontWeight: FontWeight.w800,
                                      color: AppColors.background,
                                    ),
                                  ),
                                ),
                              Text(
                                product.name,
                                style: GoogleFonts.manrope(
                                  fontSize: 28,
                                  fontWeight: FontWeight.w800,
                                  color: AppColors.textPrimary,
                                ),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                              const SizedBox(height: 4),
                              Text(
                                product.brandName,
                                style: GoogleFonts.manrope(
                                  fontSize: 14,
                                  color: Colors.grey[300],
                                ),
                              ),
                            ],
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

  Widget _buildRecentlyWatchedSection() {
    return Obx(() {
      if (controller.recentlyWatched.isEmpty) return const SizedBox.shrink();
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 24),
          _buildSectionHeader('RECENTLY WATCHED',
              onViewAll: () => controller.openSectionView(
                  'Recently Watched', controller.recentlyWatched)),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 16,
                crossAxisSpacing: 16,
                childAspectRatio: 0.6,
              ),
              itemCount:
                  controller.recentlyWatched.length > 4 ? 4 : controller.recentlyWatched.length,
              itemBuilder: (context, index) {
                return VibeProductCard(
                  product: controller.recentlyWatched[index],
                );
              },
            ),
          ),
        ],
      );
    });
  }

  Widget _buildTrendingSection() {
    return Obx(() {
      if (controller.isLoading.value) {
        return ShimmerLoader.productCards();
      }
      if (controller.trendingProducts.isEmpty) return const SizedBox.shrink();
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 24),
          _buildSectionHeader('TRENDING VIBE',
              onViewAll: () => controller.openSectionView(
                  'Trending Vibe', controller.trendingProducts)),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: MasonryGridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              mainAxisSpacing: 30,
              crossAxisSpacing: 16,
              itemCount: controller.trendingProducts.length,
              itemBuilder: (context, index) {
                return VibeProductCard(
                  product: controller.trendingProducts[index],
                  showNewBadge: true,
                  fixedHeight: index.isEven ? 240 : 280,
                );
              },
            ),
          ),
        ],
      );
    });
  }

  Widget _buildArchiveSection() {
    return Obx(() {
      if (controller.archiveProducts.isEmpty) return const SizedBox.shrink();
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 32),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Container(
              height: 1,
              color: AppColors.gold,
            ),
          ),
          const SizedBox(height: 12),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'VIBE ARCHIVE',
                  style: GoogleFonts.manrope(
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                    color: AppColors.gold,
                  ),
                ),
                Text(
                  'Exclusive deals on premium picks',
                  style: GoogleFonts.manrope(
                    fontSize: 12,
                    color: AppColors.textMuted,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: MasonryGridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              mainAxisSpacing: 30,
              crossAxisSpacing: 16,
              itemCount: controller.archiveProducts.length,
              itemBuilder: (context, index) {
                return VibeProductCard(
                  product: controller.archiveProducts[index],
                  showSaleBadge: true,
                  fixedHeight: index.isEven ? 260 : 220,
                );
              },
            ),
          ),
        ],
      );
    });
  }

  Widget _buildYourVibeSection() {
    return Obx(() {
      if (controller.yourVibeProducts.isEmpty) return const SizedBox.shrink();
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 32),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'YOUR VIBE',
                  style: GoogleFonts.manrope(
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    color: AppColors.textPrimary,
                    letterSpacing: 1.5,
                  ),
                ),
                Text(
                  'PERSONALIZED FOR YOU',
                  style: GoogleFonts.manrope(
                    fontSize: 10,
                    color: AppColors.textMuted,
                    letterSpacing: 1.5,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: MasonryGridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              mainAxisSpacing: 30,
              crossAxisSpacing: 16,
              itemCount: controller.yourVibeProducts.length > 10
                  ? 10
                  : controller.yourVibeProducts.length,
              itemBuilder: (context, index) {
                return VibeProductCard(
                  product: controller.yourVibeProducts[index],
                  fixedHeight: index.isEven ? 240 : 280,
                );
              },
            ),
          ),
        ],
      );
    });
  }

  Widget _buildFloatingShopButton() {
    return Obx(() => AnimatedPositioned(
          bottom: controller.showShopButton.value ? 0 : -120,
          left: 0,
          right: 0,
          duration: const Duration(milliseconds: 300),
          child: Container(
            padding: const EdgeInsets.fromLTRB(24, 20, 24, 30),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  AppColors.gold.withValues(alpha: 0.0),
                  AppColors.gold.withValues(alpha: 0.15),
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
            child: Column(
              children: [
                SizedBox(
                  width: double.infinity,
                  height: 60,
                  child: ElevatedButton(
                    onPressed: controller.navigateToShop,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.gold,
                      foregroundColor: AppColors.background,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: Text(
                      'SHOP NOW',
                      style: GoogleFonts.manrope(
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 2,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                CirculVibeLogo(
                  fontSize: 10,
                  color: AppColors.textMuted.withValues(alpha: 0.5),
                ),
              ],
            ),
          ),
        ));
  }
}
