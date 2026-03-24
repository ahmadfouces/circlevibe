import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import '../controllers/brand_store_controller.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_assets.dart';

import '../../../core/widgets/vibe_product_card.dart';
import '../../../core/widgets/shimmer_loader.dart';

class BrandStoreView extends GetView<BrandStoreController> {
  const BrandStoreView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Obx(() {
        final brand = controller.brand.value;
        if (brand == null) {
          return const Center(
            child: CircularProgressIndicator(color: AppColors.gold),
          );
        }

        return CustomScrollView(
          slivers: [
            SliverAppBar(
              expandedHeight: 280,
              pinned: true,
              backgroundColor: AppColors.background,
              leading: IconButton(
                icon: Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.3),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.arrow_back,
                      color: AppColors.textPrimary, size: 20),
                ),
                onPressed: () => Get.back(),
              ),
              flexibleSpace: FlexibleSpaceBar(
                background: Stack(
                  children: [
                    CachedNetworkImage(
                      imageUrl: brand.coverImageUrl != null && brand.coverImageUrl!.isNotEmpty
                          ? brand.coverImageUrl!
                          : AppAssets.brandsImage,
                      width: double.infinity,
                      height: 320,
                      fit: BoxFit.cover,
                      placeholder: (c, u) =>
                          Container(color: AppColors.surface),
                      errorWidget: (c, u, e) =>
                          Container(color: AppColors.surface),
                    ),
                    Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            Colors.transparent,
                            AppColors.background.withValues(alpha: 0.9),
                          ],
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                        ),
                      ),
                    ),
                    Positioned(
                      bottom: 40,
                      left: 20,
                      right: 20,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Container(
                            width: 64,
                            height: 64,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border:
                                  Border.all(color: AppColors.gold, width: 2),
                            ),
                            child: ClipOval(
                              child: CachedNetworkImage(
                                imageUrl: brand.logoUrl.isNotEmpty
                                    ? brand.logoUrl
                                    : AppAssets.brandAvatar(brand.name),
                                fit: BoxFit.cover,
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
                          const SizedBox(height: 12),
                          Text(
                            brand.name.toUpperCase(),
                            style: GoogleFonts.manrope(
                              fontSize: 20,
                              fontWeight: FontWeight.w800,
                              color: AppColors.textPrimary,
                              letterSpacing: 2,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            '${brand.followerCount} followers',
                            style: GoogleFonts.manrope(
                              fontSize: 12,
                              color: AppColors.textMuted,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Obx(() => SizedBox(
                                    width: 120,
                                    height: 36,
                                    child: ElevatedButton(
                                      onPressed: controller.toggleFollow,
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor:
                                            controller.isFollowing.value
                                                ? AppColors.surface
                                                : AppColors.gold,
                                        foregroundColor:
                                            controller.isFollowing.value
                                                ? AppColors.textPrimary
                                                : AppColors.background,
                                        shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(6),
                                        ),
                                      ),
                                      child: Text(
                                        controller.isFollowing.value
                                            ? 'FOLLOWING'
                                            : 'FOLLOW',
                                        style: GoogleFonts.manrope(
                                          fontSize: 11,
                                          fontWeight: FontWeight.w700,
                                          letterSpacing: 1,
                                        ),
                                      ),
                                    ),
                                  )),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.all(16),
              sliver: Obx(() {
                if (controller.isLoading.value) {
                  return SliverToBoxAdapter(
                    child: ShimmerLoader.productCards(count: 4),
                  );
                }
                if (controller.products.isEmpty) {
                  return SliverToBoxAdapter(
                    child: Center(
                      child: Padding(
                        padding: const EdgeInsets.only(top: 40),
                        child: Text(
                          'No products yet',
                          style: GoogleFonts.manrope(
                            fontSize: 14,
                            color: AppColors.textMuted,
                          ),
                        ),
                      ),
                    ),
                  );
                }
                return SliverMasonryGrid.count(
                  crossAxisCount: 2,
                  mainAxisSpacing: 30,
                  crossAxisSpacing: 16,
                  childCount: controller.products.length,
                  itemBuilder: (context, index) {
                    return VibeProductCard(
                      product: controller.products[index],
                      showNewBadge: true,
                      fixedHeight: index.isEven ? 240 : 280,
                    );
                  },
                );
              }),
            ),
          ],
        );
      }),
    );
  }
}
