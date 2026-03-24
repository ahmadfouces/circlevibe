import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../controllers/product_detail_controller.dart';
import '../../../core/constants/app_colors.dart';
import '../../../routes/app_routes.dart';

class ProductDetailView extends GetView<ProductDetailController> {
  const ProductDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Obx(() {
        final product = controller.product.value;
        if (product == null) {
          return const Center(
            child: CircularProgressIndicator(color: AppColors.gold),
          );
        }

        return CustomScrollView(
          slivers: [
            SliverAppBar(
              expandedHeight: MediaQuery.of(context).size.height * 0.55,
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
              actions: [
                IconButton(
                  icon: Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.3),
                      shape: BoxShape.circle,
                    ),
                    child: Obx(() => Icon(
                          controller.isFavorite.value
                              ? Icons.favorite
                              : Icons.favorite_border,
                          color: controller.isFavorite.value
                              ? Colors.red
                              : AppColors.textPrimary,
                          size: 20,
                        )),
                  ),
                  onPressed: controller.toggleFavorite,
                ),
                IconButton(
                  icon: Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.3),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.share_outlined,
                        color: AppColors.textPrimary, size: 20),
                  ),
                  onPressed: controller.shareProduct,
                ),
              ],
              flexibleSpace: FlexibleSpaceBar(
                background: Stack(
                  children: [
                    PageView.builder(
                      controller: controller.pageController,
                      onPageChanged: controller.onImagePageChanged,
                      itemCount: product.imageUrls.isEmpty
                          ? 1
                          : product.imageUrls.length,
                      itemBuilder: (context, index) {
                        final url = product.imageUrls.isEmpty
                            ? product.imageUrl
                            : product.imageUrls[index];
                        return CachedNetworkImage(
                          imageUrl: url,
                          fit: BoxFit.cover,
                          placeholder: (c, u) =>
                              Container(color: AppColors.surface),
                          errorWidget: (c, u, e) => Container(
                            color: AppColors.surface,
                            child: const Icon(Icons.image_not_supported_outlined,
                                color: AppColors.textMuted, size: 40),
                          ),
                        );
                      },
                    ),
                    if (product.imageUrls.length > 1)
                      Positioned(
                        bottom: 20,
                        left: 0,
                        right: 0,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: List.generate(
                            product.imageUrls.length,
                            (i) => Obx(() => Container(
                                  width:
                                      controller.currentImageIndex.value == i
                                          ? 20
                                          : 6,
                                  height: 6,
                                  margin:
                                      const EdgeInsets.symmetric(horizontal: 3),
                                  decoration: BoxDecoration(
                                    color:
                                        controller.currentImageIndex.value == i
                                            ? AppColors.gold
                                            : Colors.grey,
                                    borderRadius: BorderRadius.circular(3),
                                  ),
                                )),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (product.isNew || product.isTrending)
                      Wrap(
                        spacing: 8,
                        children: [
                          if (product.isNew) _buildBadge('NEW', AppColors.gold),
                          if (product.isTrending)
                            _buildBadge('TRENDING', AppColors.green),
                        ],
                      ),
                    const SizedBox(height: 12),
                    Text(
                      product.brandName,
                      style: GoogleFonts.manrope(
                        fontSize: 12,
                        color: AppColors.gold,
                        letterSpacing: 1.5,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      product.name,
                      style: GoogleFonts.manrope(
                        fontSize: 24,
                        fontWeight: FontWeight.w800,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        if (product.hasDiscount) ...[
                          Text(
                            'PKR ${product.discountPrice!.toStringAsFixed(0)}',
                            style: GoogleFonts.manrope(
                              fontSize: 22,
                              fontWeight: FontWeight.w800,
                              color: AppColors.gold,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Text(
                            'PKR ${product.price.toStringAsFixed(0)}',
                            style: GoogleFonts.manrope(
                              fontSize: 14,
                              color: AppColors.textMuted,
                              decoration: TextDecoration.lineThrough,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 6,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.red,
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Text(
                              '${product.discountPercentage}% OFF',
                              style: GoogleFonts.manrope(
                                fontSize: 10,
                                fontWeight: FontWeight.w700,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ] else
                          Text(
                            'PKR ${product.price.toStringAsFixed(0)}',
                            style: GoogleFonts.manrope(
                              fontSize: 22,
                              fontWeight: FontWeight.w800,
                              color: AppColors.gold,
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 24),
                    Text(
                      'SIZE',
                      style: GoogleFonts.manrope(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textMuted,
                        letterSpacing: 1.5,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 10,
                      children: product.availableSizes.map((size) {
                        return Obx(() => GestureDetector(
                              onTap: () =>
                                  controller.selectedSize.value = size,
                              child: Container(
                                width: 48,
                                height: 48,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(8),
                                  color:
                                      controller.selectedSize.value == size
                                          ? AppColors.gold
                                          : AppColors.surface,
                                ),
                                child: Center(
                                  child: Text(
                                    size,
                                    style: GoogleFonts.manrope(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w700,
                                      color:
                                          controller.selectedSize.value == size
                                              ? AppColors.background
                                              : AppColors.textPrimary,
                                    ),
                                  ),
                                ),
                              ),
                            ));
                      }).toList(),
                    ),
                    const SizedBox(height: 24),
                    if (product.availableColors.isNotEmpty) ...[
                      Text(
                        'COLOR',
                        style: GoogleFonts.manrope(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textMuted,
                          letterSpacing: 1.5,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 10,
                        children: product.availableColors.map((color) {
                          return Obx(() => GestureDetector(
                                onTap: () =>
                                    controller.selectedColor.value = color,
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 16,
                                    vertical: 10,
                                  ),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(8),
                                    color:
                                        controller.selectedColor.value == color
                                            ? AppColors.gold
                                            : AppColors.surface,
                                  ),
                                  child: Text(
                                    color,
                                    style: GoogleFonts.manrope(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w600,
                                      color:
                                          controller.selectedColor.value == color
                                              ? AppColors.background
                                              : AppColors.textPrimary,
                                    ),
                                  ),
                                ),
                              ));
                        }).toList(),
                      ),
                      const SizedBox(height: 24),
                    ],
                    Text(
                      'DESCRIPTION',
                      style: GoogleFonts.manrope(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textMuted,
                        letterSpacing: 1.5,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      product.description,
                      style: GoogleFonts.manrope(
                        fontSize: 14,
                        color: AppColors.textPrimary,
                        height: 1.6,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        const Icon(Icons.local_shipping_outlined,
                            color: AppColors.gold, size: 18),
                        const SizedBox(width: 8),
                        Text(
                          product.deliveryFee > 0
                              ? 'Delivery Fee: PKR ${product.deliveryFee}'
                              : 'Free Delivery',
                          style: GoogleFonts.manrope(
                            fontSize: 13,
                            color: AppColors.textPrimary,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),
          ],
        );
      }),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
        decoration: const BoxDecoration(
          color: AppColors.background,
          border: Border(
            top: BorderSide(color: AppColors.surface),
          ),
        ),
        child: Row(
          children: [
            Expanded(
              child: SizedBox(
                height: 52,
                child: OutlinedButton(
                  onPressed: () => Get.toNamed(
                    AppRoutes.CHAT,
                    arguments: {
                      'productId': controller.product.value?.id,
                      'productName': controller.product.value?.name,
                    },
                  ),
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: AppColors.gold),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: Text(
                    'ENQUIRE',
                    style: GoogleFonts.manrope(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: AppColors.gold,
                      letterSpacing: 1,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              flex: 2,
              child: SizedBox(
                height: 52,
                child: ElevatedButton(
                  onPressed: controller.addToCart,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.gold,
                    foregroundColor: AppColors.background,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: Text(
                    'ADD TO BAG',
                    style: GoogleFonts.manrope(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 1,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBadge(String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        text,
        style: GoogleFonts.manrope(
          fontSize: 9,
          fontWeight: FontWeight.w800,
          color: AppColors.background,
        ),
      ),
    );
  }
}
