import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/widgets/vibe_product_card.dart';
import '../../../data/models/product_model.dart';

class SectionView extends StatelessWidget {
  const SectionView({super.key});

  @override
  Widget build(BuildContext context) {
    final args = Get.arguments as Map<String, dynamic>?;
    final title = args?['title'] ?? 'Products';
    final products = (args?['products'] as List<ProductModel>?) ?? [];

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
          title.toUpperCase(),
          style: GoogleFonts.manrope(
            fontSize: 14,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
            letterSpacing: 1.5,
          ),
        ),
        centerTitle: true,
      ),
      body: products.isEmpty
          ? Center(
              child: Text(
                'No products found',
                style: GoogleFonts.manrope(
                  fontSize: 14,
                  color: AppColors.textMuted,
                ),
              ),
            )
          : Padding(
              padding: const EdgeInsets.all(16),
              child: MasonryGridView.count(
                crossAxisCount: 2,
                mainAxisSpacing: 30,
                crossAxisSpacing: 16,
                itemCount: products.length,
                itemBuilder: (context, index) {
                  return VibeProductCard(
                    product: products[index],
                    showNewBadge: true,
                    showSaleBadge: true,
                    fixedHeight: index.isEven ? 240 : 280,
                  );
                },
              ),
            ),
    );
  }
}
