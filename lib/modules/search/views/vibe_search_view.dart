import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../controllers/vibe_search_controller.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_assets.dart';
import '../../../core/widgets/vibe_product_card.dart';
import '../../../core/widgets/shimmer_loader.dart';
import '../../../routes/app_routes.dart';

class VibeSearchView extends GetView<VibeSearchController> {
  const VibeSearchView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.gold),
          onPressed: () => Get.back(),
        ),
        title: TextField(
          autofocus: true,
          onChanged: controller.onQueryChanged,
          style: GoogleFonts.manrope(
            fontSize: 14,
            color: AppColors.textPrimary,
          ),
          decoration: InputDecoration(
            hintText: 'Search brands, products...',
            hintStyle: GoogleFonts.manrope(
              fontSize: 14,
              color: AppColors.textMuted,
            ),
            border: InputBorder.none,
          ),
        ),
      ),
      body: Obx(() {
        if (controller.isSearching.value) {
          return ShimmerLoader.productCards(count: 4);
        }

        if (!controller.hasSearched.value) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.search,
                  size: 48,
                  color: AppColors.textMuted.withValues(alpha: 0.3),
                ),
                const SizedBox(height: 12),
                Text(
                  'Search your Vibe',
                  style: GoogleFonts.manrope(
                    fontSize: 16,
                    color: AppColors.textMuted,
                  ),
                ),
              ],
            ),
          );
        }

        if (controller.productResults.isEmpty &&
            controller.brandResults.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.search_off,
                  size: 48,
                  color: AppColors.textMuted.withValues(alpha: 0.3),
                ),
                const SizedBox(height: 12),
                Text(
                  'No results found',
                  style: GoogleFonts.manrope(
                    fontSize: 16,
                    color: AppColors.textMuted,
                  ),
                ),
              ],
            ),
          );
        }

        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (controller.brandResults.isNotEmpty) ...[
                Text(
                  'BRANDS',
                  style: GoogleFonts.manrope(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textMuted,
                    letterSpacing: 1.5,
                  ),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  height: 80,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: controller.brandResults.length,
                    itemBuilder: (context, index) {
                      final brand = controller.brandResults[index];
                      return GestureDetector(
                        onTap: () => Get.toNamed(
                          AppRoutes.BRAND_STORE,
                          arguments: brand,
                        ),
                        child: Container(
                          margin: const EdgeInsets.only(right: 16),
                          child: Column(
                            children: [
                              Container(
                                width: 56,
                                height: 56,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: AppColors.surface,
                                ),
                                child: ClipOval(
                                  child: CachedNetworkImage(
                                    imageUrl: brand.logoUrl.isNotEmpty
                                        ? brand.logoUrl
                                        : AppAssets.brandAvatar(brand.name),
                                    fit: BoxFit.cover,
                                    errorWidget: (c, u, e) => Center(
                                      child: Text(
                                        brand.name.isNotEmpty
                                            ? brand.name[0]
                                            : '?',
                                        style: GoogleFonts.manrope(
                                          color: AppColors.gold,
                                          fontSize: 20,
                                          fontWeight: FontWeight.w800,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                brand.name,
                                style: GoogleFonts.manrope(
                                  fontSize: 10,
                                  color: AppColors.textPrimary,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 24),
              ],
              if (controller.productResults.isNotEmpty) ...[
                Text(
                  'PRODUCTS',
                  style: GoogleFonts.manrope(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textMuted,
                    letterSpacing: 1.5,
                  ),
                ),
                const SizedBox(height: 12),
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate:
                      const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 16,
                    crossAxisSpacing: 16,
                    childAspectRatio: 0.6,
                  ),
                  itemCount: controller.productResults.length,
                  itemBuilder: (context, index) {
                    return VibeProductCard(
                      product: controller.productResults[index],
                    );
                  },
                ),
              ],
            ],
          ),
        );
      }),
    );
  }
}
