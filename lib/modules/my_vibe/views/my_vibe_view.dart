import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../controllers/my_vibe_controller.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/widgets/circul_vibe_logo.dart';
import '../../../routes/app_routes.dart';

class MyVibeView extends GetView<MyVibeController> {
  const MyVibeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        title: Text(
          'MY VIBE',
          style: GoogleFonts.manrope(
            fontSize: 14,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
            letterSpacing: 1.5,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () => Get.toNamed(AppRoutes.CART),
            icon: const Icon(Icons.shopping_bag_outlined,
                color: AppColors.gold, size: 22),
          ),
        ],
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(
            child: CircularProgressIndicator(color: AppColors.gold),
          );
        }

        final user = controller.user.value;

        return SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.gold, width: 2),
                ),
                child: ClipOval(
                  child: user?.profileImage != null &&
                          user!.profileImage!.isNotEmpty
                      ? CachedNetworkImage(
                          imageUrl: user.profileImage!,
                          fit: BoxFit.cover,
                          errorWidget: (c, u, e) => _buildInitials(user.name),
                        )
                      : _buildInitials(user?.name ?? 'G'),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                user?.name ?? 'Guest',
                style: GoogleFonts.manrope(
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                  color: AppColors.textPrimary,
                ),
              ),
              if (user?.email != null && user!.email.isNotEmpty) ...[
                const SizedBox(height: 4),
                Text(
                  user.email,
                  style: GoogleFonts.manrope(
                    fontSize: 13,
                    color: AppColors.textMuted,
                  ),
                ),
              ],
              const SizedBox(height: 20),
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF1A1A4E), Color(0xFF2A2A6E)],
                  ),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: AppColors.gold.withValues(alpha: 0.3),
                  ),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: AppColors.gold.withValues(alpha: 0.15),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.monetization_on,
                          color: AppColors.gold, size: 24),
                    ),
                    const SizedBox(width: 16),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'VIBE COINS',
                          style: GoogleFonts.manrope(
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                            color: AppColors.textMuted,
                            letterSpacing: 1.5,
                          ),
                        ),
                        Obx(() => Text(
                              '${controller.vibeCoins.value}',
                              style: GoogleFonts.manrope(
                                fontSize: 28,
                                fontWeight: FontWeight.w800,
                                color: AppColors.gold,
                              ),
                            )),
                      ],
                    ),
                    const Spacer(),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.gold.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        'Earn More',
                        style: GoogleFonts.manrope(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          color: AppColors.gold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              _buildMenuItem(
                  Icons.shopping_bag_outlined,
                  'My Orders',
                  '${controller.orders.length}',
                  onTap: () {}),
              _buildMenuItem(Icons.favorite_outline, 'Wishlist', '',
                  onTap: () {}),
              _buildMenuItem(Icons.location_on_outlined, 'Addresses', '',
                  onTap: () {}),
              _buildMenuItem(Icons.settings_outlined, 'Settings', '',
                  onTap: () {}),
              _buildMenuItem(Icons.help_outline, 'Help & Support', '',
                  onTap: () {}),
              _buildMenuItem(Icons.info_outline, 'About Circul.Vibe', '',
                  onTap: () {}),
              const SizedBox(height: 16),
              _buildMenuItem(
                Icons.logout,
                'Logout',
                '',
                isDestructive: true,
                onTap: controller.logout,
              ),
              const SizedBox(height: 32),
              const CirculVibeLogo(
                fontSize: 8,
                color: AppColors.textMuted,
              ),
              const SizedBox(height: 8),
              Text(
                'v1.0.0',
                style: GoogleFonts.manrope(
                  fontSize: 10,
                  color: AppColors.textMuted,
                ),
              ),
            ],
          ),
        );
      }),
    );
  }

  Widget _buildInitials(String name) {
    return Container(
      color: AppColors.surface,
      child: Center(
        child: Text(
          name.isNotEmpty ? name[0].toUpperCase() : 'G',
          style: GoogleFonts.manrope(
            fontSize: 28,
            fontWeight: FontWeight.w800,
            color: AppColors.gold,
          ),
        ),
      ),
    );
  }

  Widget _buildMenuItem(IconData icon, String title, String trailing,
      {bool isDestructive = false, VoidCallback? onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 2),
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: const BoxDecoration(
          border: Border(
            bottom: BorderSide(color: AppColors.surface, width: 0.5),
          ),
        ),
        child: Row(
          children: [
            Icon(
              icon,
              color: isDestructive ? Colors.red : AppColors.gold,
              size: 20,
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                title,
                style: GoogleFonts.manrope(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color:
                      isDestructive ? Colors.red : AppColors.textPrimary,
                ),
              ),
            ),
            if (trailing.isNotEmpty)
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 8,
                  vertical: 2,
                ),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  trailing,
                  style: GoogleFonts.manrope(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textMuted,
                  ),
                ),
              ),
            const SizedBox(width: 8),
            Icon(
              Icons.chevron_right,
              color: isDestructive ? Colors.red : AppColors.textMuted,
              size: 18,
            ),
          ],
        ),
      ),
    );
  }
}
