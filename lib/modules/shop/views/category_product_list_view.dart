import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import '../controllers/category_product_list_controller.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/widgets/vibe_product_card.dart';
import '../../../core/widgets/shimmer_loader.dart';

class CategoryProductListView extends StatelessWidget {
  const CategoryProductListView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(CategoryProductListController());

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.gold),
          onPressed: () => Get.back(),
        ),
        title: Obx(() => Text(
              controller.category.value.toUpperCase(),
              style: GoogleFonts.manrope(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: AppColors.textPrimary,
                letterSpacing: 1.5,
              ),
            )),
        centerTitle: true,
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return ShimmerLoader.productCards(count: 6);
        }
        if (controller.products.isEmpty) {
          return Center(
            child: Text(
              'No products in this category',
              style: GoogleFonts.manrope(
                fontSize: 14,
                color: AppColors.textMuted,
              ),
            ),
          );
        }
        return Padding(
          padding: const EdgeInsets.all(16),
          child: MasonryGridView.count(
            crossAxisCount: 2,
            mainAxisSpacing: 30,
            crossAxisSpacing: 16,
            itemCount: controller.products.length,
            itemBuilder: (context, index) {
              return VibeProductCard(
                product: controller.products[index],
                showNewBadge: true,
                showSaleBadge: true,
                fixedHeight: index.isEven ? 240 : 280,
              );
            },
          ),
        );
      }),
    );
  }
}
