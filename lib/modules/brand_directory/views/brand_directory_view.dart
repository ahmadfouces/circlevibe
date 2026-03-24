import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../controllers/brand_directory_controller.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_assets.dart';
import '../../../core/widgets/shimmer_loader.dart';
import '../../../routes/app_routes.dart';

class BrandDirectoryView extends GetView<BrandDirectoryController> {
  const BrandDirectoryView({super.key});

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
        title: Text(
          'ALL BRANDS',
          style: GoogleFonts.manrope(
            fontSize: 14,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
            letterSpacing: 1.5,
          ),
        ),
        centerTitle: true,
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return ShimmerLoader.brandCircles();
        }
        if (controller.brands.isEmpty) {
          return Center(
            child: Text(
              'No brands available',
              style: GoogleFonts.manrope(
                fontSize: 14,
                color: AppColors.textMuted,
              ),
            ),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: controller.brands.length,
          itemBuilder: (context, index) {
            final brand = controller.brands[index];
            return GestureDetector(
              onTap: () =>
                  Get.toNamed(AppRoutes.BRAND_STORE, arguments: brand),
              child: Container(
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 56,
                      height: 56,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: AppColors.gold, width: 1),
                      ),
                      child: ClipOval(
                        child: CachedNetworkImage(
                          imageUrl: brand.logoUrl.isNotEmpty
                              ? brand.logoUrl
                              : AppAssets.brandAvatar(brand.name),
                          fit: BoxFit.cover,
                          errorWidget: (c, u, e) => Container(
                            color: AppColors.background,
                            child: Center(
                              child: Text(
                                brand.name.isNotEmpty ? brand.name[0] : '?',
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
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            brand.name,
                            style: GoogleFonts.manrope(
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                              color: AppColors.textPrimary,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            '${brand.followerCount} followers • ${brand.categories.length} categories',
                            style: GoogleFonts.manrope(
                              fontSize: 12,
                              color: AppColors.textMuted,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Icon(
                      Icons.chevron_right,
                      color: AppColors.textMuted,
                      size: 20,
                    ),
                  ],
                ),
              ),
            );
          },
        );
      }),
    );
  }
}
